module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21009_80212000 : Winning 29 0x21009 0x80212000 :=
  nodePacked 26 1 false
    [(0x4006, .force 9 6 (.force 8 4 (.force 10 11 (.force 42 58 (.force 51 34 (.fork 25 38 59)))))),
    (0xfff0ff9979dc8ff0, .force 51 34 (.force 38 25 (.force 50 14 (.force 49 48 (.fork 1 2 33))))),
    (0xf006602000000, .force 2 1 (.force 4 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_84200004 : Winning 29 0x21009 0x84200004 :=
  nodePacked 16 1 false
    [(0xfff3fff37bd0eff2, .force 51 34 (.fork 19 18 35)),
    (0xc000c000c0000, .force 8 4 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_100240004 : Winning 29 0x21009 0x100240004 :=
  nodePacked 60 1 false
    [(0x2248024002400242, .force 20 40 (.force 4 8 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0xcdb3fdbafd99edb0, .force 22 41 (.force 6 9 (.force 38 54 (.fork 51 25 34)))),
    (0x4000000000000, .force 34 51 (.force 20 40 (.force 4 8 (.force 28 44 (.force 36 52 (.fork 24 16 48))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2022000020000001,
     True.intro⟩

public theorem win_21009_104210000 : Winning 29 0x21009 0x104210000 :=
  nodePacked 31 1 false
    [(0x100200000cdb6, .force 6 9 (.force 51 34 (.force 35 19 (.force 38 25 (.force 22 54 (.fork 41 44 60)))))),
    (0x40, .force 1 2 (.force 4 8 (.force 51 34 (.force 25 38 (.force 35 19 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))))),
    (0x200, .force 1 2 (.force 33 49 (.force 51 34 (.force 19 35 (.force 23 27 (.force 25 38 (.force 28 22 (.force 63 43 (.fork 29 30 46))))))))),
    (0xfffeffde7bdc2000, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_180210000 : Winning 29 0x21009 0x180210000 :=
  nodePacked 26 1 false
    [(0x4006, .force 6 9 (.force 51 34 (.force 38 25 (.force 22 54 (.force 41 60 (.fork 35 19 44)))))),
    (0xfff0ffb079dcaff0, .force 51 34 (.force 38 25 (.force 50 14 (.force 49 48 (.fork 1 2 33))))),
    (0xf004e02000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_200240004 : Winning 29 0x21009 0x200240004 :=
  nodePacked 60 1 false
    [(0x2248226002400242, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44))))),
    (0xcdb3dd99fd99edb0, .force 22 41 (.force 6 9 (.force 38 54 (.fork 51 25 34)))),
    (0x4000000000000, .force 34 51 (.force 20 40 (.force 28 44 (.force 4 8 (.force 36 52 (.fork 24 16 48))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2022000000002001,
     True.intro⟩

public theorem win_21009_200700000 : Winning 29 0x21009 0x200700000 :=
  nodePacked 23 1 false
    [(0xe006, .force 6 9 (.force 4 8 (.force 51 34 (.force 63 43 (.force 55 59 (.fork 7 5 39)))))),
    (0x770, .force 2 1 (.force 43 63 (.force 51 34 (.force 35 19 (.force 39 47 (.force 15 27 (.fork 7 11 55))))))),
    (0x2000020000000080, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0xdffffdfdff0d0800, .force 2 1 (.force 6 9 (.force 4 8 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_200b00000 : Winning 29 0x21009 0x200b00000 :=
  nodePacked 22 1 false
    [(0xeff7edb0fd05eff6, .force 41 60 (.force 51 34 (.force 38 25 (.fork 35 19 44)))),
    (0x1008124d02080000, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_200e00000 : Winning 29 0x21009 0x200e00000 :=
  nodePacked 20 1 false
    [(0xefeeeeccfe0cee66, .force 40 60 (.force 4 8 (.force 36 52 (.force 48 24 (.fork 32 16 44))))),
    (0x110, .force 34 51 (.force 60 40 (.force 28 44 (.force 2 1 (.force 18 50 (.fork 16 19 24)))))),
    (0x1011113101010080, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_204210000 : Winning 29 0x21009 0x204210000 :=
  nodePacked 31 1 false
    [(0x100200000cdb6, .force 6 9 (.force 51 34 (.force 35 19 (.force 38 25 (.force 22 54 (.fork 41 44 60)))))),
    (0x240, .force 2 1 (.force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.force 22 60 (.force 42 62 (.force 43 40 (.force 47 39 (.fork 63 15 23)))))))))),
    (0xfffeffdd7bdc2000, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_280210000 : Winning 29 0x21009 0x280210000 :=
  nodePacked 26 1 false
    [(0x4646, .force 51 34 (.force 25 38 (.force 24 27 (.force 48 36 (.force 37 15 (.fork 49 13 50)))))),
    (0x800080000000a930, .force 51 34 (.force 38 25 (.force 14 50 (.force 2 1 (.fork 6 9 10))))),
    (0x7fff7ffd7bdc0080, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_284200000 : Winning 29 0x21009 0x284200000 :=
  nodePacked 16 1 false
    [(0xfff7fff07bd0eff6, .force 51 34 (.fork 19 18 35)),
    (0x8000d000c0000, .force 1 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_400240002 : Winning 29 0x21009 0x400240002 :=
  nodePacked 41 2 false
    [(0xedb3fdb3ed91edb0, .force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.fork 51 35 38))))),
    (0x248004802080240, .force 4 8 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))),
    (0x1000000010400000, .force 9 6 (.force 8 4 (.force 11 10 (.force 25 57 (.force 26 56 (.force 27 24 (.fork 59 42 43)))))))]
    [2, 50] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_20400040006,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_4020400040002,
     True.intro⟩

public theorem win_21009_400240004 : Winning 29 0x21009 0x400240004 :=
  nodePacked 50 1 false
    [(0xec20dc20a2c84000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.force 49 33 (.force 48 51 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32))))))))))),
    (0x350209041010000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.force 49 33 (.force 51 48 (.force 38 25 (.force 26 14 (.force 42 58 (.force 35 19 (.force 41 44 (.force 40 43 (.fork 60 20 22))))))))))))))]
    [1, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 20, 26, 27, 28, 32, 33, 35, 38, 40, 41, 48, 49, 51, 55, 60] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2000020021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2000001021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2000010021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2000000031002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2000000121002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2000008021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2000080021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_20000000a1002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2000000821002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2000040021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2000000421002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2000000021102,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_200000002100a,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2000000021082,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2000000021402,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_202000000021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2002000000021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_22000000021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_3000000021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_802000000021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_8002000000021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2020000021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2200000021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2002000021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2001000021002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_2040000021002,
     True.intro⟩

public theorem win_21009_400240010 : Winning 29 0x21009 0x400240010 :=
  nodePacked 38 1 false
    [(0xefb3edb3fd91eda2, .force 6 9 (.force 22 54 (.force 41 60 (.force 51 25 (.fork 35 19 44))))),
    (0x240, .force 2 1 (.force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 42 62 (.force 43 40 (.force 39 47 (.force 15 27 (.force 7 11 (.fork 37 36 52))))))))))),
    (0x1040100800480000, .force 2 1 (.force 6 9 (.force 14 10 (.force 25 51 (.force 26 50 (.force 24 27 (.force 48 36 (.fork 15 13 37)))))))),
    (0xc000002000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 13 15 (.force 22 54 (.force 62 42 (.force 46 30 (.force 63 29 (.fork 60 41 61))))))))),
    (0x20000000000, .force 6 9 (.force 25 51 (.force 22 54 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 36 48 (.force 37 39 (.force 49 13 (.fork 1 2 33)))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_20400040804,
     True.intro⟩

public theorem win_21009_400240040 : Winning 29 0x21009 0x400240040 :=
  nodePacked 60 1 false
    [(0xeeeaeeebeec8eea2, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44))))),
    (0x110, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 22 41 (.force 25 19 (.force 38 51 (.force 37 39 (.force 49 13 (.fork 1 2 33)))))))))),
    (0x111011001110000, .force 22 41 (.force 28 44 (.force 25 19 (.force 8 4 (.force 42 59 (.fork 2 1 62)))))),
    (0x100000000000, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 22 41 (.force 25 19 (.force 38 51 (.force 37 39 (.force 49 13 (.fork 1 2 33))))))))))),
    (0x4000000000000, .force 2 1 (.force 41 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52)))))))]
    [2, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2032000000000001,
     moveForcesPacked 22 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_200e208100_801000081001820)),
     True.intro⟩

