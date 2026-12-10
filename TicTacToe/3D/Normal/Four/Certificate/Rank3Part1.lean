module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_201002 : Winning 30 0x29 0x201002 :=
  nodePacked 41 2 false
    [(0xeefcddddbb096354, .force 60 22 (.force 15 10 (.force 45 30 (.force 11 7 (.force 37 33 (.fork 26 48 56)))))),
    (0x102200240860000, .force 22 60 (.force 15 10 (.force 7 11 (.force 37 52 (.force 48 26 (.force 6 4 (.force 38 54 (.force 36 39 (.force 44 35 (.fork 32 16 40)))))))))),
    (0x4100000, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 60 (.force 38 54 (.force 44 35 (.force 37 52 (.force 36 39 (.force 32 40 (.force 33 45 (.fork 48 16 18)))))))))))]
    [7, 10, 11, 15, 22, 37, 48, 60] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000008102,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000008042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000008012,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000009002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_60000008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20002008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8020000008002,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_201049_8000004000008210),
     True.intro⟩

public theorem win_29_201010 : Winning 30 0x29 0x201010 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xff70ffb1ffd0efc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 9 13 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1000004210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1000080210000,
     True.intro⟩

public theorem win_29_201040 : Winning 30 0x29 0x201040 :=
  nodePacked 48 1 false
    [(0xc004d020b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xfff2ffb0fdd0ef90, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000000240004,
     True.intro⟩

public theorem win_29_201080 : Winning 30 0x29 0x201080 :=
  nodePacked 48 1 false
    [(0x4, .force 16 32 (.force 18 33 (.force 19 17 (.force 15 10 (.force 26 37 (.force 22 30 (.force 25 28 (.force 27 24 (.fork 51 35 39))))))))),
    (0xfff2ffb0fdd0ef50, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 2 1 (.force 18 33 (.force 50 34 (.force 10 15 (.force 14 6 (.force 26 38 (.force 22 30 (.fork 42 58 62)))))))),
    (0xc004402020000, .force 2 1 (.force 33 18 (.force 15 10 (.force 37 26 (.force 41 45 (.force 22 60 (.force 42 62 (.fork 32 16 47)))))))),
    (0x9000c0000, .force 1 2 (.force 13 9 (.force 15 10 (.force 37 26 (.force 49 25 (.force 17 33 (.fork 51 34 50)))))))]
    [1, 33] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000000280002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000000280200,
     True.intro⟩

public theorem win_29_201100 : Winning 30 0x29 0x201100 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 19 35 (.fork 23 31 63)))))),
    (0xfff0fff1ffd0eed0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.force 11 7 (.fork 48 26 50)))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 9 13 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_201200 : Winning 30 0x29 0x201200 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 19 35 (.fork 23 31 63)))))),
    (0xfff0fff1ffd0edd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x80000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.force 15 10 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))))))),
    (0x800000000, .force 17 34 (.force 15 10 (.force 1 2 (.force 33 49 (.force 18 48 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 16 31))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_201400 : Winning 30 0x29 0x201400 :=
  nodePacked 48 1 false
    [(0xfff2ffb0fdd0ebd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4802000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000400200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000400200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000400200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000400200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000400200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000400200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000400200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000400200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000400208000,
     True.intro⟩

public theorem win_29_201800 : Winning 30 0x29 0x201800 :=
  nodePacked 48 1 false
    [(0x6000402020006, .force 33 18 (.force 15 10 (.force 37 26 (.force 41 45 (.force 22 60 (.force 7 52 (.force 6 4 (.force 38 54 (.force 36 39 (.force 44 35 (.fork 32 16 40))))))))))),
    (0xfff0ffb0fdd8e7d0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 18 33 (.force 2 1 (.force 50 34 (.force 10 15 (.force 14 6 (.force 26 38 (.force 42 58 (.fork 22 30 62)))))))),
    (0x8004900000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 15 10 (.force 37 26 (.fork 13 9 25))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000800200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000800200200,
     True.intro⟩

public theorem win_29_202002 : Winning 30 0x29 0x202002 :=
  nodePacked 41 2 false
    [(0xeeeefdddbb9b5354, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x111002244040000, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 60 (.force 38 54 (.force 35 44 (.force 51 19 (.fork 12 9 25)))))))),
    (0x1000000000000000, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 33 18 (.force 32 16 (.force 35 34 (.force 38 44 (.force 50 14 (.fork 51 19 49))))))))))]
    [7, 10, 11, 15, 22] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000002102,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000002042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000002012,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000003002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_60000002002,
     True.intro⟩

