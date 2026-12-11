module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1028_21000000000001 : Winning 30 0x1028 0x21000000000001 :=
  nodePacked 63 1 false
    [(0x7446746674666006, .force 23 43 (.force 6 9 (.force 7 4 (.force 15 11 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))),
    (0xb980b980b980990, .force 29 46 (.force 9 6 (.force 13 1 (.force 15 14 (.force 31 47 (.force 30 28 (.fork 45 60 61))))))),
    (0x80008400, .force 29 46 (.force 9 6 (.force 13 1 (.force 61 45 (.force 60 62 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))))),
    (0x800000000000, .force 23 43 (.force 6 9 (.force 7 4 (.force 39 55 (.force 29 46 (.force 15 11 (.force 13 14 (.force 45 61 (.force 30 60 (.force 31 28 (.fork 27 19 51)))))))))))]
    [6, 9, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_60000002004,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_2002400002_60000002004,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_e0000000004,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_70000000004,
     True.intro⟩

public theorem win_1028_21000000008000 : Winning 30 0x1028 0x21000000008000 :=
  nodePacked 0 1 false
    [(0x8ce8ccf88ef2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 37, 58, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_21000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_21000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_21000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_21002000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_421000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8021000000008000,
     True.intro⟩

public theorem win_1028_41000000000001 : Winning 30 0x1028 0x41000000000001 :=
  nodePacked 60 1 false
    [(0xedb6edb6edb6ed96, .force 44 28 (.force 41 22 (.force 38 35 (.force 9 6 (.fork 25 51 57))))),
    (0x40, .force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 1 (.force 15 14 (.force 45 30 (.fork 37 33 49))))))))),
    (0x208024802480000, .force 6 9 (.force 7 4 (.force 15 11 (.force 45 30 (.force 13 14 (.force 29 61 (.force 44 28 (.fork 46 47 63)))))))),
    (0x100010000000, .force 41 22 (.force 6 9 (.force 7 4 (.force 15 11 (.force 45 30 (.force 37 33 (.force 13 14 (.force 21 53 (.fork 61 1 29)))))))))]
    [9, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_20182000000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_804000400040,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_20102000200,
     True.intro⟩

public theorem win_1028_41000000008000 : Winning 30 0x1028 0x41000000008000 :=
  nodePacked 0 1 false
    [(0xffbeffdffbff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_41000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_41000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_41000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_41002000008000,
     True.intro⟩

public theorem win_1028_81000000000001 : Winning 30 0x1028 0x81000000000001 :=
  nodePacked 51 1 false
    [(0xef36edb6edb6ed96, .force 35 19 (.force 6 9 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x40, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.force 13 1 (.force 15 14 (.force 7 11 (.fork 37 49 52))))))))),
    (0x200, .force 38 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 4 (.force 15 11 (.force 39 27 (.fork 37 36 52))))))))),
    (0x1000100810080000, .force 38 25 (.force 6 9 (.force 22 54 (.force 7 4 (.force 15 11 (.force 39 27 (.fork 37 36 52))))))),
    (0x40024002400000, .force 19 35 (.force 9 6 (.force 13 1 (.force 15 14 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63))))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4200400040,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_28002000200,
     True.intro⟩