public theorem win_21009_400240100 : Winning 29 0x21009 0x400240100 :=
  nodePacked 22 1 false
    [(0xedb3fdb3ed91ecb2, .force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38))))),
    (0x240000000000240, .force 60 41 (.force 20 40 (.force 28 44 (.force 25 19 (.force 24 16 (.force 36 48 (.force 52 4 (.force 38 51 (.fork 37 7 39))))))))),
    (0x8004812080000, .force 2 1 (.force 6 9 (.force 10 14 (.force 42 62 (.force 26 58 (.force 41 60 (.force 11 56 (.fork 15 5 7)))))))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 26 27 (.force 14 50 (.fork 2 1 10)))))))))),
    (0x1004000000000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.force 7 4 (.force 38 54 (.force 37 52 (.force 36 39 (.force 48 24 (.force 32 16 (.fork 42 47 62)))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_200420802,
     True.intro⟩

public theorem win_21009_400240200 : Winning 29 0x21009 0x400240200 :=
  nodePacked 60 1 false
    [(0xeeeaeeebeec8e0e2, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44))))),
    (0x110, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 22 41 (.force 25 19 (.force 38 51 (.force 37 39 (.force 49 13 (.fork 1 2 33)))))))))),
    (0x111011001110c00, .force 28 44 (.force 22 41 (.force 25 19 (.force 8 4 (.force 42 59 (.fork 2 1 62)))))),
    (0x10000000, .force 20 40 (.force 4 8 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))),
    (0x100000000000, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 22 41 (.force 25 19 (.force 38 51 (.force 37 39 (.force 49 13 (.fork 1 2 33))))))))))),
    (0x4000000000000, .force 2 1 (.force 41 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52)))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2022000000000081,
     True.intro⟩

