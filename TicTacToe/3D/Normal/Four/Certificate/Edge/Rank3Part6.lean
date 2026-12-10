module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_19_10040000004000 : Winning 30 0x19 0x10040000004000 :=
  nodePacked 22 1 false
    [(0xe7a7e0b7edb7aca6, .force 60 41 (.force 12 8 (.force 28 44 (.force 25 19 (.force 38 51 (.fork 6 9 54)))))),
    (0x240, .force 12 8 (.force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.force 21 55 (.fork 20 23 40))))))),
    (0x848190812081100, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.force 55 38 (.force 7 39 (.force 15 11 (.fork 5 6 10)))))))),
    (0x4000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 5 7 (.force 41 60 (.force 21 61 (.force 23 20 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 15 10 26))))))))))),
    (0x20000000000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.force 38 54 (.force 21 55 (.force 53 37 (.force 23 20 (.force 25 51 (.force 29 17 (.fork 63 43 46))))))))))),
    (0x1000000000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 38 54 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_10040000008000 : Winning 30 0x19 0x10040000008000 :=
  nodePacked 22 1 false
    [(0xe7a7e037e5b76ca6, .force 60 41 (.force 12 8 (.force 28 44 (.force 25 19 (.force 38 51 (.fork 6 9 54)))))),
    (0x800000000000340, .force 1 2 (.force 41 60 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))),
    (0x1000, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.force 55 38 (.force 7 39 (.force 5 6 (.force 37 53 (.force 63 43 (.force 51 59 (.force 35 19 (.force 34 17 (.fork 33 32 45))))))))))))),
    (0x8198818080000, .force 41 60 (.force 1 2 (.force 12 8 (.force 21 61 (.force 38 55 (.fork 6 9 54)))))),
    (0x40000002000000, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.force 55 38 (.force 7 39 (.force 6 5 (.fork 12 8 9)))))))),
    (0x4000000000, .force 1 2 (.force 12 8 (.force 9 6 (.force 13 5 (.force 41 60 (.force 21 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))))),
    (0x20000000000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.force 38 54 (.force 21 55 (.force 53 37 (.force 23 20 (.force 25 51 (.force 29 17 (.fork 63 43 46))))))))))),
    (0x1000000000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 38 54 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_10040002000000 : Winning 30 0x19 0x10040002000000 :=
  nodePacked 5 1 false
    [(0xf7effbfffdff7206, .force 7 6 (.fork 15 10 11)),
    (0x8000000000000c0, .force 8 12 (.force 10 15 (.force 9 11 (.fork 1 2 13)))),
    (0x8c00, .force 6 7 (.fork 12 8 9))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_10040002000100,
     True.intro⟩

public theorem win_19_20000000200100 : Winning 30 0x19 0x20000000200100 :=
  nodePacked 48 1 false
    [(0xffd2ffd0ffd0fec0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 5, 16, 17, 18, 32, 33, 34, 37, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100a00010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100a00100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100b00000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100a00002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100a00020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100a00200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100a00004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100a00040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100a00400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100e00000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100a08000,
     True.intro⟩

public theorem win_19_20000000201000 : Winning 30 0x19 0x20000000201000 :=
  nodePacked 48 1 false
    [(0xffd4ffd07bd0efc0, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x884000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 2, 5, 16, 17, 18, 32, 33, 34, 37, 51] (by decide +kernel)
    ⟨moveForcesPacked 33 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11049_1000000a00210),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000a00100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000b00000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000a00002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000a00020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000a00200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000a00004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000a00040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000a00400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000e00000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1100b_1000020208004),
     True.intro⟩

public theorem win_19_20002000001000 : Winning 30 0x19 0x20002000001000 :=
  nodePacked 21 1 false
    [(0x3000000000500006, .force 55 38 (.force 63 42 (.force 51 59 (.force 19 35 (.force 23 43 (.force 27 31 (.fork 39 7 15))))))),
    (0x4fdf70deff0fefe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xb0000800000, .force 55 38 (.force 2 1 (.force 63 42 (.force 51 59 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))),
    (0x8000800100000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 34 17 (.force 60 22 (.force 40 20 (.fork 42 43 46))))))))),
    (0x40000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_30000000000002 : Winning 30 0x19 0x30000000000002 :=
  nodePacked 22 2 false
    [(0xcc04fdb7edb7eca4, .force 12 8 (.force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))),
    (0x203000000000240, .force 12 8 (.force 60 41 (.force 20 40 (.force 28 44 (.force 25 19 (.force 38 51 (.fork 21 23 55))))))),
    (0x1100, .force 60 41 (.force 20 40 (.force 21 23 (.force 38 55 (.force 54 6 (.force 42 63 (.force 51 57 (.fork 34 17 46)))))))),
    (0x108020812080000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 42 62 (.force 21 63 (.fork 38 54 55)))))))),
    (0x2000004000000000, .force 41 60 (.force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 42 62 (.force 63 21 (.fork 43 23 40))))))))),
    (0x1000000000000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 42 62 (.force 63 21 (.force 46 29 (.fork 38 34 54)))))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_e0000000000004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_d0000000000004,
     True.intro⟩

