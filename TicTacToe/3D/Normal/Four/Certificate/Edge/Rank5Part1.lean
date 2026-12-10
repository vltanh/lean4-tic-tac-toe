module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1489_44400000a00 : Winning 28 0x1489 0x44400000a00 :=
  nodePacked 46 1 false
    [(0xffffbbbbffff6006, .force 5 15 (.fork 4 6 8)),
    (0x150, .force 15 5 (.force 13 14 (.force 29 63 (.force 45 61 (.force 44 47 (.fork 60 28 30)))))),
    (0x8000, .force 4 8 (.force 6 5 (.fork 2 1 14)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_29281_22200c40,
     True.intro⟩

public theorem win_1489_444000000a00 : Winning 28 0x1489 0x444000000a00 :=
  nodePacked 34 1 false
    [(0xffffbbbbffff6006, .force 5 15 (.fork 4 6 8)),
    (0x8170, .force 1 2 (.force 17 51 (.force 33 49 (.force 32 35 (.fork 48 16 18)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3089_400400812 : Winning 28 0x3089 0x400400812 :=
  nodePacked 63 2 false
    [(0x7f77777365370764, .force 15 14 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))),
    (0x4000, .force 46 29 (.force 42 21 (.force 9 6 (.force 23 43 (.force 55 39 (.force 59 51 (.force 25 8 (.force 37 49 (.force 47 32 (.force 45 44 (.fork 41 33 57))))))))))),
    (0x8000, .force 23 43 (.force 39 55 (.force 29 46 (.force 61 45 (.force 60 62 (.force 44 28 (.force 40 20 (.force 36 32 (.force 38 37 (.force 25 51 (.fork 21 17 42))))))))))),
    (0x8808880a880000, .force 29 46 (.force 45 61 (.force 15 14 (.force 30 60 (.fork 31 28 47))))),
    (0x800090000000, .force 43 23 (.force 15 14 (.force 5 10 (.force 21 42 (.force 37 53 (.force 25 49 (.fork 29 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3809_2002002008200 : Winning 28 0x3809 0x2002002008200 :=
  nodePacked 41 1 false
    [(0xe020e00060200026, .force 4 8 (.force 60 22 (.force 20 40 (.force 52 36 (.fork 56 26 48))))),
    (0xfdc0ddf999f45d0, .force 1 2 (.force 61 21 (.force 29 45 (.force 63 46 (.fork 60 22 62))))),
    (0x1000000400000, .force 26 56 (.force 1 2 (.force 4 8 (.force 21 61 (.force 42 63 (.force 38 55 (.force 35 44 (.force 34 46 (.fork 51 17 19))))))))),
    (0x1000100000000000, .force 1 2 (.force 4 8 (.force 21 61 (.force 55 38 (.force 63 42 (.force 59 51 (.fork 43 23 27)))))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_209083_10022000400028,
     True.intro⟩

public theorem win_3809_2002002400080 : Winning 28 0x3809 0x2002002400080 :=
  nodePacked 52 1 false
    [(0xffedffdfedb7c006, .force 8 4 (.fork 9 6 10)),
    (0x510, .force 1 2 (.fork 9 5 6)),
    (0x260, .force 4 8 (.force 20 36 (.force 15 14 (.force 60 40 (.force 56 48 (.force 45 30 (.force 29 61 (.force 46 63 (.fork 44 28 47)))))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_243600000_1001000041048,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_243600000_1001000041208,
     True.intro⟩

public theorem win_3809_2002002480000 : Winning 28 0x3809 0x2002002480000 :=
  nodePacked 28 1 false
    [(0xffedffdfedb70776, .fork 15 7 14),
    (0xc000, .force 8 4 (.fork 9 6 10)),
    (0x10000000000000, .force 7 15 (.force 8 4 (.fork 9 6 10)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_19083_2000020084200800,
     True.intro⟩

public theorem win_3809_2002006008000 : Winning 28 0x3809 0x2002006008000 :=
  nodePacked 48 1 false
    [(0x8000266, .force 24 36 (.force 16 32 (.force 8 4 (.force 40 56 (.fork 20 28 60))))),
    (0xfffcffdff0ff4590, .force 1 2 (.fork 9 5 6))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_200a640000_1000204008088,
     True.intro⟩

public theorem win_3809_2002012400000 : Winning 28 0x3809 0x2002012400000 :=
  nodePacked 19 1 false
    [(0xffedffdfedb70776, .fork 15 7 14),
    (0xc000, .force 8 4 (.fork 9 6 10)),
    (0x10000000000000, .force 7 15 (.force 8 4 (.fork 9 6 10)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_19805_100020084200002,
     True.intro⟩

public theorem win_3809_3002002008000 : Winning 28 0x3809 0x3002002008000 :=
  nodePacked 26 1 false
    [(0xfff0ffdff9ff40a6, .force 9 6 (.fork 8 4 10)),
    (0x750, .force 41 56 (.force 60 22 (.force 40 20 (.force 42 43 (.force 1 2 (.fork 21 61 63))))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20901c_e000040000400001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20901c_d000040000400001,
     True.intro⟩

public theorem win_900b_302804 : Winning 28 0x900b 0x302804 :=
  nodePacked 22 4 false
    [(0xedb7edb7fd8740b0, .force 6 9 (.force 38 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x740, .force 60 41 (.force 30 45 (.force 26 18 (.force 28 44 (.force 25 19 (.force 27 24 (.fork 51 38 39))))))),
    (0x248104802080000, .force 5 10 (.force 60 41 (.force 30 45 (.force 26 18 (.force 37 48 (.force 7 52 (.fork 6 4 9))))))),
    (0x20000000000, .force 6 9 (.force 10 5 (.force 8 4 (.force 38 54 (.force 25 51 (.force 42 59 (.force 26 58 (.force 18 30 (.fork 48 33 37))))))))),
    (0x1000000000000000, .force 6 9 (.force 38 54 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_900b_2402104 : Winning 28 0x900b 0x2402104 :=
  nodePacked 42 4 false
    [(0x7bdc7bde69974ad0, .force 10 5 (.force 26 58 (.force 37 48 (.force 47 32 (.fork 63 21 31))))),
    (0x420800000000420, .force 11 7 (.force 21 63 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x200000, .force 10 5 (.force 11 7 (.force 26 58 (.force 41 56 (.force 40 43 (.force 37 48 (.force 45 33 (.fork 60 20 30)))))))),
    (0x1000104000000, .force 10 5 (.force 7 11 (.force 63 21 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x80000000, .force 10 5 (.force 11 7 (.force 26 58 (.force 41 56 (.fork 21 61 63))))),
    (0x8000000000000000, .force 10 5 (.force 11 7 (.force 26 58 (.force 41 56 (.force 21 61 (.force 16 31 (.fork 48 32 37)))))))]
    [19, 28, 37, 49] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20900d_24800004012,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20900d_124000004012,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20900d_24004004012,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20900d_4024000004012,
     True.intro⟩

public theorem win_900b_800200124 : Winning 28 0x900b 0x800200124 :=
  nodePacked 37 4 false
    [(0xeeeeddd5fb9b6050, .force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.fork 48 18 26))))),
    (0x1110220200400e80, .force 14 13 (.force 26 48 (.force 38 50 (.force 39 36 (.fork 51 25 27))))),
    (0x1000004040000, .force 7 11 (.force 13 14 (.force 25 49 (.force 22 52 (.force 28 19 (.fork 60 41 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_900b_800202104 : Winning 28 0x900b 0x800202104 :=
  nodePacked 60 4 false
    [(0xedb7edb7ed9740b0, .force 28 44 (.force 6 9 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x248104012080640, .force 11 7 (.force 41 22 (.force 26 56 (.force 45 30 (.fork 37 33 48))))),
    (0x20000000800, .force 45 30 (.force 40 20 (.force 44 28 (.force 32 36 (.force 47 46 (.force 37 42 (.fork 48 16 26))))))),
    (0x400000, .force 28 44 (.force 20 40 (.force 24 16 (.force 5 10 (.force 36 48 (.force 4 52 (.fork 7 6 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_9029_1000000402480 : Winning 28 0x9029 0x1000000402480 :=
  nodePacked 25 1 false
    [(0x7760bb9bdd9f4a46, .force 8 4 (.force 42 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x8800000000000110, .force 1 2 (.force 51 38 (.force 17 34 (.force 21 29 (.force 61 41 (.force 49 33 (.fork 53 37 57))))))),
    (0x200000, .force 51 38 (.force 27 39 (.force 19 35 (.force 23 31 (.force 43 63 (.force 59 11 (.fork 8 4 42))))))),
    (0x8e400420000000, .force 8 4 (.force 9 6 (.force 41 57 (.force 42 59 (.force 43 40 (.fork 63 21 23)))))),
    (0x4000000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 29 17 (.force 41 61 (.fork 9 6 57))))))),
    (0x40000000000, .force 4 8 (.force 9 6 (.force 41 57 (.force 38 51 (.force 21 55 (.fork 1 2 61))))))]
    [37, 52] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_209049_8004004004210,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_209049_c000004004210,
     True.intro⟩

public theorem win_9029_8001000000000640 : Winning 28 0x9029 0x8001000000000640 :=
  nodePacked 21 1 false
    [(0x2000000800480006, .force 14 13 (.force 4 8 (.force 11 7 (.force 38 55 (.force 51 25 (.force 39 27 (.fork 37 36 53))))))),
    (0x80100012000110, .force 11 7 (.force 1 2 (.force 14 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53))))))),
    (0xa0e88a78c870080, .force 1 2 (.force 14 13 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 4 8 55))))))),
    (0x5150611061102000, .force 4 8 (.force 11 7 (.force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 1 2 61))))))),
    (0x800, .force 8 4 (.force 1 2 (.force 14 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53))))))),
    (0x4000, .force 2 1 (.force 4 8 (.force 11 7 (.force 38 55 (.force 51 25 (.force 39 27 (.fork 37 36 53))))))),
    (0x4000000000, .force 1 2 (.force 14 13 (.force 8 4 (.force 11 7 (.force 41 61 (.force 56 26 (.force 40 24 (.fork 60 20 22)))))))),
    (0x20000000000, .force 4 8 (.force 11 7 (.force 2 1 (.force 14 13 (.force 38 55 (.force 50 26 (.force 34 18 (.fork 51 17 25)))))))),
    (0x400040000000000, .force 53 37 (.force 1 2 (.force 14 13 (.force 4 8 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 38 50 55))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209029_8021000000000640,
     True.intro⟩

public theorem win_1002b_20000100200014 : Winning 28 0x1002b 0x20000100200014 :=
  nodePacked 22 6 false
    [(0x4440, .force 41 60 (.force 9 13 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 17 18 34)))))),
    (0xef5feca6ee8e8980, .force 9 13 (.force 12 6 (.force 60 41 (.force 28 44 (.fork 20 24 40))))),
    (0x111811103200, .force 15 10 (.force 60 41 (.force 30 45 (.force 18 26 (.force 17 19 (.fork 33 48 49)))))),
    (0x20000000000, .force 15 10 (.force 7 11 (.force 37 52 (.force 26 48 (.force 18 30 (.force 19 17 (.force 25 28 (.fork 13 9 49)))))))),
    (0x1000000000000000, .force 15 10 (.force 7 11 (.force 37 52 (.force 48 26 (.force 33 18 (.force 49 17 (.fork 13 9 25)))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_24008d_42480802,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_24008d_50480802,
     True.intro⟩

public theorem win_1002b_20000100200044 : Winning 28 0x1002b 0x20000100200044 :=
  nodePacked 51 4 false
    [(0xffd7fff0ffd0bb90, .force 19 35 (.fork 17 18 34)),
    (0x800004000, .force 10 15 (.force 17 34 (.force 33 49 (.fork 18 19 48)))),
    (0x600060000, .force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35))))))))]
    [10, 19] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2801b_420240104,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2801b_20240184,
     True.intro⟩

public theorem win_1002b_20000100200204 : Winning 28 0x1002b 0x20000100200204 :=
  nodePacked 51 4 false
    [(0xffd7fff0ffd0fdd0, .force 19 35 (.fork 17 18 34)),
    (0x600060000, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))),
    (0x800000000, .force 17 34 (.force 33 49 (.fork 18 19 48)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2801b_220200184,
     True.intro⟩

public theorem win_1002b_20000100200404 : Winning 28 0x1002b 0x20000100200404 :=
  nodePacked 51 4 false
    [(0xddd0fff8ffd0bb90, .force 17 34 (.force 33 49 (.fork 18 19 48))),
    (0x2207000600060000, .force 35 19 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 39 27 (.force 43 47 (.fork 23 55 63))))))))]
    [6, 14, 19] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2801b_420240104,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2801b_4000420200104,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2801b_420200184,
     True.intro⟩

public theorem win_1002b_20000100200804 : Winning 28 0x1002b 0x20000100200804 :=
  nodePacked 12 4 false
    [(0xffdffffeffdec590, .fork 9 6 13),
    (0x40, .force 13 9 (.fork 15 10 14)),
    (0x2000, .force 4 8 (.fork 6 7 9))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1102b_20000100200a04,
     True.intro⟩

public theorem win_1002b_20000100201004 : Winning 28 0x1002b 0x20000100201004 :=
  nodePacked 17 4 false
    [(0xffdcfffcffd0efd0, .force 18 19 (.fork 33 48 49)),
    (0xc0000, .force 13 9 (.force 15 10 (.force 49 33 (.force 37 25 (.force 48 26 (.fork 51 34 50)))))),
    (0x3000200000000, .force 19 18 (.fork 51 34 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002b_20000100202004 : Winning 28 0x1002b 0x20000100202004 :=
  nodePacked 60 4 false
    [(0x180115011101310, .force 22 41 (.force 15 10 (.force 30 45 (.force 26 18 (.force 37 48 (.fork 7 11 52)))))),
    (0xccc0, .force 20 40 (.force 28 24 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))),
    (0xee5feeaeeece0000, .force 20 40 (.force 28 24 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 12 9 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002b_20000100208004 : Winning 28 0x1002b 0x20000100208004 :=
  nodePacked 60 4 false
    [(0xefdfeeeeeece0990, .force 9 13 (.force 20 40 (.force 12 6 (.fork 28 24 44)))),
    (0x7440, .force 20 40 (.force 28 24 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))),
    (0x100000, .force 9 13 (.force 12 6 (.force 28 44 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35))))))),
    (0x111001000000, .force 9 13 (.force 41 22 (.force 57 25 (.force 51 54 (.force 17 34 (.fork 19 18 35)))))),
    (0x10000000, .force 9 13 (.force 41 22 (.force 25 57 (.force 12 6 (.force 8 4 (.force 42 59 (.fork 40 20 43)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004220030_20004020000181,
     True.intro⟩

public theorem win_100a9_100000084200800 : Winning 28 0x100a9 0x100000084200800 :=
  nodePacked 41 1 false
    [(0x3256, .force 22 60 (.force 37 52 (.force 48 32 (.fork 33 18 45)))),
    (0xfefffdff7bdec500, .force 1 2 (.force 9 13 (.fork 6 4 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1100b_100202204 : Winning 28 0x1100b 0x100202204 :=
  nodePacked 51 4 false
    [(0xfff7fff0ffd0cdf0, .force 19 35 (.fork 17 18 34)),
    (0x60000, .force 19 35 (.force 25 38 (.force 28 22 (.force 20 24 (.fork 60 40 44))))),
    (0x600000000, .force 4 8 (.force 38 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 5 (.force 37 52 (.force 36 39 (.force 48 24 (.fork 15 11 26))))))))))),
    (0x800000000, .force 17 34 (.force 33 49 (.fork 18 19 48)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004720000_10001020840001,
     True.intro⟩

public theorem win_1100b_80100200024 : Winning 28 0x1100b 0x80100200024 :=
  nodePacked 22 4 false
    [(0xefdfe086ee8eefd0, .force 60 41 (.force 28 44 (.fork 20 24 40))),
    (0x1000151011100000, .force 6 9 (.force 38 54 (.force 51 25 (.force 17 34 (.fork 19 18 35))))),
    (0x800000000, .force 6 9 (.force 4 8 (.force 38 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 41))))))),
    (0x4000000000, .force 4 8 (.force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.force 17 18 (.fork 51 34 35))))))),
    (0x20000000000, .force 6 9 (.force 4 8 (.force 38 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 44)))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28800d_14800400042,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28800d_40010800400042,
     True.intro⟩

public theorem win_1100b_1000000202204 : Winning 28 0x1100b 0x1000000202204 :=
  nodePacked 51 4 false
    [(0xfff6fff3ffd0cdf0, .force 19 35 (.fork 17 18 34)),
    (0x400060000, .force 19 35 (.force 25 38 (.force 28 22 (.force 20 24 (.fork 60 40 44)))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004720000_10001002840001,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004720000_10001042800001,
     True.intro⟩

public theorem win_1100b_1000020208004 : Winning 28 0x1100b 0x1000020208004 :=
  nodePacked 37 4 false
    [(0x80, .force 9 6 (.force 4 8 (.force 13 5 (.force 49 25 (.force 17 33 (.force 19 18 (.fork 51 34 35))))))),
    (0xfff0ffd1ddd00900, .force 9 6 (.force 13 5 (.force 49 25 (.force 17 33 (.force 19 18 (.fork 51 34 35)))))),
    (0xe000e000c6000, .force 6 9 (.force 4 8 (.force 7 5 (.force 52 22 (.force 20 36 (.force 28 24 (.fork 60 40 44)))))))]
    [4, 5, 6, 9, 10, 17, 25] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10400100d_1440000008102,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10400100d_1440000008402,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10400100d_1440000008202,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10400100d_1440000008042,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10400100d_1440000008022,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10400100d_1440400008002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10400100d_1444000008002,
     True.intro⟩

public theorem win_1100b_1000200200024 : Winning 28 0x1100b 0x1000200200024 :=
  nodePacked 60 4 false
    [(0xefdeeeddeeceefd0, .force 20 40 (.fork 28 24 44)),
    (0x10001100000, .force 22 41 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x100010000000, .force 8 4 (.force 40 20 (.force 24 56 (.force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.force 26 27 (.force 42 59 (.force 46 34 (.force 63 29 (.force 62 61 (.fork 30 14 18)))))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004620020_20000002003011,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004620020_20000002002111,
     True.intro⟩

public theorem win_1100d_1001000000400012 : Winning 28 0x1100d 0x1001000000400012 :=
  nodePacked 21 5 false
    [(0x400000084006660, .force 63 42 (.force 29 46 (.force 17 25 (.force 34 51 (.fork 18 19 50))))),
    (0x6aeefbff7b9e8980, .force 6 9 (.force 10 14 (.force 26 31 (.fork 42 58 63)))),
    (0x8000040000000000, .force 6 9 (.force 14 10 (.force 26 31 (.force 38 50 (.force 51 25 (.force 19 35 (.fork 17 18 34)))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21100d_1011000000400012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21100d_1101000000400012,
     True.intro⟩

public theorem win_11029_100600300 : Winning 28 0x11029 0x100600300 :=
  nodePacked 51 1 false
    [(0xfff7fff0ff00e0d6, .force 17 34 (.fork 19 18 35)),
    (0x800, .force 10 15 (.force 17 34 (.fork 19 18 35))),
    (0xe000e0000, .force 25 38 (.force 15 10 (.force 11 7 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 13 14 49)))))))]
    [10, 20, 23] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004620010_b0000020000009,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004620010_3000002000000b,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004620010_3000002000000d,
     True.intro⟩

public theorem win_11029_100700100 : Winning 28 0x11029 0x100700100 :=
  nodePacked 23 1 false
    [(0x40004000002246, .force 15 10 (.force 11 7 (.force 43 63 (.force 27 59 (.force 51 39 (.fork 19 31 35)))))),
    (0xffbfffbeff0ecc90, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_11029_100e00100 : Winning 28 0x11029 0x100e00100 :=
  nodePacked 20 1 false
    [(0xeeffeefeee0eeed6, .force 28 24 (.fork 60 40 44)),
    (0x1100110011000000, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_11049_4100200300 : Winning 28 0x11049 0x4100200300 :=
  nodePacked 10 1 false
    [(0x2, .force 14 2 (.fork 15 5 13)),
    (0xff7fffbeffdea8a0, .fork 2 1 14)]
    [2, 4, 14, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11449_4100200304,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11449_4100200310,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11449_4100204300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11449_80004100200300,
     True.intro⟩

public theorem win_11049_1000000a00210 : Winning 28 0x11049 0x1000000a00210 :=
  nodePacked 38 1 false
    [(0xfdf6fdb3fd00eda6, .force 51 25 (.force 17 34 (.fork 19 18 35))),
    (0xc00060000, .force 22 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 41))))),
    (0x208000002180000, .force 22 54 (.force 2 1 (.force 14 10 (.force 13 15 (.force 42 62 (.force 34 46 (.fork 50 18 26))))))),
    (0x20000000000, .force 22 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 44)))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100401049_1444000000204,
     True.intro⟩

public theorem win_11049_1000800200210 : Winning 28 0x11049 0x1000800200210 :=
  nodePacked 38 1 false
    [(0x2000000000000002, .force 22 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 41))))),
    (0xcdbeecb7ec8eeda4, .force 22 54 (.force 60 41 (.force 28 44 (.fork 20 24 40)))),
    (0x1040110010500000, .force 2 1 (.force 14 10 (.force 50 26 (.force 51 25 (.fork 34 17 18))))),
    (0x200000003000000, .force 2 1 (.force 14 10 (.force 13 15 (.force 22 54 (.force 42 62 (.force 34 46 (.fork 50 18 26))))))),
    (0x20000000000, .force 22 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11089_20084200002 : Winning 28 0x11089 0x20084200002 :=
  nodePacked 61 2 false
    [(0xdc7ffdbf79de6104, .force 6 9 (.force 5 4 (.fork 15 10 11))),
    (0x10, .force 11 15 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.force 9 6 (.fork 8 10 56))))))),
    (0x280004002008660, .force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x100000000000000, .force 11 15 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.force 9 6 (.fork 8 4 10)))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20c600040_1000001041208,
     True.intro⟩

public theorem win_11089_20084200800 : Winning 28 0x11089 0x20084200800 :=
  nodePacked 56 1 false
    [(0x774, .force 48 32 (.force 24 36 (.force 20 28 (.fork 60 40 52)))),
    (0xfefffdff7bdee000, .force 1 2 (.force 4 8 (.fork 6 5 9)))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_246200200_1000001041048,
     True.intro⟩

public theorem win_11089_800084208000 : Winning 28 0x11089 0x800084208000 :=
  nodePacked 63 1 false
    [(0x7ffe7fdf7bde6c06, .force 6 9 (.fork 4 5 8)),
    (0x370, .force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [37, 48] (by decide +kernel)
    ⟨moveForcesPacked 48 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_24004620040_248000002001208),
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006c00400_20040000208021,
     True.intro⟩

public theorem win_11089_1000084208000 : Winning 28 0x11089 0x1000084208000 :=
  nodePacked 37 1 false
    [(0x7ffe7fdf7bde6c06, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 22 52 (.force 60 41 (.force 20 40 (.fork 28 24 44))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104001809_1842080008000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104001809_8001842000008000,
     True.intro⟩

public theorem win_11089_10002000480040 : Winning 28 0x11089 0x10002000480040 :=
  nodePacked 38 1 false
    [(0x7707bb9fdd94ee26, .force 25 51 (.force 4 8 (.force 21 55 (.force 29 17 (.fork 63 42 46))))),
    (0x88e8440020220110, .force 2 1 (.force 15 11 (.force 14 13 (.force 50 26 (.force 18 34 (.fork 48 32 33))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100405009_4124004000040,
     True.intro⟩

public theorem win_11089_10002002402000 : Winning 28 0x11089 0x10002002402000 :=
  nodePacked 49 1 false
    [(0xffedffdfedb64006, .force 15 11 (.force 5 10 (.fork 4 6 8))),
    (0x8f70, .force 1 2 (.force 48 32 (.fork 33 17 18)))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_203600020_1001000041208,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_203600020_1001000041048,
     True.intro⟩

public theorem win_11089_10002002480000 : Winning 28 0x11089 0x10002002480000 :=
  nodePacked 28 1 false
    [(0xefedeedfeca6cf76, .force 60 44 (.fork 20 24 40)),
    (0x1000110001100000, .force 4 8 (.fork 6 5 9))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_93009_2002012400080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_93009_12002012400000,
     True.intro⟩

public theorem win_11089_10002004440000 : Winning 28 0x11089 0x10002004440000 :=
  nodePacked 30 1 false
    [(0xffeeffdfbbba6c06, .force 4 8 (.fork 6 5 9)),
    (0x1000000000370, .force 15 11 (.force 60 45 (.force 28 44 (.fork 20 24 40)))),
    (0x8000, .force 48 32 (.force 4 8 (.fork 6 5 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_11089_10002010480000 : Winning 28 0x11089 0x10002010480000 :=
  nodePacked 25 1 false
    [(0xffefffdfedb6ec06, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 1 2 (.force 48 32 (.force 33 18 (.force 17 49 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11089_10002012400000 : Winning 28 0x11089 0x10002012400000 :=
  nodePacked 19 1 false
    [(0xffe5ffd3edb0cf76, .force 51 35 (.fork 17 18 34)),
    (0x8000c00060000, .force 4 8 (.fork 6 5 9))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91089_10002012402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91089_12002012400000,
     True.intro⟩

public theorem win_11089_10002040440000 : Winning 28 0x11089 0x10002040440000 :=
  nodePacked 26 1 false
    [(0xffefffdfbbbaec06, .force 6 9 (.fork 4 5 8)),
    (0x370, .force 1 2 (.force 21 31 (.force 41 61 (.fork 11 15 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11089_10022200400000 : Winning 28 0x11089 0x10022200400000 :=
  nodePacked 45 1 false
    [(0xffefddddffbeec06, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 15 11 (.force 60 30 (.force 20 40 (.fork 28 24 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11089_10202200400000 : Winning 28 0x11089 0x10202200400000 :=
  nodePacked 41 1 false
    [(0xffefddddffbeec06, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 1 2 (.force 21 61 (.force 26 31 (.fork 11 15 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11089_12002002400000 : Winning 28 0x11089 0x12002002400000 :=
  nodePacked 13 1 false
    [(0x8ced8ccf8ca60466, .fork 15 11 14),
    (0x7300731061100310, .fork 15 14 11),
    (0x8800, .force 6 9 (.fork 4 5 8)),
    (0x4000, .force 9 6 (.fork 1 5 2))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_13089_12002002480000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_13089_12002002480000,
     True.intro⟩

public theorem win_11089_2000000084200002 : Winning 28 0x11089 0x2000000084200002 :=
  nodePacked 41 2 false
    [(0xdffffdff7bdeec04, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 60 22 (.force 20 40 (.fork 28 24 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_11089_8000000084208000 : Winning 28 0x11089 0x8000000084208000 :=
  nodePacked 47 1 false
    [(0x7ffe7fdf7bde6c06, .force 4 8 (.fork 6 5 9)),
    (0x2000000370, .force 48 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180001809_8001842000008000,
     True.intro⟩

public theorem win_1800b_1000002200204 : Winning 28 0x1800b 0x1000002200204 :=
  nodePacked 60 4 false
    [(0x8100c2000c80cf0, .force 20 40 (.force 28 24 (.force 30 45 (.force 29 31 (.force 12 44 (.force 46 63 (.fork 14 13 62))))))),
    (0x20cef0dfc9047100, .force 11 7 (.force 10 5 (.force 41 22 (.force 26 56 (.force 42 58 (.fork 40 20 43)))))),
    (0x10000000000, .force 11 7 (.force 10 5 (.force 41 22 (.force 26 56 (.force 45 30 (.force 37 33 (.force 42 58 (.force 47 32 (.force 63 31 (.force 23 43 (.force 61 62 (.force 29 13 (.fork 46 12 44))))))))))))),
    (0x620000000000000, .force 41 22 (.force 20 40 (.force 28 24 (.force 30 45 (.force 29 31 (.force 12 44 (.force 14 13 (.fork 46 62 63)))))))),
    (0x8000000000000000, .force 41 22 (.force 45 30 (.force 33 37 (.force 20 40 (.force 28 24 (.force 12 44 (.force 17 49 (.force 13 14 (.force 29 61 (.force 51 34 (.fork 19 18 35)))))))))))]
    [17, 20, 26, 28, 29, 41, 56, 62] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006440040_404001000d,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006440040_4040010089,
     moveForcesPacked 30 45 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2007440280_10020048011009)),
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006440040_4040010029,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006440040_404001000b,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006440040_1004040010009,
     moveForcesPacked 30 45 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006442040_2005040010009),
     moveForcesPacked 22 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006448040_1204040010009),
     True.intro⟩

public theorem win_1800b_1020000200014 : Winning 28 0x1800b 0x1020000200014 :=
  nodePacked 51 5 false
    [(0xff76edb3ffd07fe0, .force 19 35 (.fork 17 18 34)),
    (0x100400060000, .force 7 11 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63))))),
    (0x800000000, .force 17 34 (.force 27 39 (.force 5 10 (.force 11 7 (.force 43 59 (.force 23 63 (.fork 19 18 31)))))))]
    [19, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004000140028,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8001004000140008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004200140008,
     True.intro⟩

public theorem win_1800b_1020000200024 : Winning 28 0x1800b 0x1020000200024 :=
  nodePacked 51 4 false
    [(0xffd2fdd3ffd07fd0, .force 17 34 (.fork 19 18 35)),
    (0x4000400060000, .force 7 11 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63))))),
    (0x800000000, .force 17 34 (.force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.fork 19 18 31))))))]
    [19, 37, 53] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004000180028,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8008004000180008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004800180008,
     True.intro⟩

public theorem win_1800b_1020000200044 : Winning 28 0x1800b 0x1020000200044 :=
  nodePacked 51 4 false
    [(0xfff2fdf3ffd03bb0, .force 17 34 (.fork 19 18 35)),
    (0x4000, .force 10 5 (.force 17 34 (.fork 19 18 35))),
    (0x4000400060000, .force 7 11 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63))))),
    (0x800000000, .force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.force 17 34 (.fork 19 18 31))))))]
    [10, 19] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004010110008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004000110028,
     True.intro⟩

public theorem win_1800b_1020000200084 : Winning 28 0x1800b 0x1020000200084 :=
  nodePacked 60 4 false
    [(0xeefee0ffeece0810, .force 5 10 (.force 20 40 (.force 9 13 (.force 28 24 (.fork 12 6 44))))),
    (0x660, .force 20 40 (.force 28 24 (.force 30 45 (.force 29 31 (.force 12 44 (.force 14 13 (.fork 46 62 63))))))),
    (0x100100001101000, .force 5 10 (.force 13 9 (.force 45 30 (.force 61 29 (.force 63 62 (.force 31 47 (.force 23 43 (.force 19 27 (.force 17 18 (.fork 51 34 35))))))))))]
    [8, 13, 14, 28, 40, 42, 43] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006440040_1004048100008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006440040_1004048020008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006440040_1004068000008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006440040_1004048000028,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006440040_11004048000008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006440040_1001004048000008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006440040_101004048000008,
     True.intro⟩

public theorem win_1800b_1020000200204 : Winning 28 0x1800b 0x1020000200204 :=
  nodePacked 51 4 false
    [(0xfdf2fdf3fdd07df0, .force 17 34 (.fork 19 18 35)),
    (0x4000400060000, .force 27 39 (.force 11 7 (.force 43 59 (.force 19 35 (.fork 23 31 63))))),
    (0x800000000, .force 17 34 (.force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.fork 19 18 31))))))]
    [19, 25, 57] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004080100028,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004080108008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000804080100008,
     True.intro⟩

public theorem win_1800b_1020000200404 : Winning 28 0x1800b 0x1020000200404 :=
  nodePacked 51 4 false
    [(0xfff2fdf3ffd03bb0, .force 17 34 (.fork 19 18 35)),
    (0x4000400060000, .force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.fork 19 31 35))))),
    (0x800000000, .force 17 34 (.force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.fork 19 18 31))))))]
    [6, 14, 19] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004010110008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004011100008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004010100028,
     True.intro⟩

public theorem win_1800b_1020000200804 : Winning 28 0x1800b 0x1020000200804 :=
  nodePacked 51 4 false
    [(0xfef2fdf3fbd077f0, .force 17 34 (.fork 19 18 35)),
    (0x4000400060000, .force 39 27 (.force 5 10 (.force 9 13 (.force 35 19 (.force 43 47 (.force 23 63 (.force 7 55 (.fork 6 4 12))))))))]
    [19, 26, 35, 56] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004020100028,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004020101008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8020004020100008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000404020100008,
     True.intro⟩

public theorem win_1800b_1020000201004 : Winning 28 0x1800b 0x1020000201004 :=
  nodePacked 51 4 false
    [(0xfff2fde3fed06ff0, .force 17 34 (.fork 19 18 35)),
    (0x4000400060000, .force 7 11 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63))))),
    (0x800000000, .force 17 34 (.force 27 39 (.force 5 10 (.force 11 7 (.force 43 59 (.force 23 63 (.fork 19 18 31)))))))]
    [19, 24, 36] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004004100028,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004004104008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8004004004100008,
     True.intro⟩

public theorem win_1800b_1020000202004 : Winning 28 0x1800b 0x1020000202004 :=
  nodePacked 51 4 false
    [(0xfff2fdf3ffd05ff0, .force 17 34 (.fork 19 18 35)),
    (0x4000400060000, .force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.fork 19 31 35))))),
    (0x800000000, .force 17 34 (.force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.fork 19 18 31))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002e00040_8000004008100028,
     True.intro⟩

public theorem win_1800b_8001000080000024 : Winning 28 0x1800b 0x8001000080000024 :=
  nodePacked 60 4 false
    [(0x68d2f0e360a06cd0, .force 20 40 (.force 28 24 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))),
    (0x100011001101100, .force 7 11 (.force 41 22 (.force 45 30 (.force 33 37 (.force 17 49 (.force 51 34 (.fork 19 18 35))))))),
    (0x20c0c0c0e0e0200, .force 20 40 (.force 28 24 (.force 12 44 (.force 13 14 (.force 45 30 (.force 61 29 (.fork 41 21 22))))))),
    (0x400000, .force 20 40 (.force 28 24 (.force 12 44 (.force 13 14 (.force 8 4 (.force 45 30 (.force 61 29 (.force 41 21 (.force 37 33 (.force 25 49 (.fork 9 6 57))))))))))),
    (0x10000000, .force 11 7 (.force 41 22 (.force 56 26 (.force 40 20 (.force 8 24 (.force 9 10 (.fork 12 4 6)))))))]
    [41, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006440040_1024040080200,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006440040_24840080200,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006440040_124040080200,
     True.intro⟩

public theorem win_18019_80044400200000 : Winning 28 0x18019 0x80044400200000 :=
  nodePacked 46 1 false
    [(0xff7fbbbbffde7306, .force 7 11 (.fork 5 6 10)),
    (0xce0, .force 12 8 (.force 2 1 (.force 63 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