public theorem win_21009_400248000 : Winning 29 0x21009 0x400248000 :=
  nodePacked 60 1 false
    [(0xeeeaeeebeec86ee2, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001110110, .force 28 44 (.force 22 41 (.force 25 19 (.force 6 9 (.fork 38 51 54))))),
    (0x4100010000000, .force 2 1 (.force 9 6 (.force 41 22 (.force 25 57 (.force 8 4 (.force 42 59 (.fork 40 20 43)))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2022004000000001,
     True.intro⟩

public theorem win_21009_404200002 : Winning 29 0x21009 0x404200002 :=
  nodePacked 41 2 false
    [(0xedb7fdb36994edb4, .force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.fork 51 35 38))))),
    (0x248004802080240, .force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48)))))),
    (0x400000, .force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 40 43 (.force 38 51 (.force 44 35 (.fork 60 20 28)))))))),
    (0x10000000, .force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 40 43 (.force 38 51 (.force 44 35 (.fork 60 20 22)))))))),
    (0x1000000000000000, .force 9 6 (.force 8 4 (.force 11 10 (.force 7 15 (.force 25 57 (.force 42 59 (.force 43 40 (.force 23 63 (.force 51 38 (.force 55 39 (.force 19 35 (.force 16 18 (.force 22 28 (.force 32 48 (.fork 37 47 52)))))))))))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_24800040002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_124000040002,
     True.intro⟩

public theorem win_21009_404200004 : Winning 29 0x21009 0x404200004 :=
  nodePacked 22 1 false
    [(0xedb3edbb6990edb2, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0x248004002080240, .force 4 8 (.force 60 41 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))),
    (0x1000120010000000, .force 6 9 (.force 4 8 (.force 7 5 (.force 38 54 (.force 37 52 (.force 36 39 (.force 48 24 (.force 18 33 (.fork 16 19 32)))))))))]
    [16, 18, 31, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_202480002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_202420002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_212400002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_2000202400002,
     True.intro⟩

public theorem win_21009_404200010 : Winning 29 0x21009 0x404200010 :=
  nodePacked 38 1 false
    [(0xedb7edb37994eda6, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x1240120000400240, .force 1 2 (.force 33 49 (.force 51 25 (.force 19 35 (.fork 18 16 48))))),
    (0x2080000, .force 6 9 (.force 22 54 (.force 1 2 (.force 33 49 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 48 18 24)))))))),
    (0x8000800000000, .force 6 9 (.force 22 54 (.force 60 41 (.force 20 40 (.force 28 44 (.force 16 24 (.fork 19 18 25)))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_24800040800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_124000040800,
     True.intro⟩

public theorem win_21009_404200020 : Winning 29 0x21009 0x404200020 :=
  nodePacked 60 1 false
    [(0xeeceeecb6acceec6, .force 20 40 (.force 4 8 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x11011001100110, .force 28 44 (.force 6 9 (.force 22 41 (.force 25 19 (.fork 38 51 54))))),
    (0x100010000000, .force 1 2 (.force 9 6 (.force 33 49 (.force 20 40 (.force 4 8 (.force 36 52 (.fork 48 18 24))))))),
    (0x100000000000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51)))))]
    [16, 31, 37, 53] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2008000000020011,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2008000400000011,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2008000000001011,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2008000000000111,
     True.intro⟩

public theorem win_21009_404200040 : Winning 29 0x21009 0x404200040 :=
  nodePacked 16 1 false
    [(0x20000000c4406, .force 8 4 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0xfffcfff9fbd0abb0, .force 1 2 (.force 18 19 (.fork 33 48 49))),
    (0x200000000, .force 19 18 (.force 35 51 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))))),
    (0x1000000000000, .force 2 1 (.force 19 18 (.force 51 35 (.force 25 38 (.force 22 28 (.force 42 62 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_404200100 : Winning 29 0x21009 0x404200100 :=
  nodePacked 19 1 false
    [(0x3000000040006, .force 9 6 (.force 51 35 (.force 25 38 (.force 22 28 (.fork 41 57 60))))),
    (0xfff8fff97bd0eef0, .force 1 2 (.force 33 49 (.fork 18 16 48))),
    (0x4000080000000, .force 16 18 (.force 2 1 (.force 48 32 (.force 24 36 (.force 28 20 (.force 22 25 (.fork 60 41 44))))))),
    (0x200000000, .force 16 18 (.force 32 48 (.force 9 6 (.force 51 35 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_58009_202480800,
     True.intro⟩

public theorem win_21009_404200200 : Winning 29 0x21009 0x404200200 :=
  nodePacked 16 1 false
    [(0x20000000c0006, .force 8 4 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0xfffcfff9fbd0edf0, .force 1 2 (.force 18 19 (.fork 33 48 49))),
    (0x200000000, .force 8 4 (.force 19 18 (.force 35 51 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))),
    (0x1000000000000, .force 2 1 (.force 19 18 (.force 51 35 (.force 25 38 (.force 22 28 (.force 42 62 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_404200400 : Winning 29 0x21009 0x404200400 :=
  nodePacked 42 1 false
    [(0x6, .force 8 4 (.force 6 9 (.force 25 59 (.force 38 51 (.force 22 54 (.force 28 19 (.fork 60 41 44))))))),
    (0x800000000000110, .force 2 1 (.force 9 6 (.force 22 62 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38))))))),
    (0x5b7f9fb799ce8a0, .force 2 1 (.force 9 6 (.force 22 62 (.force 41 60 (.force 25 57 (.fork 8 4 59)))))),
    (0x2000240, .force 2 1 (.force 8 4 (.force 22 62 (.force 41 60 (.force 40 43 (.force 24 56 (.force 48 36 (.force 18 33 (.fork 16 19 32))))))))),
    (0xf248000000400000, .force 1 2 (.force 8 4 (.force 25 59 (.force 49 33 (.force 13 37 (.fork 9 5 6)))))),
    (0x20000000000, .force 8 4 (.force 6 9 (.force 25 59 (.force 38 51 (.force 22 54 (.fork 2 1 62))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200408009_24800040040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200408009_124000040040,
     True.intro⟩

public theorem win_21009_404208000 : Winning 29 0x21009 0x404208000 :=
  nodePacked 16 1 false
    [(0x20020000c0006, .force 48 32 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0xfffcffd9fbd06ff0, .force 1 2 (.force 18 19 (.fork 33 48 49))),
    (0x200000000, .force 8 4 (.force 19 18 (.force 35 51 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_31009_1000404208000,
     True.intro⟩

public theorem win_21009_404210000 : Winning 29 0x21009 0x404210000 :=
  nodePacked 31 1 false
    [(0x2000020000000080, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0x800, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15))))),
    (0xdffffdfb7bdc2000, .force 4 8 (.force 2 1 (.force 6 9 (.force 5 7 (.fork 10 14 15))))),
    (0x4000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [1, 2, 4, 5, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1012400100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1012400010,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1012402000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1012400200,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1012400020,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1012404000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1012400400,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089021_1012400440),
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_108b001_1012404008),
     True.intro⟩

public theorem win_21009_420100002 : Winning 29 0x21009 0x420100002 :=
  nodePacked 38 2 false
    [(0xefb7edb3cda5edb4, .force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.fork 6 9 54))))),
    (0x40000000400240, .force 4 8 (.force 21 55 (.force 51 25 (.force 19 35 (.force 16 18 (.force 26 31 (.force 50 14 (.fork 48 32 49)))))))),
    (0x1008120812080000, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.force 2 14 (.force 21 55 (.force 22 54 (.fork 42 62 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_420800002 : Winning 29 0x21009 0x420800002 :=
  nodePacked 48 2 false
    [(0xfffefff0df70eff4, .force 16 32 (.fork 18 19 33)),
    (0x10000, .force 24 36 (.force 9 6 (.force 8 4 (.force 11 10 (.force 56 40 (.force 41 26 (.fork 60 22 52))))))),
    (0xa000c0000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 18 19 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_421000002 : Winning 29 0x21009 0x421000002 :=
  nodePacked 41 2 false
    [(0xedf7edb3ccbdedb4, .force 9 6 (.force 25 57 (.force 38 51 (.force 60 22 (.fork 44 28 35))))),
    (0x200000002000240, .force 60 22 (.force 4 8 (.force 40 20 (.force 42 43 (.force 21 63 (.force 38 55 (.fork 44 28 35))))))),
    (0x1008104810400000, .force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 43 40 (.fork 63 21 23))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_428000002 : Winning 29 0x21009 0x428000002 :=
  nodePacked 48 2 false
    [(0xfffefff0d7f0eff4, .force 16 32 (.fork 18 19 33)),
    (0x10000, .force 24 36 (.force 9 6 (.force 8 4 (.force 11 10 (.force 56 40 (.force 41 26 (.fork 60 22 52))))))),
    (0xa000c0000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 18 19 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_484200000 : Winning 29 0x21009 0x484200000 :=
  nodePacked 16 1 false
    [(0xfffefff07bd0eff6, .force 48 32 (.fork 18 19 33)),
    (0x1000b000c0000, .force 2 1 (.force 4 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_500200002 : Winning 29 0x21009 0x500200002 :=
  nodePacked 41 2 false
    [(0xedb7fdb0ed95edb4, .force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.fork 51 35 38))))),
    (0x248004002080240, .force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))),
    (0x1000000010400000, .force 9 6 (.force 8 4 (.force 11 10 (.force 25 57 (.force 42 59 (.force 40 43 (.fork 56 24 26)))))))]
    [33, 35] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_200000e0002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_200000d0002,
     True.intro⟩

public theorem win_21009_500200004 : Winning 29 0x21009 0x500200004 :=
  nodePacked 60 1 false
    [(0xeeeaeee0eec8eee2, .force 20 40 (.force 4 8 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001110110, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 8 4 (.force 42 59 (.fork 40 20 43))))))]
    [18, 33, 35, 50] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2022000020000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2020000020002001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2020200020000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2220000020000001,
     True.intro⟩

public theorem win_21009_600200002 : Winning 29 0x21009 0x600200002 :=
  nodePacked 41 2 false
    [(0xedb7fdb0ed95edb4, .force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.fork 51 35 38))))),
    (0x248004002080240, .force 4 8 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))),
    (0x1000000010400000, .force 9 6 (.force 8 4 (.force 11 10 (.force 25 57 (.force 26 56 (.force 59 42 (.fork 27 24 43)))))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_200000e0002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_20000070002,
     True.intro⟩

public theorem win_21009_600200004 : Winning 29 0x21009 0x600200004 :=
  nodePacked 60 1 false
    [(0xeeeaeee0eec8eee2, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001110110, .force 28 44 (.force 22 41 (.force 25 19 (.force 6 9 (.fork 38 51 54))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 8 4 (.force 42 59 (.fork 40 20 43))))))]
    [18, 32, 35, 50] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2022000000002001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2020000020002001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2020200000002001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2220000000002001,
     True.intro⟩

public theorem win_21009_600200010 : Winning 29 0x21009 0x600200010 :=
  nodePacked 38 1 false
    [(0xefb7edb0fd95eda6, .force 6 9 (.force 22 54 (.force 41 60 (.force 51 25 (.fork 35 19 44))))),
    (0x240, .force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 2 1 (.force 42 62 (.force 43 40 (.force 63 23 (.force 59 55 (.force 39 47 (.fork 27 11 15))))))))))),
    (0x1008100002080000, .force 2 1 (.force 6 9 (.force 14 10 (.force 26 50 (.force 22 54 (.force 30 18 (.fork 62 42 46))))))),
    (0x40000000400000, .force 2 1 (.force 6 9 (.force 14 10 (.force 25 51 (.force 26 50 (.force 24 27 (.force 48 36 (.fork 15 13 37)))))))),
    (0x20000000000, .force 6 9 (.force 25 51 (.force 22 54 (.force 19 28 (.force 18 16 (.force 26 30 (.force 14 50 (.fork 2 1 10))))))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_200000e0800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_20000070800,
     True.intro⟩

public theorem win_21009_600200020 : Winning 29 0x21009 0x600200020 :=
  nodePacked 60 1 false
    [(0xeeceeec0eecceec6, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001110110, .force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.fork 6 9 54))))),
    (0x100010000000, .force 8 4 (.force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.force 42 59 (.fork 2 1 62)))))))]
    [32, 35, 37, 53] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000000020002011,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000200000002011,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000000000003011,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000000000002111,
     True.intro⟩

public theorem win_21009_600200040 : Winning 29 0x21009 0x600200040 :=
  nodePacked 60 1 false
    [(0xeeeeeee0eecceea6, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44))))),
    (0x111001000000110, .force 22 41 (.force 28 44 (.force 19 25 (.force 16 18 (.fork 20 24 40))))),
    (0x10001110000, .force 22 41 (.force 28 44 (.force 25 19 (.force 8 4 (.force 42 59 (.fork 2 1 62)))))),
    (0x100000000000, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 30 18 (.force 38 51 (.force 37 39 (.force 15 45 (.fork 13 14 49)))))))))))))]
    [28, 32, 35] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2010000000042001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2010000020002001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2010200000002001,
     True.intro⟩