public theorem win_19_30000000000004 : Winning 30 0x19 0x30000000000004 :=
  nodePacked 22 1 false
    [(0xef07edb7edb7eca2, .force 60 41 (.force 12 8 (.force 28 44 (.force 25 19 (.force 38 51 (.fork 6 9 54)))))),
    (0x4000000040, .force 8 12 (.force 60 41 (.force 20 40 (.force 21 23 (.force 42 63 (.force 25 59 (.force 29 17 (.force 28 19 (.force 16 24 (.fork 31 26 30)))))))))),
    (0x2000300, .force 60 41 (.force 20 40 (.force 21 23 (.force 42 63 (.force 38 55 (.force 54 6 (.force 34 46 (.fork 51 17 57)))))))),
    (0x1000, .force 60 41 (.force 20 40 (.force 21 23 (.force 38 55 (.force 54 6 (.force 51 57 (.force 34 17 (.fork 42 46 63)))))))),
    (0x8100810080000, .force 12 8 (.force 6 9 (.force 60 41 (.force 20 40 (.force 21 23 (.fork 38 54 55)))))),
    (0x20000000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 38 54 (.force 55 21 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 26 27 (.force 14 50 (.fork 15 10 13))))))))))))),
    (0x1000000000000000, .force 12 8 (.force 6 9 (.force 38 54 (.force 55 21 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 26 30 (.force 50 14 (.fork 48 33 49)))))))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_e0000000000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_d0000000000002,
     True.intro⟩

public theorem win_19_30000000000020 : Winning 30 0x19 0x30000000000020 :=
  nodePacked 21 1 false
    [(0x7707bbbbddddeec6, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0x808404422021100, .force 63 42 (.force 1 2 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x40000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 41 61 (.force 22 60 (.fork 38 54 55)))))),
    (0x40000000000000, .force 55 38 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))),
    (0x8000000000000000, .force 12 8 (.force 9 6 (.force 1 2 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55)))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_b0000000000020,
     True.intro⟩