public theorem win_1028_81000000008000 : Winning 30 0x1028 0x81000000008000 :=
  nodePacked 0 1 false
    [(0xff7effdffbff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_81000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_81000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_81000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_81002000008000,
     True.intro⟩

public theorem win_1028_401000000000001 : Winning 30 0x1028 0x401000000000001 :=
  nodePacked 63 1 false
    [(0x7066746674666006, .force 23 43 (.force 6 9 (.force 7 4 (.force 15 11 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))),
    (0xb980b980b980990, .force 29 46 (.force 9 6 (.force 13 1 (.force 15 14 (.force 31 47 (.force 30 28 (.fork 45 60 61))))))),
    (0x80008400, .force 29 46 (.force 9 6 (.force 13 1 (.force 61 45 (.force 60 62 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))))),
    (0x800000000000, .force 23 43 (.force 6 9 (.force 7 4 (.force 39 55 (.force 29 46 (.force 15 11 (.force 13 14 (.force 45 61 (.force 30 60 (.force 31 28 (.fork 27 19 51)))))))))))]
    [6, 9, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_4000060000002000,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_2002400002_4000060000002000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_40000e0000000000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_4000070000000000,
     True.intro⟩

public theorem win_1028_401000000008000 : Winning 30 0x1028 0x401000000008000 :=
  nodePacked 0 1 false
    [(0x8ce8ccf88ef2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 37, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_401000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_401000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_401000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_401002000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_421000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8401000000008000,
     True.intro⟩

public theorem win_1028_801000000000001 : Winning 30 0x1028 0x801000000000001 :=
  nodePacked 51 1 false
    [(0xe5f6edb6edb6ed96, .force 19 35 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60))))),
    (0x40, .force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.force 9 57 (.force 13 1 (.force 37 49 (.force 15 14 (.fork 7 11 52))))))))),
    (0x200, .force 35 19 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 4 (.force 15 11 (.force 39 27 (.force 43 47 (.fork 37 36 52)))))))))),
    (0x800080000, .force 38 25 (.force 6 9 (.force 7 4 (.force 15 11 (.force 22 54 (.force 37 52 (.fork 39 27 36))))))),
    (0x1200124012400000, .force 35 19 (.force 6 9 (.force 7 4 (.force 15 11 (.force 39 27 (.force 43 47 (.fork 23 55 63)))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_204000400040,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_21002000200,
     True.intro⟩

public theorem win_1028_801000000008000 : Winning 30 0x1028 0x801000000008000 :=
  nodePacked 0 1 false
    [(0xf7feffdffbff6c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_801000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_801000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_801000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_801002000008000,
     True.intro⟩

public theorem win_1028_8001000000000001 : Winning 30 0x1028 0x8001000000000001 :=
  nodePacked 15 1 false
    [(0x8ce88ee8cce6406, .force 7 11 (.fork 6 4 9)),
    (0x7310731073100990, .force 13 14 (.fork 9 1 6))]
    [6, 9, 16, 21, 32, 42, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1029_8001000000008040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1029_8001000000008040,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1029_8001800000008000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1029_8001002000008000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1029_8001000080008000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1029_8001000004008000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1029_8021000000008000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1029_8401000000008000,
     True.intro⟩

public theorem win_1028_8001000000000040 : Winning 30 0x1028 0x8001000000000040 :=
  nodePacked 0 1 false
    [(0x7bdeffffffff0990, .force 1 2 (.force 13 9 (.fork 15 10 14)))]
    [1, 2, 9, 10, 13, 14, 15, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8001000000000042,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_912d_8001000000000e12))),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9029_8001000000000640),
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_8001000000000442),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8001000000000280,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_912d_8001000000000e12))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8001000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8021000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8401000000000040,
     True.intro⟩

public theorem win_1028_8001000000000400 : Winning 30 0x1028 0x8001000000000400 :=
  nodePacked 0 1 false
    [(0x8ce8cef8cefe006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9, 53, 58] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_8001000000000442),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_8001000000000442),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8021000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8401000000000400,
     True.intro⟩