public theorem win_21009_600200100 : Winning 29 0x21009 0x600200100 :=
  nodePacked 60 1 false
    [(0x2040202002000242, .force 44 28 (.force 40 20 (.force 32 36 (.force 16 48 (.force 19 18 (.force 35 51 (.fork 41 22 38))))))),
    (0xcfb7cd90ed95ecb4, .force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.fork 6 9 54))))),
    (0x8024000080000, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14))))))))),
    (0x400000, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 6 9 (.force 2 1 (.force 10 14 (.fork 5 7 15))))))))),
    (0x100010000000, .force 1 2 (.force 9 6 (.force 13 5 (.force 41 22 (.force 25 57 (.force 37 49 (.force 38 51 (.force 36 39 (.force 48 24 (.fork 15 14 26))))))))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000000020802001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000200000802001,
     True.intro⟩

public theorem win_21009_600200200 : Winning 29 0x21009 0x600200200 :=
  nodePacked 60 1 false
    [(0xefeeeee06accece6, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x11000084000010, .force 20 40 (.force 28 44 (.force 16 24 (.force 19 18 (.fork 22 25 41))))),
    (0x100, .force 40 20 (.force 44 28 (.force 32 36 (.force 16 48 (.force 19 18 (.force 35 51 (.fork 41 22 38))))))),
    (0x11001110000, .force 28 44 (.force 22 41 (.force 25 19 (.force 8 4 (.force 42 59 (.fork 2 1 62)))))),
    (0x100000000000, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 30 18 (.force 38 51 (.force 37 39 (.force 15 45 (.fork 13 14 49)))))))))))))]
    [28, 32, 35] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000000000042081,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000000020002081,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000200000002081,
     True.intro⟩