public theorem win_19_30000000000040 : Winning 30 0x19 0x30000000000040 :=
  nodePacked 22 1 false
    [(0xe000000000000006, .force 12 8 (.force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.force 20 40 (.fork 21 23 55))))))),
    (0xf0ff8ffff0fffa0, .force 60 41 (.force 2 1 (.force 20 40 (.force 42 62 (.fork 21 23 63))))),
    (0x30000900000, .force 2 1 (.force 8 12 (.force 42 62 (.force 21 63 (.force 25 59 (.force 19 28 (.force 51 35 (.fork 17 29 34)))))))),
    (0x200000, .force 2 1 (.force 8 12 (.force 42 62 (.force 25 59 (.force 41 60 (.force 9 57 (.force 11 10 (.force 40 43 (.fork 56 24 26))))))))),
    (0x40000000000, .force 1 2 (.force 12 8 (.force 41 60 (.force 21 61 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.fork 38 51 55))))))))),
    (0x1000000000000000, .force 2 1 (.force 8 12 (.force 42 62 (.force 59 25 (.force 63 21 (.force 43 23 (.force 11 27 (.force 10 9 (.fork 15 5 7)))))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_e0000000000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_d0000000000020,
     True.intro⟩

public theorem win_19_30000000000080 : Winning 30 0x19 0x30000000000080 :=
  nodePacked 22 1 false
    [(0xe000050000b00006, .force 60 41 (.force 12 8 (.force 28 44 (.force 6 9 (.force 25 19 (.fork 38 51 54)))))),
    (0xf0ff8ffff0fff60, .force 60 41 (.force 2 1 (.force 20 40 (.force 42 62 (.fork 21 23 63))))),
    (0x20000000000, .force 2 1 (.force 12 8 (.force 6 9 (.force 42 62 (.force 21 63 (.fork 38 54 55)))))),
    (0x1000000000000000, .force 2 1 (.force 42 62 (.force 63 21 (.force 12 8 (.force 46 29 (.force 38 34 (.fork 6 9 54)))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_e0000000000010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_d0000000000010,
     True.intro⟩

public theorem win_19_30000000000100 : Winning 30 0x19 0x30000000000100 :=
  nodePacked 21 1 false
    [(0x7643000000500006, .force 55 38 (.force 63 42 (.force 23 43 (.force 7 39 (.force 15 11 (.fork 5 6 10)))))),
    (0x90cf0ffff8ffee0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xb0000000000, .force 55 38 (.force 42 63 (.force 2 1 (.force 22 62 (.force 23 20 (.force 7 39 (.force 5 6 (.fork 15 10 11)))))))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 38 (.force 7 39 (.force 5 6 (.fork 15 10 11))))))))]
    [55, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_b0000000000100,
     moveForcesPacked 55 38 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600248_40020000001c00),
     True.intro⟩

public theorem win_19_30000000000200 : Winning 30 0x19 0x30000000000200 :=
  nodePacked 21 1 false
    [(0x70000b0000d00006, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0xf0ff0ffff0ffde0, .force 63 42 (.force 1 2 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x40040000000000, .force 55 38 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 39 (.force 15 11 (.fork 5 6 10)))))))),
    (0x8000000000000000, .force 12 8 (.force 1 2 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_b0000000000200,
     True.intro⟩

public theorem win_19_30000000000400 : Winning 30 0x19 0x30000000000400 :=
  nodePacked 21 1 false
    [(0x5001030000d00006, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0x2b0ef8ffff0ffbe0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x40040000000000, .force 55 38 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 39 (.force 6 5 (.fork 12 8 9)))))))),
    (0x8400000000000000, .force 12 8 (.force 1 2 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_b0000000000400,
     True.intro⟩

public theorem win_19_30000000001000 : Winning 30 0x19 0x30000000001000 :=
  nodePacked 21 1 false
    [(0x3040000000500006, .force 55 38 (.force 63 42 (.force 23 43 (.force 7 39 (.force 15 11 (.fork 5 6 10)))))),
    (0x4f0ff0ffff0fefe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xb0000800000, .force 55 38 (.force 63 42 (.force 2 1 (.force 51 59 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))),
    (0x40000000000, .force 55 38 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 39 (.force 5 6 (.fork 15 10 11))))))))]
    [55, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_b0000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_8030000000001000,
     True.intro⟩

public theorem win_19_30000000004000 : Winning 30 0x19 0x30000000004000 :=
  nodePacked 21 1 false
    [(0x3707bbbb9dddaee6, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0x4808404462021100, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x8000040000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 41 61 (.force 55 38 (.force 23 39 (.fork 22 20 60)))))))),
    (0x40000000000000, .force 55 38 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_b0000000004000,
     True.intro⟩

public theorem win_19_30000000008000 : Winning 30 0x19 0x30000000008000 :=
  nodePacked 21 1 false
    [(0x7707bbbbdddd6ee6, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0x808404422021100, .force 63 42 (.force 1 2 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8040040000000000, .force 55 38 (.force 1 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 23 39 (.force 22 20 (.fork 41 60 61))))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_b0000000008000,
     True.intro⟩

public theorem win_19_40000000200100 : Winning 30 0x19 0x40000000200100 :=
  nodePacked 12 1 false
    [(0x800, .force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))),
    (0xffbfffffffdf2000, .force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14))))]
    [1, 2, 5, 6, 7, 9, 10, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_200000000200014,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_200000000200104,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_200000000200024,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_200000000200204,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101b_40000000200184),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_200000000200044,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_200000000200404,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_200000000200804,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_200000000208004,
     True.intro⟩