public theorem win_29_202004 : Winning 30 0x29 0x202004 :=
  nodePacked 6 1 false
    [(0xffffffffffdf5302, .force 15 10 (.fork 7 4 11)),
    (0x8c00, .force 4 7 (.fork 12 8 9))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_202014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_202084,
     True.intro⟩

public theorem win_29_202010 : Winning 30 0x29 0x202010 :=
  nodePacked 51 1 false
    [(0x7002602070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xff70ff91fdd0dfc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 10 15 (.force 2 1 (.force 6 14 (.force 12 9 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46))))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_2000004210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_2000080210000,
     True.intro⟩

public theorem win_29_202040 : Winning 30 0x29 0x202040 :=
  nodePacked 48 1 false
    [(0xc000d000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xfff2fff0ffd0df90, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_2000000240004,
     True.intro⟩

public theorem win_29_202080 : Winning 30 0x29 0x202080 :=
  nodePacked 48 1 false
    [(0x2, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 2 50 (.force 10 15 (.force 6 14 (.force 12 9 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))))),
    (0x4, .force 16 32 (.force 18 33 (.force 19 17 (.force 15 10 (.force 26 37 (.force 22 30 (.force 25 28 (.force 27 24 (.fork 51 35 39))))))))),
    (0xfff2fff0ffd0df50, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x8000000090000, .force 2 1 (.force 18 33 (.force 50 34 (.force 10 15 (.force 14 6 (.force 26 38 (.force 22 30 (.fork 42 58 62)))))))),
    (0x4000e00060000, .force 2 1 (.force 16 32 (.force 10 15 (.force 6 14 (.force 12 9 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))),
    (0x100000000, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.force 16 19 (.force 10 15 (.force 6 14 (.force 12 9 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_202100 : Winning 30 0x29 0x202100 :=
  nodePacked 51 1 false
    [(0x3000704070006, .force 35 19 (.force 15 10 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))),
    (0xfff4fff07bd0ded0, .force 19 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x880080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.force 4 7 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_202200 : Winning 30 0x29 0x202200 :=
  nodePacked 51 1 false
    [(0x3000704070006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))),
    (0xfff4fff07bd0ddd0, .force 19 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x80000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.force 15 10 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))))))),
    (0x80000000, .force 17 34 (.force 15 10 (.force 1 2 (.force 33 49 (.force 18 48 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 16 35)))))))))),
    (0x800000000, .force 17 34 (.force 15 10 (.force 1 2 (.force 33 49 (.force 18 48 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 16 31))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_202400 : Winning 30 0x29 0x202400 :=
  nodePacked 12 1 false
    [(0xffffffffffdfc006, .force 4 8 (.fork 6 7 9))]
    [4, 6, 7, 8, 9, 11] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_200482,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_200680,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_202480,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_200484,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_2004c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_202c00,
     True.intro⟩

public theorem win_29_203000 : Winning 30 0x29 0x203000 :=
  nodePacked 48 1 false
    [(0xc004d000b4006, .force 15 10 (.force 11 7 (.force 18 33 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0xfff2ffb0fdd00fd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x202040000, .force 15 10 (.force 7 11 (.force 2 1 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_b000000200000,
     True.intro⟩

public theorem win_29_204002 : Winning 30 0x29 0x204002 :=
  nodePacked 41 2 false
    [(0xeefefdddbb9b3310, .force 15 10 (.force 11 7 (.force 26 56 (.force 22 60 (.force 48 37 (.fork 18 30 33)))))),
    (0x101002244040000, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 60 (.force 38 54 (.force 35 44 (.force 51 19 (.fork 12 9 25)))))))),
    (0x1000000000000000, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 33 18 (.force 32 16 (.force 35 34 (.force 44 38 (.force 36 40 (.force 24 12 (.force 27 25 (.fork 51 19 39))))))))))))]
    [2, 6, 7, 10, 11, 15, 22] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000004006,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000004402,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000004102,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000004042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000004012,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000005002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_60000004002,
     True.intro⟩

public theorem win_29_204004 : Winning 30 0x29 0x204004 :=
  nodePacked 6 1 false
    [(0xffffffffffdf3302, .force 15 10 (.fork 7 4 11)),
    (0x8c00, .force 4 7 (.fork 12 8 9))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_204014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_204084,
     True.intro⟩

public theorem win_29_204010 : Winning 30 0x29 0x204010 :=
  nodePacked 51 1 false
    [(0x2005020722070002, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))),
    (0xdf72fdb0ddd0bfc0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x80000, .force 15 10 (.force 7 11 (.force 39 27 (.force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.force 43 47 (.fork 23 55 63)))))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 9 13 (.force 6 12 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_4000004210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_4000080210000,
     True.intro⟩

public theorem win_29_204040 : Winning 30 0x29 0x204040 :=
  nodePacked 48 1 false
    [(0x2, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 2 50 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))))))),
    (0xfff2fff0ffd0bb90, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x400, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0xc000d000b0000, .force 2 1 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33))))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [2] (by decide +kernel)
    ⟨moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200048009_3000000420002),
     True.intro⟩