public theorem win_21009_600200400 : Winning 29 0x21009 0x600200400 :=
  nodePacked 60 1 false
    [(0xefeeeee06acceae6, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x11011085110110, .force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.fork 6 9 54))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 8 4 (.force 2 1 (.force 42 59 (.fork 40 20 43)))))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2080000020002001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2080200000002001,
     True.intro⟩

public theorem win_21009_600208000 : Winning 29 0x21009 0x600208000 :=
  nodePacked 60 1 false
    [(0xeeeeeee0eecc6ee6, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001110110, .force 28 44 (.force 22 41 (.force 25 19 (.force 6 9 (.fork 38 51 54))))),
    (0x100010000000, .force 8 4 (.force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.force 42 59 (.fork 2 1 62)))))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000004020002001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000204000002001,
     True.intro⟩

public theorem win_21009_620000002 : Winning 29 0x21009 0x620000002 :=
  nodePacked 60 2 false
    [(0xeeeeeee0ceedeee4, .force 8 4 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))),
    (0x111011001100110, .force 9 6 (.force 41 22 (.force 25 57 (.force 38 51 (.fork 44 28 35))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 40 20 (.force 42 43 (.fork 8 4 59))))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000000020002024,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000200000002024,
     True.intro⟩

public theorem win_21009_620000004 : Winning 29 0x21009 0x620000004 :=
  nodePacked 60 1 false
    [(0xeeeaeee0cee9eee2, .force 8 4 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))),
    (0x111011001100110, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 40 20 (.force 42 43 (.fork 8 4 59))))))]
    [18, 32, 35, 50] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2022000000002004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2020000020002004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2020200000002004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2220000000002004,
     True.intro⟩