public theorem win_19_40000000201000 : Winning 30 0x19 0x40000000201000 :=
  nodePacked 15 1 false
    [(0xffbfffffffdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20000000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20000000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20000000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20000000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20000000408100,
     True.intro⟩

public theorem win_19_40002000001000 : Winning 30 0x19 0x40002000001000 :=
  nodePacked 60 1 false
    [(0x6, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46)))))))),
    (0x2fbfd0ddff0fefe0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x10200100000, .force 41 22 (.force 1 2 (.force 21 61 (.force 42 63 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46)))))))),
    (0xc0002e0000e00000, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_70000000000000 : Winning 30 0x19 0x70000000000000 :=
  nodePacked 55 1 false
    [(0x6, .force 21 38 (.force 12 8 (.force 6 9 (.force 63 42 (.force 23 43 (.fork 7 5 39)))))),
    (0xf7a0, .force 21 38 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x40, .force 38 21 (.force 1 2 (.force 12 8 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))),
    (0xff0fffffffff0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000000001002 : Winning 30 0x19 0x80000000001002 :=
  nodePacked 15 2 false
    [(0xff7fffffffff6304, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10000000008044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10000000008024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10000000008014,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10000000008204,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10000000008104,
     True.intro⟩

public theorem win_19_80000000001004 : Winning 30 0x19 0x80000000001004 :=
  nodePacked 15 1 false
    [(0xff7fffffffff6302, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10000000008042,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10000000008022,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10000000008012,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10000000008202,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10000000008102,
     True.intro⟩

public theorem win_19_80000000001020 : Winning 30 0x19 0x80000000001020 :=
  nodePacked 48 1 false
    [(0xff70fff0fff8efc0, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080020002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080020004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080020010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080020020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080020040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080020100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080020200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080020400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080028000,
     True.intro⟩

public theorem win_19_80000000001040 : Winning 30 0x19 0x80000000001040 :=
  nodePacked 48 1 false
    [(0xff70fff8fff0efa0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2000000000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080040002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080040004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080040010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080040020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080040040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080040100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080040200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080040400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080048000,
     True.intro⟩

public theorem win_19_80000000001080 : Winning 30 0x19 0x80000000001080 :=
  nodePacked 48 1 false
    [(0xff70ff70ff78ef60, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 23, 32, 33, 34, 39, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080080002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080080004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080080010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080080020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080080040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080880000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080080100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080080200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080080400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000088080000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080088000,
     True.intro⟩

public theorem win_19_80000000001100 : Winning 30 0x19 0x80000000001100 :=
  nodePacked 22 1 false
    [(0xc000000010a00006, .force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x2f7fe0ffef1feee0, .force 2 1 (.force 42 62 (.force 41 60 (.force 63 21 (.fork 43 23 40))))),
    (0x1b0000000000, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))))),
    (0x40000000000, .force 1 2 (.force 41 60 (.force 21 61 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_8010000000008800,
     True.intro⟩

public theorem win_19_80000000001200 : Winning 30 0x19 0x80000000001200 :=
  nodePacked 48 1 false
    [(0xff74fff0fff0ede0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000280000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000280000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000280000010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000280000020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000280000040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000280000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000280000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000280000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000280008000,
     True.intro⟩

public theorem win_19_80000000001400 : Winning 30 0x19 0x80000000001400 :=
  nodePacked 48 1 false
    [(0xff70fff8fff0ebe0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2000000000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000480000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000480000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000480000010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000480000020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000480000040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000480000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000480000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000480000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000480008000,
     True.intro⟩

public theorem win_19_80000000001800 : Winning 30 0x19 0x80000000001800 :=
  nodePacked 60 1 false
    [(0xe000000000200006, .force 20 40 (.force 52 36 (.force 48 56 (.force 18 33 (.force 22 41 (.force 26 30 (.fork 37 7 15))))))),
    (0xf7ff0ffff8fe7e0, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0xc0000400000, .force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.force 1 2 (.fork 17 49 51)))))))),
    (0x10000000000, .force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.force 10 15 (.force 48 56 (.force 26 58 (.fork 16 31 32))))))))))))]
    [20, 41] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_200402010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_200402008000,
     True.intro⟩

public theorem win_19_80000000003000 : Winning 30 0x19 0x80000000003000 :=
  nodePacked 60 1 false
    [(0xa000000000a00006, .force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x4f7ff0ffff0f0fe0, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0xe0000400000, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x10000000000, .force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 48 56 (.force 32 16 (.fork 37 7 47)))))))))]
    [14, 15, 20] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_200000402000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20402000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_402010200,
     True.intro⟩