public theorem win_29_204200 : Winning 30 0x29 0x204200 :=
  nodePacked 48 1 false
    [(0xc000d000b0002, .force 15 10 (.force 11 7 (.force 26 37 (.force 18 33 (.force 41 56 (.fork 22 30 60)))))),
    (0xfff2fff0ffd0bdd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x40000, .force 2 1 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 42 62 (.force 43 40 (.force 27 59 (.force 51 39 (.force 19 35 (.fork 23 31 63))))))))))))),
    (0x200000000, .force 2 1 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 18 30 (.force 17 19 (.fork 34 50 51))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4000200200004,
     True.intro⟩

public theorem win_29_204400 : Winning 30 0x29 0x204400 :=
  nodePacked 48 1 false
    [(0xfff2fff0ffd0bb90, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x800000040, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49)))))]
    [1, 2, 16, 17, 18, 19, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4000400200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4000400200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4000400200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4000400200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4000400200040,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_4000400200084),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4000400200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4000400200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4000400200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4000400208000,
     True.intro⟩

public theorem win_29_204800 : Winning 30 0x29 0x204800 :=
  nodePacked 48 1 false
    [(0x100000002, .force 33 18 (.force 15 10 (.force 37 26 (.force 41 45 (.force 22 60 (.force 7 52 (.force 6 4 (.force 38 54 (.force 36 39 (.fork 12 9 24)))))))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 10 15 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))))),
    (0xfff2fff0ffd0b7d0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 2 1 (.force 18 33 (.force 50 34 (.force 49 51 (.force 15 10 (.force 26 37 (.force 22 30 (.force 62 42 (.force 58 54 (.force 63 53 (.fork 60 41 61))))))))))),
    (0xc000e000e0000, .force 1 2 (.force 16 32 (.force 9 13 (.force 10 15 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_205000 : Winning 30 0x29 0x205000 :=
  nodePacked 48 1 false
    [(0xc004d020b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0xfff2ffb0fdd00fd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200042000, .force 15 10 (.force 2 1 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [2, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004600080_10005000100008),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_d000000200000,
     True.intro⟩

public theorem win_29_206000 : Winning 30 0x29 0x206000 :=
  nodePacked 12 1 false
    [(0xffffffffffdf8c06, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 9 6 (.force 10 15 (.fork 8 4 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_200882,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_200a80,
     True.intro⟩

public theorem win_29_208002 : Winning 30 0x29 0x208002 :=
  nodePacked 41 2 false
    []
    [2, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000001006,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000001802,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000001402,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000001102,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000001082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000001022,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000001042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000001012,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000009002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000003002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000005002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20800001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20200001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20400001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20100001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_a0000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_60000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_30000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_28000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_22000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_24000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_21000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_820000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_220000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_420000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_120000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000081002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000021002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000041002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000011002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20008001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20002001002,
     moveForcesPacked 60 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004208002_9020000000021),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20001001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000801002,
     moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004008048_1020000401080),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000101002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20080001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20020001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20040001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20010001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_2020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_4020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_1020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_800020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_200020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_400020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_100020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_80020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_40020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_10020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8000020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_2000020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_4000020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_1000020000001002,
     True.intro⟩

public theorem win_29_208004 : Winning 30 0x29 0x208004 :=
  nodePacked 12 1 false
    [(0xffffffffffdf6c02, .force 4 8 (.fork 6 7 9))]
    [4, 6, 7, 8, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_208014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_208044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_208084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_208104,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_208140,
     True.intro⟩

public theorem win_29_208010 : Winning 30 0x29 0x208010 :=
  nodePacked 51 1 false
    [(0xff70ffb1ffd07fc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x10000, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x2000000000000, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x4000000000000, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))]
    [1, 2, 17, 18, 19, 33, 34, 35, 38, 48, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000000210002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000000210004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000000210020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000000210040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000000210080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000000210200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000000210400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000000210800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000004210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000000211000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000080210000,
     True.intro⟩

public theorem win_29_208040 : Winning 30 0x29 0x208040 :=
  nodePacked 48 1 false
    [(0xdff0fdf8ffd07f90, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2002020000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000240002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000240004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000240010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000240020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000240040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000240100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000240200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000240400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000248000,
     True.intro⟩

public theorem win_29_208080 : Winning 30 0x29 0x208080 :=
  nodePacked 12 1 false
    [(0xffffffffffdf4d10, .force 1 2 (.fork 9 6 13))]
    [1, 2, 6, 9, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_208082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_208084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2080c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_208280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20a080,
     True.intro⟩

public theorem win_29_208100 : Winning 30 0x29 0x208100 :=
  nodePacked 12 1 false
    [(0xffffffffffdf4c90, .force 1 2 (.fork 9 6 13))]
    [1, 2, 6, 9, 13] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_208014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_208104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_208140,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_208044,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_208084,
     True.intro⟩

public theorem win_29_208200 : Winning 30 0x29 0x208200 :=
  nodePacked 48 1 false
    [(0xfff4fff07bd07dd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x884000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000200200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000200200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000200200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000200200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000200200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000200200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000200200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000200200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000200208000,
     True.intro⟩

public theorem win_29_208400 : Winning 30 0x29 0x208400 :=
  nodePacked 12 1 false
    [(0x8cef8cef8ccf6006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_208440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_208440,
     True.intro⟩

public theorem win_29_208800 : Winning 30 0x29 0x208800 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xffffffffffdf4590, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_208840,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_208a00,
     True.intro⟩

public theorem win_29_209000 : Winning 30 0x29 0x209000 :=
  nodePacked 48 1 false
    [(0xdff0fdf8ffd00fd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2004020000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x2000000000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 2, 13, 14, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_9000000200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_9000000200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_b000000200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_d000000200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_9000000200010,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_202620002_2022020010001)),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_9000000200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_9000000200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_9000000200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_9000000200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_9000000208000,
     True.intro⟩

public theorem win_29_20a000 : Winning 30 0x29 0x20a000 :=
  nodePacked 12 1 false
    [(0xffffffffffdf4c06, .force 4 8 (.fork 6 7 9))]
    [4, 6, 7, 8, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_208082,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_208280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20a080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_208084,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_2080c0,
     True.intro⟩

public theorem win_29_20c000 : Winning 30 0x29 0x20c000 :=
  nodePacked 12 1 false
    [(0xffffffffffdf2c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_208a00,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_208840,
     True.intro⟩

public theorem win_29_210002 : Winning 30 0x29 0x210002 :=
  nodePacked 12 2 false
    [(0xdffffdff7bdeec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 9 6 (.force 10 15 (.fork 8 4 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 26, 31, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_210012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_210042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4210002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80210002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000210010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000000210010,
     True.intro⟩

public theorem win_29_210004 : Winning 30 0x29 0x210004 :=
  nodePacked 12 1 false
    [(0xffffffff7bdeec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 26, 31] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_802000004442)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4210004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80210004,
     True.intro⟩

public theorem win_29_210010 : Winning 30 0x29 0x210010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fffbf7bdecd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [1, 9, 26, 31, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_210012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_210042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4210002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80210002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000210010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80000000210010,
     True.intro⟩

public theorem win_29_210200 : Winning 30 0x29 0x210200 :=
  nodePacked 51 1 false
    [(0x2007020722060006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xdff0fdf059d0fdd0, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))))]
    [26, 31] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_4200200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_80000200200010,
     True.intro⟩

public theorem win_29_210400 : Winning 30 0x29 0x210400 :=
  nodePacked 12 1 false
    [(0x8cef8cef08cee006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_210440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_210440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4210400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80210400,
     True.intro⟩

public theorem win_29_218000 : Winning 30 0x29 0x218000 :=
  nodePacked 12 1 false
    [(0x8cef8cef08ce2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_218040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_218040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4218000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80218000,
     True.intro⟩

public theorem win_29_220400 : Winning 30 0x29 0x220400 :=
  nodePacked 12 1 false
    [(0xffffffffdddde006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9, 25, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_220440,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_300442),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_700400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_b00400,
     True.intro⟩

public theorem win_29_228000 : Winning 30 0x29 0x228000 :=
  nodePacked 25 1 false
    [(0xedb7cdb7ad950d90, .force 1 2 (.force 9 13 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x1048300850480000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 57 (.force 42 59 (.force 40 43 (.force 56 24 (.fork 11 10 26))))))))),
    (0x200000000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 10 11 (.force 42 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28)))))))))))))]
    [1, 2, 6, 9, 12, 13, 14, 38, 41] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208048_c01080,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208048_c01800,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208048_c01400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208048_c01020,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2080d8_c01821)),
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208048_c01010,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208048_c01100,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208048_40000c01000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2080c8_2000c01800),
     True.intro⟩

public theorem win_29_240010 : Winning 30 0x29 0x240010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fffbfffdbcd80, .force 9 6 (.fork 1 2 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [1, 9, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_240012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_240210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000240010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80000000240010,
     True.intro⟩

public theorem win_29_240400 : Winning 30 0x29 0x240400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xffffffffffdb8990, .force 9 6 (.fork 1 2 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_240440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_240600,
     True.intro⟩

public theorem win_29_248000 : Winning 30 0x29 0x248000 :=
  nodePacked 12 1 false
    [(0xffffffffffdb6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.fork 1 2 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_248040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_248200,
     True.intro⟩

public theorem win_29_280002 : Winning 30 0x29 0x280002 :=
  nodePacked 12 2 false
    [(0xdffffdffffd7ec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 9 6 (.force 10 15 (.fork 8 4 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 41, 61] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9029_280412),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_280042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4010200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000010200010,
     True.intro⟩

public theorem win_29_280004 : Winning 30 0x29 0x280004 :=
  nodePacked 12 1 false
    [(0xffffffffffd7ec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_280044,
     True.intro⟩

public theorem win_29_280010 : Winning 30 0x29 0x280010 :=
  nodePacked 48 1 false
    [(0xe000d00030006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xff70ffb0ffd0ffc0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4210080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_80210080,
     True.intro⟩

public theorem win_29_280200 : Winning 30 0x29 0x280200 :=
  nodePacked 48 1 false
    [(0xe000d00030006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xfff0fff0ffd0fdd0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x200040000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_281000 : Winning 30 0x29 0x281000 :=
  nodePacked 48 1 false
    [(0xe004d02030006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0xfff0ffb0fdd0efd0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_288000 : Winning 30 0x29 0x288000 :=
  nodePacked 12 1 false
    [(0xffffffffffd76c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_288040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_288200,
     True.intro⟩

public theorem win_29_300002 : Winning 30 0x29 0x300002 :=
  nodePacked 41 2 false
    [(0xeefefdddbb8b7354, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x101002244040000, .force 22 60 (.force 15 10 (.force 7 11 (.force 6 4 (.force 38 54 (.force 35 44 (.force 51 19 (.fork 12 9 25)))))))),
    (0x1000000000000000, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 33 18 (.force 32 16 (.force 35 34 (.force 38 44 (.force 50 14 (.fork 51 19 49))))))))))]
    [7, 10, 11, 15, 22] (by decide +kernel)
    ⟨moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004008048_1000000444080),
     moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004008048_1000000440280),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_a0000000012,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_a0000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_e0000000002,
     True.intro⟩

public theorem win_29_300004 : Winning 30 0x29 0x300004 :=
  nodePacked 12 1 false
    [(0xffffffffff0fec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 22, 23] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_a000004442)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_700004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_b00004,
     True.intro⟩

public theorem win_29_300010 : Winning 30 0x29 0x300010 :=
  nodePacked 22 1 false
    [(0xee6efd8dbb8b7346, .force 15 10 (.force 11 7 (.force 41 60 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x101002244048c80, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.force 7 11 (.force 52 37 (.force 54 38 (.force 55 53 (.force 39 23 (.force 51 27 (.force 17 34 (.force 60 57 (.force 45 30 (.force 49 33 (.fork 48 50 56))))))))))))))),
    (0x1000000000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.force 38 54 (.force 42 62 (.force 51 25 (.fork 34 17 46))))))))]
    [36, 38, 52, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_8000c00080,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_2000c00080,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_80000000c00080,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_10000000c00080,
     True.intro⟩

public theorem win_29_300040 : Winning 30 0x29 0x300040 :=
  nodePacked 51 1 false
    [(0x3000715070002, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))),
    (0xfff4fff06a00ff90, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x80080000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 25 37 (.force 12 38 (.fork 15 10 14))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))))))]
    [22, 23] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_740000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_b40000,
     True.intro⟩

public theorem win_29_300200 : Winning 30 0x29 0x300200 :=
  nodePacked 48 1 false
    [(0xe000d00030006, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33)))))),
    (0xfff0fff0ff08fdd0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x40000, .force 2 1 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 42 62 (.force 43 40 (.force 27 59 (.force 51 39 (.force 19 35 (.fork 23 31 63))))))))))))),
    (0x200000000, .force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 18 30 (.force 17 19 (.force 34 51 (.fork 2 1 50))))))))))]
    [22, 23] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_200700000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_200b00000,
     True.intro⟩