public theorem win_21009_620000010 : Winning 29 0x21009 0x620000010 :=
  nodePacked 60 1 false
    [(0xefb7cd90cdb5eda6, .force 28 44 (.force 6 9 (.force 22 41 (.force 25 19 (.fork 38 51 54))))),
    (0x48306012080240, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x400000, .force 1 2 (.force 9 6 (.force 5 13 (.force 44 28 (.force 40 20 (.force 10 15 (.force 8 11 (.force 24 56 (.fork 36 32 48))))))))),
    (0x20000000000, .force 20 40 (.force 28 44 (.force 16 24 (.force 19 18 (.force 25 22 (.fork 51 35 38))))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000000020102004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000200000102004,
     True.intro⟩

public theorem win_21009_620000020 : Winning 29 0x21009 0x620000020 :=
  nodePacked 60 1 false
    [(0xefeeeee0ceeceec6, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x11011001110110, .force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.fork 6 9 54))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 42 63 (.fork 2 1 62)))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000000020002014,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000200000002014,
     True.intro⟩

public theorem win_21009_620000040 : Winning 29 0x21009 0x620000040 :=
  nodePacked 60 1 false
    [(0xefeeeee0ceeceea6, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x11101011010110, .force 20 40 (.force 2 1 (.force 22 41 (.force 21 23 (.fork 42 62 63))))),
    (0x10000100000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62))))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2010000020002004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2010200000002004,
     True.intro⟩