public theorem win_19_80000000005000 : Winning 30 0x19 0x80000000005000 :=
  nodePacked 48 1 false
    [(0xff72fff0fff00fe0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 13, 15, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_5000080000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_5000080000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_7000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_d000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_5000080000010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_5000080000020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_5000080000040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_5000080000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_5000080000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_5000080000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_5000080008000,
     True.intro⟩

public theorem win_19_80000000009000 : Winning 30 0x19 0x80000000009000 :=
  nodePacked 48 1 false
    [(0xff70fff0fff80fe0, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 13, 14, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000080000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000080000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_b000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_d000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000080000010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000080000020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000080000040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000080000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000080000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000080000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000080008000,
     True.intro⟩

public theorem win_19_80000000011000 : Winning 30 0x19 0x80000000011000 :=
  nodePacked 22 1 false
    [(0xe000000010a00006, .force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0xf7fe0ffef1eefe0, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0xd0000000000, .force 1 2 (.force 41 60 (.force 21 61 (.force 20 23 (.force 52 36 (.force 7 37 (.force 15 11 (.fork 5 6 10)))))))),
    (0x120000000000, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_8010000000088000,
     True.intro⟩

public theorem win_19_80000000021000 : Winning 30 0x19 0x80000000021000 :=
  nodePacked 22 1 false
    [(0xe002000010a00006, .force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0xf7de0fdef1defe0, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0xd0200000000, .force 1 2 (.force 41 60 (.force 21 61 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))))),
    (0x120000000000, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_8010000000048000,
     True.intro⟩

public theorem win_19_80000000041000 : Winning 30 0x19 0x80000000041000 :=
  nodePacked 22 1 false
    [(0xc000000010a00006, .force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x2f7fe0ffef1befe0, .force 2 1 (.force 42 62 (.force 41 60 (.force 63 21 (.fork 43 23 40))))),
    (0x1b0000000000, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))))),
    (0x40000000000, .force 1 2 (.force 41 60 (.force 21 61 (.force 20 23 (.force 52 36 (.force 7 37 (.force 15 11 (.fork 5 6 10))))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_8010000000028000,
     True.intro⟩

public theorem win_19_80000000081000 : Winning 30 0x19 0x80000000081000 :=
  nodePacked 60 1 false
    [(0xe000000000a00006, .force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0xf7ff8ffff07efe0, .force 2 1 (.force 20 40 (.force 22 41 (.force 42 62 (.fork 21 23 63))))),
    (0x60000400000, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x10000000000, .force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 48 56 (.force 32 16 (.fork 37 7 47)))))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_1402010000,
     True.intro⟩

public theorem win_19_80000000101000 : Winning 30 0x19 0x80000000101000 :=
  nodePacked 48 1 false
    [(0xff72fff0ffe0efe0, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x80000, .force 32 16 (.force 1 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080020010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080020100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080020002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080020020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080020200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080020004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080020040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080020400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080028000,
     True.intro⟩

public theorem win_19_80000000200100 : Winning 30 0x19 0x80000000200100 :=
  nodePacked 12 1 false
    [(0xdf7ffdffffdf0800, .force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))),
    (0x2000020000002000, .force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14))))]
    [1, 2, 5, 6, 7, 9, 10, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000000200014,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000000200104,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000000200024,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000000200204,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000000202004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000000200044,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000000200404,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000000200804,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000000208004,
     True.intro⟩

public theorem win_19_80000000201000 : Winning 30 0x19 0x80000000201000 :=
  nodePacked 15 1 false
    [(0xff7fffffffdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10000000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10000000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10000000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10000000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10000000408100,
     True.intro⟩

public theorem win_19_80000000401000 : Winning 30 0x19 0x80000000401000 :=
  nodePacked 48 1 false
    [(0xff70fff8ffb0efe0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2000000000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080400002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080400004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080400010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080400020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080400040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080400100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080400200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080400400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080408000,
     True.intro⟩

public theorem win_19_80000000801000 : Winning 30 0x19 0x80000000801000 :=
  nodePacked 48 1 false
    [(0xff74ff70ff70ef60, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 2, 7, 16, 17, 18, 32, 33, 34, 39, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080800002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080800004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080880000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080800010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080800020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080800040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080800100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080800200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080800400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000088800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000080808000,
     True.intro⟩

public theorem win_19_80000001000004 : Winning 30 0x19 0x80000001000004 :=
  nodePacked 5 1 false
    [(0xff7ffffffeff3302, .force 7 6 (.fork 15 10 11)),
    (0x80, .force 12 8 (.force 9 6 (.force 13 1 (.fork 15 10 14)))),
    (0xcc00, .force 6 7 (.fork 12 8 9))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_80000001000044,
     True.intro⟩

public theorem win_19_80000001000020 : Winning 30 0x19 0x80000001000020 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35)))))),
    (0xff70fff1fef0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 25 38 (.force 21 29 (.force 41 61 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000001000040 : Winning 30 0x19 0x80000001000040 :=
  nodePacked 51 1 false
    [(0x4000000040006, .force 17 34 (.force 19 35 (.force 12 8 (.force 25 38 (.force 21 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))),
    (0xff70fff0fef1ffa0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x400020000, .force 1 2 (.force 12 8 (.force 38 25 (.force 35 19 (.force 41 44 (.force 21 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))))))),
    (0x3000b00080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 25 38 (.force 21 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000001000080 : Winning 30 0x19 0x80000001000080 :=
  nodePacked 60 1 false
    [(0x20000c0000310006, .force 41 22 (.force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.fork 44 28 35)))))),
    (0x4f6ff05fee0eff60, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x8000022010400000, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 8 12 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))),
    (0x10010000000000, .force 8 12 (.force 22 41 (.force 2 1 (.force 42 62 (.force 25 59 (.force 19 28 (.force 21 63 (.force 51 35 (.fork 17 29 34)))))))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_710000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_e10000000,
     True.intro⟩

public theorem win_19_80000001000100 : Winning 30 0x19 0x80000001000100 :=
  nodePacked 42 1 false
    [(0x4, .force 63 21 (.force 43 23 (.force 40 41 (.force 20 60 (.force 36 52 (.force 32 44 (.force 37 47 (.force 48 16 (.force 26 15 (.fork 58 10 53)))))))))),
    (0x2e7ff0fffe1ffee0, .force 2 1 (.force 22 62 (.force 41 60 (.force 63 21 (.fork 43 23 40))))),
    (0x4000000000800000, .force 1 2 (.force 21 63 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0xa0000000000, .force 2 1 (.force 22 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))))]
    [1, 21, 22, 40, 56, 60, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_800001000000014,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_800041000000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_800021000000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_800001000100010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_810001000000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_1800001000000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_8800001000000010,
     True.intro⟩

public theorem win_19_80000001000200 : Winning 30 0x19 0x80000001000200 :=
  nodePacked 51 1 false
    [(0x7000000050006, .force 17 34 (.force 19 35 (.force 12 8 (.force 25 38 (.force 21 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))),
    (0xff70fff1fef0fde0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x600020000, .force 1 2 (.force 12 8 (.force 38 25 (.force 35 19 (.force 41 44 (.force 21 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))))))),
    (0x800080000, .force 1 2 (.force 12 8 (.force 38 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000001000400 : Winning 30 0x19 0x80000001000400 :=
  nodePacked 51 1 false
    [(0x5000700070006, .force 12 8 (.force 38 25 (.force 35 19 (.force 41 44 (.force 22 60 (.fork 6 9 54)))))),
    (0xff72fff0fef0fbe0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 25 38 (.force 21 29 (.force 41 61 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000001001000 : Winning 30 0x19 0x80000001001000 :=
  nodePacked 48 1 false
    [(0xff70fff8fef0efe0, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x80000, .force 32 16 (.force 1 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2000000000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x4000000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000280000010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000280000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000280000002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000280000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000280000200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000280000004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000280000040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000280000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000280008000,
     True.intro⟩

public theorem win_19_80000001004000 : Winning 30 0x19 0x80000001004000 :=
  nodePacked 51 1 false
    [(0x5000700070006, .force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.fork 6 9 54)))))),
    (0xff72fff0fef0bfe0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 25 38 (.force 21 29 (.force 41 61 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000001008000 : Winning 30 0x19 0x80000001008000 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0xff70fff1fef07fe0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 13 5 (.force 25 38 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000002000002 : Winning 30 0x19 0x80000002000002 :=
  nodePacked 60 2 false
    [(0xe76eeaeeeceeeee4, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0x801000011011100, .force 22 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x141100000000, .force 41 22 (.force 8 12 (.force 40 20 (.force 56 24 (.force 48 52 (.force 33 18 (.force 37 45 (.fork 26 11 15)))))))),
    (0x10000000000000, .force 41 22 (.force 8 12 (.force 40 20 (.force 56 24 (.force 43 42 (.force 11 26 (.force 27 59 (.force 10 9 (.fork 15 5 7)))))))))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_400011020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_480001020,
     True.intro⟩

public theorem win_19_80000002000004 : Winning 30 0x19 0x80000002000004 :=
  nodePacked 60 1 false
    [(0xe76eeaeeeceeeee2, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0x801000011011100, .force 22 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x11000100000, .force 41 22 (.force 12 8 (.force 6 9 (.force 7 5 (.force 11 15 (.force 56 26 (.force 48 52 (.force 16 32 (.force 18 33 (.force 44 28 (.force 19 17 (.fork 35 38 51)))))))))))),
    (0x100100000000, .force 41 22 (.force 20 40 (.force 12 8 (.force 6 9 (.force 7 5 (.force 11 15 (.force 56 26 (.fork 52 36 48)))))))),
    (0x40000000000, .force 8 12 (.force 40 20 (.force 56 24 (.force 48 52 (.force 16 32 (.force 22 41 (.force 18 33 (.force 17 19 (.force 26 30 (.force 21 31 (.force 37 15 (.force 53 5 (.force 63 58 (.force 61 62 (.force 57 49 (.fork 51 34 54)))))))))))))))),
    (0x10000000000000, .force 41 22 (.force 8 12 (.force 40 20 (.force 56 24 (.force 26 11 (.force 42 43 (.force 21 63 (.force 16 31 (.force 48 32 (.force 33 18 (.fork 37 15 45)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000002000020 : Winning 30 0x19 0x80000002000020 :=
  nodePacked 60 1 false
    [(0xe76eeaeeeceeeec6, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0x811101101011100, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0x100000, .force 1 2 (.force 41 22 (.force 21 61 (.force 8 12 (.force 42 63 (.force 40 43 (.force 56 24 (.force 48 52 (.force 33 18 (.force 37 45 (.fork 32 16 47))))))))))),
    (0x40010000000, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x10000000000, .force 12 8 (.force 28 44 (.force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 36 52 (.fork 24 16 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000002000040 : Winning 30 0x19 0x80000002000040 :=
  nodePacked 60 1 false
    [(0xe200020000e00206, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0xd7ff8fffd0ffda0, .force 22 41 (.force 2 1 (.force 20 40 (.force 42 62 (.fork 21 23 63))))),
    (0x100000, .force 8 12 (.force 1 2 (.force 41 22 (.force 21 61 (.force 42 63 (.force 40 43 (.force 56 24 (.force 26 11 (.force 16 31 (.fork 48 32 52)))))))))),
    (0x10000000000, .force 12 8 (.force 28 44 (.force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 36 52 (.fork 24 16 48))))))))),
    (0x40000000000, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000002000080 : Winning 30 0x19 0x80000002000080 :=
  nodePacked 48 1 false
    [(0xa000e000e0006, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xff74ff70fd70ff60, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 12 8 (.force 36 24 (.force 52 20 (.force 9 6 (.force 56 60 (.force 13 5 (.force 14 15 (.force 26 38 (.force 41 11 (.force 45 37 (.fork 61 21 29)))))))))))))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2080880000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2088080000,
     True.intro⟩

public theorem win_19_80000002000100 : Winning 30 0x19 0x80000002000100 :=
  nodePacked 42 1 false
    [(0x4000000000000004, .force 63 21 (.force 43 23 (.force 40 41 (.force 20 60 (.force 36 52 (.force 32 44 (.force 37 47 (.force 48 16 (.force 26 15 (.fork 58 10 53)))))))))),
    (0x2f7ff0ffdd1dfee0, .force 2 1 (.force 22 62 (.force 41 60 (.force 63 21 (.fork 43 23 40))))),
    (0xb0020020000, .force 2 1 (.force 22 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))))),
    (0x8000000000800000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))))]
    [1, 21, 22, 60] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_800004000000014,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_800044000000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_800024000000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_1800004000000010,
     True.intro⟩

public theorem win_19_80000002000200 : Winning 30 0x19 0x80000002000200 :=
  nodePacked 41 1 false
    [(0xe000080000a00006, .force 12 8 (.force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))),
    (0xf7ff1fffd0ffde0, .force 1 2 (.force 21 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x100000, .force 8 12 (.force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.force 56 24 (.force 26 11 (.force 16 31 (.force 48 32 (.fork 60 22 52)))))))))),
    (0x400000, .force 8 12 (.force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.force 56 24 (.force 26 11 (.force 16 31 (.force 48 32 (.fork 60 20 52)))))))))),
    (0x40000000000, .force 1 2 (.force 21 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 7 37 (.force 15 11 (.fork 5 6 10))))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_8100002000000020,
     True.intro⟩

public theorem win_19_80000002000400 : Winning 30 0x19 0x80000002000400 :=
  nodePacked 60 1 false
    [(0xe200020000e00006, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0xd7ff8fffd0ff9e0, .force 2 1 (.force 22 41 (.force 42 62 (.force 20 40 (.fork 21 23 63))))),
    (0x40000000200, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x100000, .force 1 2 (.force 41 22 (.force 21 61 (.force 8 12 (.force 42 63 (.force 40 43 (.force 56 24 (.force 48 52 (.force 33 18 (.force 37 45 (.fork 32 16 47))))))))))),
    (0x10000000000, .force 12 8 (.force 28 44 (.force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 36 52 (.fork 24 16 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000002001000 : Winning 30 0x19 0x80000002001000 :=
  nodePacked 60 1 false
    [(0xa000000010a80006, .force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x4f77f0bfed07efe0, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0xe0000400000, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x10000000000, .force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 48 56 (.force 32 16 (.fork 37 7 47)))))))))]
    [20, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_402011000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_8000402001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_4402001000,
     True.intro⟩

public theorem win_19_80000002004000 : Winning 30 0x19 0x80000002004000 :=
  nodePacked 48 1 false
    [(0xa000e000e0446, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xff74fff0fdf0bba0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x100000000, .force 12 8 (.force 6 9 (.force 7 5 (.force 36 24 (.force 52 20 (.force 22 37 (.fork 60 41 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000002008000 : Winning 30 0x19 0x80000002008000 :=
  nodePacked 48 1 false
    [(0xa000e000e0006, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xff74fff0fdf07fe0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x100000000, .force 12 8 (.force 6 9 (.force 7 5 (.force 36 24 (.force 52 20 (.force 22 37 (.fork 60 41 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000004001000 : Winning 30 0x19 0x80000004001000 :=
  nodePacked 48 1 false
    [(0xff72fff0fbf0efe0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1004080000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1004080000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1004080000010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1004080000020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1004080000040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1004080000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1004080000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1004080000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1004080008000,
     True.intro⟩

end TicTacToe.Qubic