public theorem win_29_300400 : Winning 30 0x29 0x300400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xffffffffff0f8990, .force 1 2 (.fork 9 6 13))]
    [6, 9, 22, 23] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_300442),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_220440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_700400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_b00400,
     True.intro⟩

public theorem win_29_308000 : Winning 30 0x29 0x308000 :=
  nodePacked 51 1 false
    [(0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))))))),
    (0xfff0fff1ff007fd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x7000600070000, .force 1 2 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35))))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 9 13 (.force 12 6 (.force 4 8 (.force 25 38 (.force 57 41 (.force 53 61 (.force 54 60 (.force 55 52 (.force 63 59 (.fork 48 50 58))))))))))))),
    (0x800000000, .force 17 34 (.force 1 2 (.force 33 49 (.force 18 48 (.force 9 13 (.force 12 6 (.force 4 8 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 16 28)))))))))))]
    [1, 22, 23] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000000300002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000000700000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000000b00000,
     True.intro⟩

public theorem win_29_600002 : Winning 30 0x29 0x600002 :=
  nodePacked 12 2 false
    [(0xdffffdffff0fec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 10 15 (.fork 9 6 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 20, 23, 41, 61] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9029_600412),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_600042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_700002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e00002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4002200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000002200010,
     True.intro⟩

public theorem win_29_600004 : Winning 30 0x29 0x600004 :=
  nodePacked 12 1 false
    [(0xbffffbffff0fec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 20, 23, 42, 62] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_6000004442)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_700004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e00004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40000600004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800000002200100,
     True.intro⟩

end TicTacToe.Qubic