public theorem win_21009_620000100 : Winning 29 0x21009 0x620000100 :=
  nodePacked 60 1 false
    [(0xedb7edb0cdbdecb6, .force 9 6 (.force 41 22 (.force 25 57 (.force 38 51 (.fork 44 28 35))))),
    (0x248104012000240, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.fork 1 2 61))))),
    (0x20000400000, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 6 9 (.force 2 1 (.force 10 14 (.fork 5 7 15)))))))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000000020802004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000200000802004,
     True.intro⟩

public theorem win_21009_620000200 : Winning 29 0x21009 0x620000200 :=
  nodePacked 60 1 false
    [(0xefeeeee0ceecece6, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x11101011010110, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.fork 1 2 61))))),
    (0x10000100000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62))))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000000020002084,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000200000002084,
     True.intro⟩

public theorem win_21009_620000400 : Winning 29 0x21009 0x620000400 :=
  nodePacked 60 1 false
    [(0xeeeeeee0ceedeae6, .force 8 4 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))),
    (0x111011001100110, .force 9 6 (.force 41 22 (.force 25 57 (.force 38 51 (.fork 44 28 35))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63)))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2080000020002004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2080200000002004,
     True.intro⟩

public theorem win_21009_620008000 : Winning 29 0x21009 0x620008000 :=
  nodePacked 60 1 false
    [(0xefeeeee0ceec6ee6, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x11011001110110, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x100010000000, .force 1 2 (.force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63)))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000004020002004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000204000002004,
     True.intro⟩