public theorem win_1028_8021000000000000 : Winning 30 0x1028 0x8021000000000000 :=
  nodePacked 58 0 false
    [(0x4e00008cef0002, .force 6 9 (.force 7 4 (.force 15 11 (.force 14 13 (.fork 10 0 2))))),
    (0x310000073100010, .force 9 6 (.force 13 1 (.force 15 14 (.force 11 7 (.fork 10 0 8))))),
    (0x8800a8e00000080, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.fork 10 15 11))))),
    (0x7000f57100002000, .force 6 9 (.force 4 7 (.force 0 8 (.force 2 1 (.fork 10 15 14))))),
    (0x100, .force 6 9 (.force 7 4 (.force 15 11 (.force 10 0 (.fork 14 2 13))))),
    (0x4, .force 9 6 (.force 13 1 (.force 15 14 (.force 10 0 (.fork 11 8 7))))),
    (0x800, .force 6 9 (.force 4 7 (.force 0 8 (.force 10 15 (.fork 2 14 1))))),
    (0x4000, .force 9 6 (.force 1 13 (.force 0 2 (.force 10 15 (.fork 8 11 4)))))]
    [0, 15, 6, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_842000200000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182400000_842000200000,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182400000_842000080000,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_842000080000,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_842000010000,
     True.intro⟩

public theorem win_1028_8401000000000000 : Winning 30 0x1028 0x8401000000000000 :=
  nodePacked 53 0 false
    [(0x405, .force 9 6 (.force 21 37 (.force 1 13 (.force 41 61 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60)))))))),
    (0xc000, .force 9 6 (.force 37 21 (.force 13 1 (.force 25 49 (.force 41 57 (.force 60 22 (.force 44 28 (.fork 38 35 51)))))))),
    (0x4e00008cef0010, .force 9 6 (.force 13 1 (.force 15 14 (.force 11 7 (.fork 10 0 8))))),
    (0x310000073100002, .force 6 9 (.force 7 4 (.force 15 11 (.force 14 13 (.fork 10 0 2))))),
    (0x7000f57100000080, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.fork 10 15 11))))),
    (0x8800a8e00002000, .force 6 9 (.force 4 7 (.force 0 8 (.force 2 1 (.fork 10 15 14))))),
    (0x100, .force 6 9 (.force 21 37 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.force 28 44 (.fork 25 19 51)))))))),
    (0x800, .force 6 9 (.force 37 21 (.force 7 4 (.force 22 52 (.force 38 54 (.force 51 25 (.force 35 19 (.fork 41 44 60))))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_102410000_842000080000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_102410000_842000080000,
     True.intro⟩

public theorem win_1048_10080200 : Winning 30 0x1048 0x10080200 :=
  nodePacked 0 1 false
    [(0xffffffffedb70800, .force 2 1 (.force 4 8 (.force 10 14 (.fork 5 7 15)))),
    (0x2000, .force 4 8 (.force 2 1 (.force 5 7 (.fork 10 14 15))))]
    [1, 2, 4, 5, 7, 8, 10, 14, 15, 22, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_10080202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_10080204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_10080210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_10080220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_10080280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_10080300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_10080600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_10084200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_10088200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_10480200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_12080200,
     True.intro⟩

public theorem win_1048_810000200 : Winning 30 0x1048 0x810000200 :=
  nodePacked 0 1 false
    [(0x8aef0000efff0800, .force 2 1 (.force 4 8 (.force 10 14 (.fork 5 7 15)))),
    (0x7510fff700002000, .force 4 8 (.force 2 1 (.force 5 7 (.fork 10 14 15))))]
    [1, 8, 2, 4, 5, 10, 7, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_810000202,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1049_810000202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_810000204,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1049_810000204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_810000220,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1049_810000220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_810000280,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1049_810000280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_810008200,
     True.intro⟩

public theorem win_1048_2004000200 : Winning 30 0x1048 0x2004000200 :=
  nodePacked 0 1 false
    [(0x8afa0000fbff0800, .force 2 1 (.force 4 8 (.force 10 14 (.fork 5 7 15)))),
    (0x7504ffdf00002000, .force 4 8 (.force 2 1 (.force 5 7 (.fork 10 14 15))))]
    [1, 8, 2, 4, 5, 10, 7, 14, 15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_2004000202,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1049_2004000202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_2004000204,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1049_2004000204,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104b_2004000224),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_104b_2004000224),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_2004000280,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1049_2004000280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_2004008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_1002004000200,
     True.intro⟩

public theorem win_1048_100000080200 : Winning 30 0x1048 0x100000080200 :=
  nodePacked 0 1 false
    [(0x8aef0000fff70800, .force 2 1 (.force 4 8 (.force 10 14 (.fork 5 7 15)))),
    (0x7510efff00002000, .force 4 8 (.force 2 1 (.force 5 7 (.fork 10 14 15))))]
    [1, 8, 2, 4, 5, 10, 7, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_100000080202,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1049_100000080202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_100000080204,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1049_100000080204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_100000080220,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1049_100000080220,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_104b_100000084204),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104b_100000084204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1049_100000088200,
     True.intro⟩

public theorem win_18001_8000000080000002 : Winning 30 0x18001 0x8000000080000002 :=
  nodePacked 12 2 false
    [(0x6eeefeee6eee6eec, .force 48 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x110, .force 13 14 (.force 48 32 (.force 36 24 (.force 37 26 (.force 38 39 (.fork 25 49 51)))))),
    (0x1111011111100000, .force 8 4 (.force 10 5 (.force 9 11 (.force 14 13 (.fork 6 2 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18001_8000000080000004 : Winning 30 0x18001 0x8000000080000004 :=
  nodePacked 12 1 false
    [(0x6eea, .force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x110, .force 13 14 (.force 48 32 (.force 36 24 (.force 37 26 (.force 25 49 (.fork 38 39 51)))))),
    (0x7fffffff7ffe0000, .force 4 8 (.force 5 10 (.force 13 14 (.force 6 7 (.fork 9 1 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18001_8000000080000008 : Winning 30 0x18001 0x8000000080000008 :=
  nodePacked 25 1 false
    [(0x7ff0f70e787e0ff6, .force 48 32 (.force 37 26 (.force 13 49 (.force 12 14 (.force 36 24 (.fork 38 39 51)))))),
    (0xd001001000, .force 5 10 (.force 48 32 (.force 37 26 (.force 21 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41)))))))),
    (0xe000000006000, .force 48 32 (.force 26 37 (.force 24 27 (.force 12 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))]
    [23, 26, 32, 37, 43, 48] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_281008_1000000050008000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_281008_1000000012008000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_281008_1000000810008000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_281008_1000004010008000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_281008_1000200010008000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_281008_1008000010008000,
     True.intro⟩

public theorem win_18001_8000000080000080 : Winning 30 0x18001 0x8000000080000080 :=
  nodePacked 21 1 false
    [(0x7fdeffde7bde7b5e, .force 5 10 (.force 37 53 (.fork 48 26 32)))]
    [5, 10, 26, 32, 37, 48, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_80000000800000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8000000080000480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8000000084000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8000000180000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8000002080000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8001000080000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8020000080000080,
     True.intro⟩

public theorem win_18001_8000000080000800 : Winning 30 0x18001 0x8000000080000800 :=
  nodePacked 12 1 false
    [(0x66ee, .force 8 4 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0x110, .force 13 14 (.force 48 32 (.force 36 24 (.force 37 26 (.force 38 39 (.fork 25 49 51)))))),
    (0x7fffffff7ffe0000, .force 4 8 (.force 13 14 (.force 5 10 (.force 9 1 (.fork 6 3 7)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18001_8000000080020000 : Winning 30 0x18001 0x8000000080020000 :=
  nodePacked 12 1 false
    [(0x6eeefeee6eec6eee, .force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x110, .force 13 14 (.force 48 32 (.force 36 24 (.force 37 26 (.force 38 39 (.fork 25 49 51)))))),
    (0x1111011111100000, .force 14 13 (.force 8 4 (.force 10 5 (.force 6 2 (.fork 9 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18001_8000000080040000 : Winning 30 0x18001 0x8000000080040000 :=
  nodePacked 12 1 false
    [(0x6eeefeee6eea6eee, .force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x110, .force 13 14 (.force 48 32 (.force 36 24 (.force 37 26 (.force 38 39 (.fork 25 49 51)))))),
    (0x1111011111100000, .force 8 4 (.force 10 5 (.force 9 11 (.force 14 13 (.fork 6 2 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18001_8000000080080000 : Winning 30 0x18001 0x8000000080080000 :=
  nodePacked 3 1 false
    [(0x3776, .force 7 11 (.force 48 32 (.force 33 18 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))),
    (0x880, .force 1 2 (.force 5 10 (.force 48 32 (.force 33 18 (.force 37 26 (.force 49 17 (.fork 13 9 25))))))),
    (0x7fffffff77764000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8000000080880000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8000000088080000,
     True.intro⟩

public theorem win_18001_8000000080200000 : Winning 30 0x18001 0x8000000080200000 :=
  nodePacked 3 1 false
    [(0x6, .force 7 11 (.force 48 32 (.force 33 18 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))),
    (0x7ef0, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x7fffffff7fde0100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18001_8000000080400000 : Winning 30 0x18001 0x8000000080400000 :=
  nodePacked 12 1 false
    [(0x6eeefeee6eae6eee, .force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x110, .force 13 14 (.force 48 32 (.force 36 24 (.force 37 26 (.force 25 49 (.fork 38 39 51)))))),
    (0x1111011111100000, .force 8 4 (.force 10 5 (.force 9 11 (.force 14 13 (.fork 6 2 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18001_8000000080800000 : Winning 30 0x18001 0x8000000080800000 :=
  nodePacked 3 1 false
    [(0x6, .force 7 11 (.force 48 32 (.force 33 18 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))),
    (0x7ff0fff877707ff0, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0xf000700060000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8000000080880000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8000000088800000,
     True.intro⟩

public theorem win_18001_8000000088000000 : Winning 30 0x18001 0x8000000088000000 :=
  nodePacked 3 1 false
    [(0x6, .force 11 7 (.force 48 32 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33)))))),
    (0x7ff0fff877707ff0, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0xf000700060000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [19, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8000000088080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8000000088800000,
     True.intro⟩

public theorem win_18001_8000000180000000 : Winning 30 0x18001 0x8000000180000000 :=
  nodePacked 42 1 false
    []
    [1, 4, 2, 8, 3, 12, 5, 6, 9, 7, 13, 10, 11, 14, 17, 20, 18, 24, 19, 28, 21, 22, 25, 23, 29, 26, 27, 30, 33, 36, 34, 40, 35, 44, 37, 38, 41, 39, 45, 43, 46, 47, 48, 49, 52, 50, 56, 51, 60, 53, 54, 57, 55, 61, 58, 59, 62] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010004,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010004,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010002,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010008,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010008,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010400,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010040,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010040,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010800,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010800,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010080,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010080,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800400010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000800400010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800200010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000800200010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800800010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000800800010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000840000010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000804000010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000804000010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000880000010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000880000010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000802000010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000808000010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000808000010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800000050000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000800000050000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800000030000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000800000030000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800000090000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000800000090000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800004010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000800000410000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800000410000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800008010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000800008010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800000810000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8000800000810000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8000800080010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8001800000010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8004800000010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8004800000010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8002800000010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8002800000010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8008800000010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8008800000010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8400800000010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8040800000010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8040800000010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8800800000010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8800800000010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8020800000010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208001_8080800000010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100208001_8080800000010000,
     True.intro⟩

public theorem win_18001_8000000280000000 : Winning 30 0x18001 0x8000000280000000 :=
  nodePacked 12 1 false
    [(0x7ffffffd7ffe0002, .force 8 4 (.force 10 5 (.force 9 11 (.force 14 13 (.fork 6 2 3))))),
    (0x6eec, .force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x110, .force 13 14 (.force 48 32 (.force 36 24 (.force 37 26 (.force 38 39 (.fork 25 49 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18001_8000000480000000 : Winning 30 0x18001 0x8000000480000000 :=
  nodePacked 12 1 false
    [(0x6eea, .force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x7ffffffb7ffe0004, .force 4 8 (.force 5 10 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0x110, .force 13 14 (.force 48 32 (.force 36 24 (.force 37 26 (.force 38 39 (.fork 25 49 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18001_8000000880000000 : Winning 30 0x18001 0x8000000880000000 :=
  nodePacked 12 1 false
    [(0x6e6e, .force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x110, .force 13 14 (.force 48 32 (.force 36 24 (.force 37 26 (.force 25 49 (.fork 38 39 51)))))),
    (0x7ffffff77ffe0080, .force 14 13 (.force 8 4 (.force 10 5 (.force 6 2 (.fork 9 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18001_8000004080000000 : Winning 30 0x18001 0x8000004080000000 :=
  nodePacked 3 1 false
    [(0x6, .force 7 11 (.force 48 32 (.force 33 18 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))),
    (0x7ef0, .force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x7fffffbf7ffe0100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18001_8000008080000000 : Winning 30 0x18001 0x8000008080000000 :=
  nodePacked 21 1 false
    [(0x7fdeff5e7bde7bde, .force 5 10 (.force 37 53 (.fork 48 26 32)))]
    [5, 10, 26, 32, 37, 48, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8000008080000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8000008080000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8000008084000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8000008180000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_800000a080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8001008080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8020008080000000,
     True.intro⟩

public theorem win_18001_8000080080000000 : Winning 30 0x18001 0x8000080080000000 :=
  nodePacked 3 1 false
    [(0x6, .force 7 11 (.force 48 32 (.force 33 18 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))),
    (0x7ff0f7f87ff07ff0, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0xf0007000e0000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18001_8000800080000000 : Winning 30 0x18001 0x8000800080000000 :=
  nodePacked 21 1 false
    [(0x7fde7fde7bde7bde, .force 5 10 (.force 37 53 (.fork 48 26 32)))]
    [5, 10, 26, 32, 37, 48, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8000800080000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8000800080000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8000800084000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8000800180000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8000802080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8001800080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218001_8020800080000000,
     True.intro⟩

public theorem win_18001_8001000080000000 : Winning 30 0x18001 0x8001000080000000 :=
  nodePacked 3 1 false
    [(0x10, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0x100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x7bdeffff7ffe2000, .force 2 1 (.force 11 7 (.force 10 5 (.force 9 8 (.fork 6 12 14))))),
    (0x4000, .force 1 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [1, 2, 5, 6, 7, 9, 10, 11, 12, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8001000080000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8001000080000004,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1800b_8001000080000024),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8001000080000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8001000080000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8001000080000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8001000080000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8001000080000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8001000080001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8021000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8401000080000000,
     True.intro⟩

public theorem win_18001_8002000080000000 : Winning 30 0x18001 0x8002000080000000 :=
  nodePacked 3 1 false
    [(0x6, .force 7 11 (.force 48 32 (.force 33 18 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))),
    (0x3ff0, .force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x7ffdffff7ffe4000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18001_8004000080000000 : Winning 30 0x18001 0x8004000080000000 :=
  nodePacked 12 1 false
    [(0x6eeafeee6eee6eee, .force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x110, .force 48 32 (.force 36 24 (.force 37 26 (.force 38 39 (.force 13 14 (.fork 25 49 51)))))),
    (0x1111011111100000, .force 8 4 (.force 10 5 (.force 9 11 (.force 14 13 (.fork 6 2 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18001_8008000080000000 : Winning 30 0x18001 0x8008000080000000 :=
  nodePacked 12 1 false
    [(0x6666feee6eee6eee, .force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x110, .force 5 10 (.force 13 14 (.force 9 1 (.force 48 32 (.force 37 26 (.force 25 49 (.force 41 57 (.force 33 45 (.fork 3 6 18))))))))),
    (0x1111011111100000, .force 13 14 (.force 4 8 (.force 5 10 (.force 9 1 (.fork 6 3 7)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_18009_b000000080000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_18009_d000000080000000,
     True.intro⟩

public theorem win_18001_8020000080000000 : Winning 30 0x18001 0x8020000080000000 :=
  nodePacked 3 1 false
    [(0x6, .force 48 32 (.force 7 11 (.force 33 18 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))),
    (0x7fd0fff87ff07ff0, .force 48 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0xe0007000e0000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8021000080000000,
     True.intro⟩

public theorem win_18001_8040000080000000 : Winning 30 0x18001 0x8040000080000000 :=
  nodePacked 3 1 false
    [(0x6, .force 7 11 (.force 48 32 (.force 33 18 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))),
    (0x7ef0, .force 48 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0x7fbfffff7ffe0100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18001_8080000080000000 : Winning 30 0x18001 0x8080000080000000 :=
  nodePacked 51 1 false
    [(0x6000e000e, .force 27 39 (.force 48 32 (.force 26 37 (.force 25 24 (.force 50 49 (.fork 38 12 14)))))),
    (0x7f70fff87ff07ff0, .force 48 32 (.force 49 50 (.force 17 34 (.force 33 1 (.fork 18 3 19))))),
    (0x3000000000000, .force 10 5 (.force 17 34 (.force 19 18 (.force 3 35 (.force 2 1 (.force 6 14 (.force 9 12 (.fork 11 7 8)))))))),
    (0x4000000000000, .force 17 34 (.force 18 19 (.force 27 39 (.force 48 32 (.force 26 37 (.force 30 22 (.force 60 45 (.force 20 40 (.fork 24 25 28)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002400040_40020200000200,
     True.intro⟩

public theorem win_18001_8400000080000000 : Winning 30 0x18001 0x8400000080000000 :=
  nodePacked 3 1 false
    [(0x6, .force 48 32 (.force 7 11 (.force 33 18 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))),
    (0x7bdeffff7ffe0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0x20000000007fe0, .force 48 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18009_8401000080000000,
     True.intro⟩

public theorem win_18001_8800000080000000 : Winning 30 0x18001 0x8800000080000000 :=
  nodePacked 51 1 false
    [(0x77f07b0e70fe2ffe, .force 27 39 (.force 48 32 (.force 26 37 (.force 25 24 (.force 50 49 (.fork 38 12 14)))))),
    (0x4000000005000, .force 17 34 (.force 18 19 (.force 27 39 (.force 48 32 (.force 26 37 (.force 30 22 (.force 60 45 (.force 20 40 (.fork 24 25 28))))))))),
    (0x384f00f000000, .force 10 5 (.force 17 34 (.force 19 18 (.force 3 35 (.force 2 1 (.force 6 14 (.force 11 7 (.fork 9 8 12))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002400040_40220000000200,
     True.intro⟩

public theorem win_21001_4000018 : Winning 30 0x21001 0x4000018 :=
  nodePacked 60 1 false
    [(0xeef2eea8a0a0eee2, .force 20 40 (.force 28 44 (.force 16 24 (.force 19 18 (.force 51 34 (.fork 25 22 38)))))),
    (0x1011113591d0104, .force 51 34 (.force 25 38 (.force 21 29 (.force 57 54 (.force 41 9 (.force 61 1 (.fork 63 42 62))))))),
    (0x2400000, .force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.force 56 8 (.force 51 34 (.force 57 54 (.force 59 58 (.force 63 55 (.force 46 29 (.force 45 47 (.force 62 61 (.fork 30 14 15))))))))))))),
    (0x4000000000000, .force 40 20 (.force 44 28 (.force 36 32 (.force 51 34 (.force 38 25 (.force 35 41 (.force 39 37 (.force 47 43 (.force 45 46 (.fork 15 27 30))))))))))]
    [34, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1020400000010,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1024000000010,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_9020000000010,
     True.intro⟩

public theorem win_21001_4000108 : Winning 30 0x21001 0x4000108 :=
  nodePacked 60 1 false
    [(0x6ef3a2bbc805aef6, .force 51 34 (.force 25 38 (.force 21 29 (.force 20 40 (.force 22 23 (.fork 28 19 44)))))),
    (0x4400000004000, .force 20 40 (.force 28 44 (.force 51 34 (.force 38 25 (.force 54 57 (.force 22 6 (.force 21 23 (.force 55 4 (.fork 63 42 59))))))))),
    (0x100110011180000, .force 51 34 (.force 25 38 (.force 21 29 (.force 57 54 (.force 41 9 (.force 61 1 (.fork 63 42 62))))))),
    (0x8000080020a00000, .force 20 40 (.force 28 44 (.force 51 34 (.force 25 38 (.force 19 22 (.fork 16 18 24)))))),
    (0x400000, .force 20 40 (.force 44 28 (.force 51 34 (.force 25 38 (.force 29 21 (.force 46 63 (.force 45 47 (.force 13 61 (.fork 15 14 30))))))))),
    (0x2000000, .force 40 20 (.force 44 28 (.force 32 36 (.force 34 51 (.force 35 33 (.force 41 38 (.force 42 43 (.force 63 21 (.force 61 62 (.force 46 29 (.fork 47 37 45))))))))))),
    (0x40000000000, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 52 4 (.force 51 34 (.force 54 57 (.force 55 53 (.force 63 59 (.force 25 38 (.force 46 29 (.force 61 62 (.force 22 19 (.force 21 23 (.force 37 7 (.force 49 13 (.fork 1 33 41)))))))))))))))))]
    [34, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1020400000100,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1024000000100,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_9020000000100,
     True.intro⟩

public theorem win_21001_4004008 : Winning 30 0x21001 0x4004008 :=
  nodePacked 38 1 false
    [(0xfff7ffbbf9fdaff6, .fork 51 25 34),
    (0x2000000, .force 4 8 (.force 21 55 (.force 42 63 (.fork 34 46 51)))),
    (0x8000400000000, .force 4 8 (.force 21 55 (.force 63 42 (.fork 29 25 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_4200008 : Winning 30 0x21001 0x4200008 :=
  nodePacked 60 1 false
    [(0xeeeeeeef6acceee6, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x10000000000010, .force 20 40 (.force 28 44 (.force 16 24 (.force 19 18 (.force 51 34 (.fork 25 22 38)))))),
    (0x100, .force 20 40 (.force 28 44 (.force 51 34 (.force 25 38 (.force 54 57 (.force 19 22 (.fork 16 18 24))))))),
    (0x101101011000000, .force 40 20 (.force 51 34 (.force 25 38 (.force 57 54 (.force 41 9 (.force 42 43 (.fork 8 4 59))))))),
    (0x10000000000, .force 4 8 (.force 28 44 (.force 51 34 (.force 38 25 (.force 54 57 (.force 6 22 (.force 5 7 (.force 15 10 (.force 14 13 (.force 30 45 (.force 46 62 (.fork 29 31 63))))))))))))]
    [16, 20, 31] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1020000200002,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1020000200020,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_2001020000200000,
     True.intro⟩

public theorem win_21001_6000008 : Winning 30 0x21001 0x6000008 :=
  nodePacked 60 1 false
    [(0xe6eeeaefe0eceee6, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x10, .force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.force 56 8 (.force 51 34 (.force 57 54 (.force 59 58 (.force 63 55 (.force 46 29 (.force 45 47 (.force 62 61 (.fork 30 14 15))))))))))))),
    (0x100000000000100, .force 40 20 (.force 44 28 (.force 32 36 (.force 34 51 (.force 35 33 (.force 41 38 (.force 42 43 (.force 63 21 (.force 61 62 (.force 46 29 (.fork 47 37 45))))))))))),
    (0x1000010010000, .force 4 8 (.force 20 40 (.force 52 36 (.force 51 34 (.force 54 57 (.force 55 53 (.force 21 38 (.fork 63 42 59)))))))),
    (0x810040000000000, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))]
    [20, 24, 27, 36, 40, 44] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1020002000020,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1020002000200,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_201020002000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1020002000040,
     moveForcesPacked 51 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym177 (by decide +kernel) (by decide +kernel) win_2006400080_8010004010008000),
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1020002004000,
     True.intro⟩

public theorem win_21001_24000008 : Winning 30 0x21001 0x24000008 :=
  nodePacked 60 1 false
    [(0xeeeeeeefcaeceee6, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x111000000000110, .force 28 44 (.force 51 34 (.force 25 38 (.force 19 22 (.force 20 40 (.fork 16 18 24)))))),
    (0x101011010000, .force 51 34 (.force 25 38 (.force 57 54 (.force 41 9 (.force 40 20 (.force 42 43 (.fork 8 4 59))))))),
    (0x10000100000, .force 4 8 (.force 44 28 (.force 51 34 (.force 38 25 (.force 21 55 (.force 41 35 (.force 61 1 (.fork 63 42 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_404000008 : Winning 30 0x21001 0x404000008 :=
  nodePacked 21 1 false
    [(0x7fffbbfbd0ddeff6, .force 29 25 (.fork 63 42 46)),
    (0x8000440009000000, .force 4 8 (.force 25 29 (.fork 38 51 55)))]
    [25, 29] (by decide +kernel)
    ⟨moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221101_406000018),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221001_424000008,
     True.intro⟩

public theorem win_21001_4004000008 : Winning 30 0x21001 0x4004000008 :=
  nodePacked 60 1 false
    [(0xee7aeeaeeaccaee6, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x10000, .force 8 4 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48))))),
    (0x80000100200000, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x1000000000000, .force 51 34 (.force 44 28 (.force 4 8 (.force 20 40 (.force 52 36 (.force 54 57 (.force 55 53 (.force 63 59 (.force 46 29 (.force 47 45 (.force 42 21 (.force 37 32 (.force 22 7 (.fork 62 2 61)))))))))))))),
    (0x100000000000000, .force 4 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))]
    [4, 8, 14, 20, 24, 28, 36, 40, 44, 50] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1024000000010,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1024000000100,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1124000000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1024000000020,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1024000000200,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1024000002000,
     moveForcesPacked 51 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 54 57 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_6002482000_8a020010000001)),
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1024000000400,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1024000004000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_1024800000000,
     True.intro⟩

public theorem win_21001_1020800000000 : Winning 30 0x21001 0x1020800000000 :=
  nodePacked 38 1 false
    [(0xfff6fdb3fdfdeffe, .fork 51 25 34),
    (0x2000000, .force 4 8 (.force 21 55 (.force 42 63 (.fork 34 46 51)))),
    (0x8000400000000, .force 4 8 (.force 21 55 (.force 29 25 (.fork 63 42 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_8000004000008 : Winning 30 0x21001 0x8000004000008 :=
  nodePacked 60 1 false
    [(0xeee6eee7eae4eee6, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x10000, .force 8 4 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48))))),
    (0x10000000000000, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x100000000000000, .force 4 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))]
    [4, 8, 19, 20, 24, 28, 35, 36, 40, 44, 48] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_9020000000010,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_9020000000100,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_b020000000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_9020000000020,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_9020000000200,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_9020000002000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_d020000000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_9020000000040,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_9020000000400,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_9020000004000,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29011_9020000000108),
     True.intro⟩

public theorem win_21001_800000004000008 : Winning 30 0x21001 0x800000004000008 :=
  nodePacked 48 1 false
    [(0xe6feeeeeeaeceee6, .force 16 32 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0x1100111011100110, .force 32 16 (.force 51 34 (.force 25 38 (.force 21 29 (.force 42 63 (.force 37 47 (.fork 49 13 50))))))),
    (0x100010000, .force 4 8 (.force 36 24 (.force 20 52 (.force 51 34 (.force 25 38 (.force 21 29 (.force 22 23 (.force 28 19 (.fork 60 40 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_148 : Winning 30 0x200003 0x148 :=
  nodePacked 37 2 false
    [(0xdfddddddddddcc94, .force 41 61 (.force 33 45 (.force 5 53 (.force 49 17 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [9, 12] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2002020002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2002022000000,
     True.intro⟩

public theorem win_200003_188 : Winning 30 0x200003 0x188 :=
  nodePacked 15 2 false
    [(0x7bde7bdefbde7054, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20002000000e20, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x8401840104010000, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_308 : Winning 30 0x200003 0x308 :=
  nodePacked 37 2 false
    [(0xcdddfddddd9dc094, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x3202020222422000, .force 42 63 (.force 32 47 (.force 5 53 (.force 48 16 (.fork 15 10 26)))))]
    [6, 10, 11, 12] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2002020002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2000002020002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_202020002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2022002000,
     True.intro⟩

public theorem win_200003_908 : Winning 30 0x200003 0x908 :=
  nodePacked 15 2 false
    [(0x7bfef3de7b5e72d4, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x401002100810020, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x84000000, .force 5 10 (.force 9 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63)))))))),
    (0x40000000000, .force 41 61 (.force 5 10 (.force 9 13 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56)))))))))),
    (0x8000080000000000, .force 5 10 (.force 9 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 48 26 (.force 16 32 (.force 60 30 (.force 52 56 (.force 22 7 (.fork 20 23 40)))))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_d08,
     True.intro⟩

public theorem win_200003_b00 : Winning 30 0x200003 0xb00 :=
  nodePacked 10 2 false
    [(0x7bfefbde7bde70dc, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x401002184018020, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x8000040000000000, .force 3 2 (.force 5 15 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