public theorem win_21009_700200000 : Winning 29 0x21009 0x700200000 :=
  nodePacked 35 1 false
    [(0xedb7edb0fd95edb6, .force 6 9 (.force 51 19 (.force 38 25 (.force 22 54 (.fork 41 44 60))))),
    (0x40, .force 2 1 (.force 8 4 (.force 51 19 (.force 38 25 (.force 41 44 (.force 22 60 (.force 42 62 (.force 40 43 (.force 56 24 (.force 26 11 (.force 14 50 (.force 15 13 (.fork 10 5 58))))))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 51 19 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 5 7 (.fork 10 14 15))))))))),
    (0x1248124002480000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_720000000 : Winning 29 0x21009 0x720000000 :=
  nodePacked 35 1 false
    [(0xedb7edb0ddb5edb6, .force 6 9 (.force 51 19 (.force 38 25 (.force 22 54 (.fork 41 44 60))))),
    (0x240, .force 1 2 (.force 4 8 (.force 51 19 (.force 38 25 (.force 21 55 (.fork 41 44 61)))))),
    (0x1248124002480000, .force 4 8 (.force 2 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_d00200000 : Winning 29 0x21009 0xd00200000 :=
  nodePacked 33 1 false
    [(0x4, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.fork 1 13 49))))),
    (0xfffdfff0ffddeff0, .fork 1 2 49),
    (0x2000000000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200021009_d00200002,
     True.intro⟩

public theorem win_21009_e00200000 : Winning 29 0x21009 0xe00200000 :=
  nodePacked 32 1 false
    [(0xcee6, .force 4 8 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))),
    (0x100, .force 48 16 (.force 36 24 (.force 40 44 (.force 20 60 (.force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 52))))))))),
    (0xfffffff0ffdd2000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100021009_e00200010,
     True.intro⟩

public theorem win_21009_e20000000 : Winning 29 0x21009 0xe20000000 :=
  nodePacked 32 1 false
    [(0xeeeeeee0deeceee6, .force 4 8 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))),
    (0x100, .force 48 16 (.force 36 24 (.force 40 44 (.force 20 60 (.force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 52))))))))),
    (0x1111111001110000, .force 2 1 (.force 4 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100021009_e20000010,
     True.intro⟩

public theorem win_21009_1004210000 : Winning 29 0x21009 0x1004210000 :=
  nodePacked 31 1 false
    [(0x10020000087f6, .force 51 34 (.force 19 35 (.force 23 27 (.force 63 43 (.force 29 46 (.force 28 30 (.fork 25 22 38))))))),
    (0x4800, .force 2 1 (.force 6 9 (.force 51 34 (.force 35 19 (.force 38 25 (.force 22 54 (.fork 41 44 60))))))),
    (0xfffeffcf7bdc2000, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_1080210000 : Winning 29 0x21009 0x1080210000 :=
  nodePacked 26 1 false
    [(0x4006, .force 6 9 (.force 51 34 (.force 38 25 (.force 22 54 (.force 41 60 (.fork 35 19 44)))))),
    (0xfff0ffa979dcaff0, .force 51 34 (.force 38 25 (.force 50 14 (.force 49 48 (.fork 1 2 33))))),
    (0xf004602000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_1420000002 : Winning 29 0x21009 0x1420000002 :=
  nodePacked 41 2 false
    [(0xedb7fda30db5edb4, .force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.fork 51 35 38))))),
    (0x200000002000240, .force 4 8 (.force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 38 55 (.fork 44 28 35))))))),
    (0x10480048d0480000, .force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 43 40 (.fork 63 21 23))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_4000240100 : Winning 29 0x21009 0x4000240100 :=
  nodePacked 22 1 false
    [(0xe773a9b0ed91eee2, .force 51 34 (.force 19 35 (.force 28 25 (.fork 60 41 44)))),
    (0x804540300000004, .force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 34 35))))),
    (0x1008020810080000, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.force 37 25 (.force 7 52 (.fork 15 11 14))))))),
    (0x402000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 42 62 (.force 26 58 (.force 41 60 (.force 11 56 (.fork 15 5 7))))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_2000420880,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_10002000420800,
     True.intro⟩

public theorem win_21009_8420000002 : Winning 29 0x21009 0x8420000002 :=
  nodePacked 48 2 false
    [(0xfffeff70dff0eff4, .force 16 32 (.fork 18 19 33)),
    (0x10000, .force 9 6 (.force 24 36 (.force 8 4 (.force 56 40 (.force 11 10 (.force 41 26 (.fork 60 22 52))))))),
    (0xa000c0000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 18 19 33))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
