module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21009_8440000000002 : Winning 29 0x21009 0x8440000000002 :=
  nodePacked 48 2 false
    [(0xfff6bbb8fff0eff4, .force 18 33 (.fork 16 19 32)),
    (0x10000, .force 9 6 (.force 33 18 (.force 24 36 (.force 8 4 (.force 56 40 (.force 52 60 (.force 11 10 (.force 7 15 (.force 37 22 (.fork 41 26 45)))))))))),
    (0x2000c0000, .force 24 36 (.force 8 4 (.force 40 56 (.force 16 32 (.fork 20 28 60))))),
    (0x100000000, .force 9 6 (.force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 18 33 (.fork 16 19 28)))))))]
    [34, 38] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_e000020000000020,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_d000020000000020,
     True.intro⟩

public theorem win_21009_8440400000000 : Winning 29 0x21009 0x8440400000000 :=
  nodePacked 38 1 false
    [(0x116, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.force 25 19 (.force 21 29 (.fork 20 23 40))))))),
    (0x800800aee0, .force 1 2 (.force 4 8 (.force 21 55 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))),
    (0xfff7bb3bf7fd4000, .force 9 6 (.force 8 4 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8444000000000 : Winning 29 0x21009 0x8444000000000 :=
  nodePacked 34 1 false
    [(0x4, .force 9 6 (.force 8 4 (.force 10 11 (.force 5 15 (.force 1 13 (.force 33 49 (.force 32 35 (.fork 48 16 18)))))))),
    (0xbff4bbb0ffb8eff0, .force 1 2 (.force 33 49 (.force 48 18 (.fork 32 16 35)))),
    (0x4003000b00450000, .force 6 9 (.force 4 8 (.force 5 7 (.force 2 1 (.fork 10 14 15)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200048009_1000044400002,
     True.intro⟩

public theorem win_21009_9000000200002 : Winning 29 0x21009 0x9000000200002 :=
  nodePacked 41 2 false
    [(0x6030f0bffd0dec04, .force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 60 22 (.fork 40 20 43)))))),
    (0x110, .force 9 6 (.force 25 57 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 26 27 (.force 11 56 (.force 15 7 (.force 5 10 (.force 45 30 (.force 37 33 (.fork 13 14 49))))))))))))),
    (0x4800400000002e0, .force 4 8 (.force 60 22 (.force 44 28 (.force 38 35 (.force 20 40 (.force 36 52 (.force 37 39 (.force 45 33 (.force 15 30 (.force 13 14 (.force 29 61 (.fork 46 47 63)))))))))))),
    (0x10000d00000, .force 9 6 (.force 8 4 (.force 11 10 (.force 25 57 (.force 59 42 (.force 27 43 (.fork 26 24 56))))))),
    (0x8a00080002000000, .force 9 6 (.force 8 4 (.force 11 10 (.force 56 26 (.force 60 22 (.fork 40 20 24)))))),
    (0x1040000000000000, .force 9 6 (.force 8 4 (.force 11 10 (.force 56 26 (.force 40 24 (.force 42 43 (.fork 25 57 59))))))),
    (0x100000000000000, .force 9 6 (.force 8 4 (.force 10 11 (.force 25 57 (.force 42 59 (.force 58 26 (.force 60 22 (.fork 40 20 43))))))))]
    [38, 49, 50] (by decide +kernel)
    ⟨moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208809_9020004000082),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_b020000000002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_d020000000002,
     True.intro⟩

public theorem win_21009_9000000200004 : Winning 29 0x21009 0x9000000200004 :=
  nodePacked 5 1 false
    [(0xfff0ffffffddec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 49, 50] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2d029_9000000202444)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21029_b000000200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21029_d000000200004,
     True.intro⟩

public theorem win_21009_9000000200010 : Winning 29 0x21009 0x9000000200010 :=
  nodePacked 38 1 false
    [(0x4400400444006424, .force 6 9 (.force 22 54 (.force 60 41 (.force 20 40 (.force 28 44 (.force 16 24 (.fork 19 18 25))))))),
    (0x89b0b9bbbb998980, .force 2 1 (.force 6 9 (.force 22 54 (.force 42 62 (.force 34 46 (.force 50 18 (.fork 14 10 26))))))),
    (0x40000040000, .force 6 9 (.force 22 54 (.force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.force 37 39 (.force 7 52 (.force 15 11 (.force 10 5 (.fork 2 1 14))))))))))),
    (0x1200000000000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 50 26 (.force 34 18 (.force 42 46 (.fork 22 54 62))))))),
    (0x2000000000000000, .force 1 2 (.force 6 9 (.force 22 54 (.force 60 41 (.force 20 40 (.force 28 44 (.force 16 24 (.fork 19 18 25))))))))]
    [1, 6, 9, 22, 41, 49, 50, 54] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_9020000000802,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_9020000000c00,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_9020000000820,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_9060000000800,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20400800b_9020000200804),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_b020000000800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_d020000000800,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 49 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2001718000_16800821)),
     True.intro⟩

public theorem win_21009_9000000200040 : Winning 29 0x21009 0x9000000200040 :=
  nodePacked 22 1 false
    [(0xcdf0ecb7ec80edb4, .force 60 41 (.force 28 44 (.force 19 25 (.force 16 18 (.fork 20 24 40))))),
    (0x200010801150200, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 28 19 (.fork 60 41 44)))))),
    (0x100010080000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 41 60 (.force 40 43 (.force 56 24 (.force 11 26 (.fork 9 10 57))))))))),
    (0x2000000, .force 60 41 (.force 1 2 (.force 20 40 (.force 4 8 (.force 52 36 (.force 7 37 (.force 15 11 (.force 49 33 (.force 45 30 (.force 44 28 (.force 46 47 (.force 29 63 (.fork 13 14 61))))))))))))),
    (0x2000004000000000, .force 1 2 (.force 4 8 (.force 49 33 (.force 60 41 (.force 20 40 (.force 52 36 (.force 37 7 (.force 25 13 (.fork 28 19 44))))))))),
    (0x1000000000000000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.force 18 16 (.force 26 30 (.force 10 58 (.force 11 9 (.fork 15 5 7))))))))))]
    [1, 41, 49, 50] (by decide +kernel)
    ⟨moveForcesPacked 60 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004608004_1044080040008),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_9040000400020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_d000000400020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_b000000400020,
     True.intro⟩

public theorem win_21009_9000000200100 : Winning 29 0x21009 0x9000000200100 :=
  nodePacked 41 1 false
    [(0x6, .force 9 6 (.force 25 57 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 26 27 (.force 11 56 (.force 15 7 (.force 14 13 (.force 30 45 (.force 29 31 (.fork 46 62 63))))))))))))),
    (0x200022020064b0, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.force 63 23 (.force 46 29 (.force 38 34 (.fork 6 9 54)))))))),
    (0x240, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.force 63 23 (.force 46 29 (.force 38 34 (.force 35 44 (.force 47 39 (.force 15 31 (.force 10 5 (.force 13 14 (.force 7 11 (.fork 37 32 52)))))))))))))),
    (0xfdd0fdddfddd8800, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.fork 25 37 57))))),
    (0x200000000000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 22 60 (.force 54 38 (.force 42 62 (.force 43 40 (.force 26 58 (.force 30 18 (.force 63 23 (.force 29 46 (.force 31 28 (.fork 15 5 47)))))))))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_b020000000080,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_d020000000080,
     True.intro⟩

public theorem win_21009_9000000200200 : Winning 29 0x21009 0x9000000200200 :=
  nodePacked 60 1 false
    [(0xeef0eceeec80ecf6, .force 20 40 (.force 28 44 (.force 16 24 (.force 19 18 (.fork 22 25 41))))),
    (0x100, .force 1 2 (.force 20 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 30 18 (.force 15 45 (.force 13 14 (.fork 49 33 37))))))))))),
    (0x100011101150000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))),
    (0x10080000, .force 20 40 (.force 4 8 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))))]
    [22, 25, 41, 44, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_1020002000081,
     moveForcesPacked 28 44 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004648002_1020042000089)),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 49 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600222_2002000200a081)),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_20042000081,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_20002000281,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_200020002000081,
     True.intro⟩

public theorem win_21009_9000000200400 : Winning 29 0x21009 0x9000000200400 :=
  nodePacked 22 1 false
    [(0xcdf0ecb7ec80e9f4, .force 60 41 (.force 28 44 (.force 19 25 (.force 16 18 (.fork 20 24 40))))),
    (0x200010801150200, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 28 19 (.fork 60 41 44)))))),
    (0x2000000012080000, .force 1 2 (.force 4 8 (.force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.fork 6 5 9))))))),
    (0x4000000000, .force 60 41 (.force 20 40 (.force 1 2 (.force 4 8 (.force 49 33 (.force 52 36 (.force 37 7 (.force 25 13 (.fork 28 19 44))))))))),
    (0x1000100000000000, .force 2 1 (.force 6 9 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.force 18 16 (.force 26 30 (.force 24 27 (.force 50 34 (.fork 38 14 54)))))))))))]
    [1, 41, 49, 50] (by decide +kernel)
    ⟨moveForcesPacked 60 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004608004_1044010040008),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 49 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202621002_a0220a0000001)),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_d000000400200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_b000000400200,
     True.intro⟩

public theorem win_21009_9000000208000 : Winning 29 0x21009 0x9000000208000 :=
  nodePacked 37 1 false
    [(0x200000004, .force 6 9 (.force 4 8 (.force 7 5 (.force 22 52 (.force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.fork 38 39 54))))))))),
    (0xfff0ff5df5dd4d90, .force 1 2 (.force 49 33 (.force 13 25 (.fork 9 5 6)))),
    (0x20, .force 1 2 (.force 9 6 (.force 4 8 (.force 49 33 (.force 25 13 (.force 41 57 (.force 60 22 (.force 44 28 (.force 38 35 (.force 20 40 (.fork 36 39 52))))))))))),
    (0x2000, .force 4 8 (.force 6 9 (.force 1 2 (.force 7 5 (.force 22 52 (.force 38 54 (.force 60 41 (.force 40 20 (.force 44 28 (.fork 36 32 39))))))))))]
    [1, 6, 9, 25, 27, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008009_9020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008009_9020000001400,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 49 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2000601222_20024002002081)),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008009_9022000001000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008009_9021000001000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008009_9020001001000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008009_b020000001000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008009_d020000001000,
     True.intro⟩

public theorem win_21009_a004000008000 : Winning 29 0x21009 0xa004000008000 :=
  nodePacked 48 1 false
    [(0xfff4ff3cf7f06ff6, .force 16 32 (.fork 18 19 33)),
    (0x2000d0000, .force 24 36 (.force 9 6 (.force 8 4 (.force 11 10 (.force 56 40 (.force 41 26 (.fork 60 22 52))))))),
    (0x100000000, .force 1 2 (.force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 18 19 33)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2002600002_1000020204000800,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_1000124000000200,
     True.intro⟩

public theorem win_21009_b000000200000 : Winning 29 0x21009 0xb000000200000 :=
  nodePacked 50 1 false
    [(0x2, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 38 (.force 58 42 (.force 62 54 (.force 46 30 (.force 63 29 (.force 60 61 (.force 41 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 11 56 (.force 43 23 (.fork 27 25 59)))))))))))))))))),
    (0x90, .force 6 9 (.force 2 1 (.force 34 18 (.force 14 10 (.force 38 26 (.force 42 46 (.fork 22 54 62))))))),
    (0xdff0fdffffdd0800, .force 6 9 (.force 2 1 (.force 10 14 (.force 4 8 (.fork 5 7 15))))),
    (0x2000, .force 4 8 (.force 6 9 (.force 2 1 (.force 5 7 (.fork 10 14 15))))),
    (0x2000020000004000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x8000, .force 6 9 (.force 2 1 (.force 18 34 (.force 19 16 (.force 14 10 (.force 26 38 (.force 22 30 (.force 28 25 (.fork 60 41 44)))))))))]
    [2, 5, 6, 8, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_222000021000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_222010001000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_222000011000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_222008001000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_222080001000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206202000_222000081000,
     True.intro⟩

public theorem win_21009_d000000200000 : Winning 29 0x21009 0xd000000200000 :=
  nodePacked 49 1 false
    [(0x4, .force 9 6 (.force 8 4 (.force 10 11 (.force 5 15 (.fork 1 13 33))))),
    (0xfff0fffdffddeff0, .fork 1 2 33),
    (0x200000000, .force 9 6 (.force 8 4 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202600002_222000020001,
     True.intro⟩

public theorem win_21009_20000420000002 : Winning 29 0x21009 0x20000420000002 :=
  nodePacked 48 2 false
    [(0xffdefff0dff0eff4, .force 16 32 (.fork 18 19 33)),
    (0x10000, .force 9 6 (.force 24 36 (.force 8 4 (.force 56 40 (.force 11 10 (.force 41 26 (.fork 60 22 52))))))),
    (0xa000c0000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 18 19 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_40000420000002 : Winning 29 0x21009 0x40000420000002 :=
  nodePacked 48 2 false
    [(0xffbefff0dff0eff4, .force 16 32 (.fork 18 19 33)),
    (0x10000, .force 24 36 (.force 9 6 (.force 8 4 (.force 11 10 (.force 56 40 (.force 41 26 (.fork 60 22 52))))))),
    (0xa000c0000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 18 19 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_80000000240004 : Winning 29 0x21009 0x80000000240004 :=
  nodePacked 48 1 false
    [(0xef6aeeea6ac8eee2, .force 4 8 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x10011185110100, .force 6 9 (.force 51 34 (.force 50 49 (.force 35 19 (.force 38 25 (.force 41 44 (.fork 22 54 60))))))),
    (0x1004100010000000, .force 34 51 (.force 9 6 (.force 32 16 (.force 33 35 (.force 1 49 (.force 5 13 (.force 10 15 (.fork 8 4 11))))))))]
    [4, 34] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2002600002_10020102001,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2002600002_2000010020002001,
     True.intro⟩

public theorem win_21009_80000000240010 : Winning 29 0x21009 0x80000000240010 :=
  nodePacked 38 1 false
    [(0xff77ffbbfdd9efe6, .fork 51 25 34),
    (0x8000402000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 13 15 (.force 22 54 (.force 62 42 (.force 46 30 (.force 63 29 (.fork 60 41 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_80000200200010 : Winning 29 0x21009 0x80000200200010 :=
  nodePacked 38 1 false
    [(0xff77ffb9fdddefe6, .fork 51 25 34),
    (0x8000402000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 26 50 (.force 22 54 (.force 62 42 (.fork 30 18 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_88000020000002 : Winning 29 0x21009 0x88000020000002 :=
  nodePacked 48 2 false
    [(0x7776fffcdff0eff4, .force 16 32 (.fork 18 19 33)),
    (0x200050000, .force 9 6 (.force 24 36 (.force 8 4 (.force 56 40 (.force 11 10 (.force 41 26 (.fork 60 22 52))))))),
    (0x80000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 18 33 (.fork 16 28 32)))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 18 33 (.fork 16 19 28))))))]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_b0000000024,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_70000000024,
     True.intro⟩

public theorem win_21009_100000420000002 : Winning 29 0x21009 0x100000420000002 :=
  nodePacked 60 2 false
    [(0xeeeeeeeaceeceee4, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x11011101110110, .force 9 6 (.force 41 22 (.force 25 57 (.force 38 51 (.fork 44 28 35))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 40 20 (.force 42 43 (.fork 8 4 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_111000000200000 : Winning 29 0x21009 0x111000000200000 :=
  nodePacked 60 1 false
    [(0xeee6edb3ed95eff6, .force 44 28 (.force 51 34 (.force 35 19 (.fork 41 22 38)))),
    (0x8124c12480000, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_800000000004044 : Winning 29 0x21009 0x800000000004044 :=
  nodePacked 10 1 false
    [(0xf7fffffffffd2002, .force 8 4 (.force 11 9 (.fork 15 5 7))),
    (0x8bb0, .force 51 34 (.force 19 35 (.force 25 38 (.force 22 28 (.force 21 29 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_800000420000002 : Winning 29 0x21009 0x800000420000002 :=
  nodePacked 48 2 false
    [(0xf7fefff0dff0eff4, .force 16 32 (.fork 18 19 33)),
    (0x10000, .force 9 6 (.force 24 36 (.force 8 4 (.force 56 40 (.force 11 10 (.force 41 26 (.fork 60 22 52))))))),
    (0xa000c0000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 18 19 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_808000020000002 : Winning 29 0x21009 0x808000020000002 :=
  nodePacked 48 2 false
    [(0x7776fffcdff0eff4, .force 16 32 (.fork 18 19 33)),
    (0x200050000, .force 9 6 (.force 24 36 (.force 8 4 (.force 56 40 (.force 11 10 (.force 41 26 (.fork 60 22 52))))))),
    (0x80000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 18 33 (.fork 16 28 32)))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 18 33 (.fork 16 19 28))))))]
    [55, 63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_b0000000024,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_e0000000024,
     True.intro⟩

public theorem win_21009_888000020000000 : Winning 29 0x21009 0x888000020000000 :=
  nodePacked 63 1 false
    [(0x2, .force 23 43 (.force 21 42 (.force 20 22 (.force 8 4 (.force 40 60 (.force 24 56 (.force 16 28 (.fork 48 32 36)))))))),
    (0x4, .force 23 43 (.force 21 42 (.force 22 20 (.force 9 6 (.force 41 60 (.force 1 61 (.force 13 5 (.force 49 33 (.fork 25 37 57))))))))),
    (0x10, .force 23 43 (.force 21 42 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x800800e7e0, .force 42 21 (.force 2 1 (.force 22 62 (.force 41 60 (.fork 43 23 40))))),
    (0x7777ff7fd7fd0800, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_1000000040018000 : Winning 29 0x21009 0x1000000040018000 :=
  nodePacked 45 1 false
    [(0x6777dbbb9ddc6ee6, .force 8 4 (.force 51 34 (.force 25 38 (.force 42 59 (.fork 21 29 63))))),
    (0x20200010, .force 1 2 (.force 51 34 (.force 35 19 (.force 38 25 (.force 33 49 (.fork 41 37 44)))))),
    (0x8888044402000100, .force 1 2 (.force 9 6 (.force 13 5 (.force 33 49 (.force 61 29 (.fork 41 21 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_1000200000018000 : Winning 29 0x21009 0x1000200000018000 :=
  nodePacked 30 1 false
    [(0x6777dbbb9ddc6ee6, .force 8 4 (.force 51 34 (.force 25 38 (.force 42 59 (.fork 21 29 63))))),
    (0x8888000022200010, .force 6 9 (.force 2 1 (.force 14 10 (.force 62 46 (.force 22 42 (.force 26 18 (.fork 38 50 54))))))),
    (0x44400000100, .force 9 6 (.force 1 2 (.force 13 5 (.force 49 33 (.force 25 37 (.force 41 57 (.fork 21 29 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_1101000000200000 : Winning 29 0x21009 0x1101000000200000 :=
  nodePacked 52 1 false
    [(0x200000000000cee2, .force 4 8 (.force 20 36 (.force 51 34 (.force 19 35 (.force 16 18 (.force 25 38 (.fork 28 22 24))))))),
    (0x14, .force 51 34 (.force 19 35 (.force 38 25 (.force 18 16 (.force 6 9 (.force 54 22 (.force 55 53 (.force 63 59 (.force 23 43 (.force 39 7 (.fork 27 15 31))))))))))),
    (0x30001000100, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.force 37 25 (.force 7 22 (.fork 15 11 14))))))),
    (0xceeefcfffedd2000, .force 4 8 (.force 6 9 (.force 5 7 (.force 2 1 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_2000040200000100 : Winning 29 0x21009 0x2000040200000100 :=
  nodePacked 25 1 false
    [(0xdff7fbb9fdfdeef6, .fork 51 34 38),
    (0x400000000, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.fork 51 35 38))))),
    (0x4000000000, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.fork 51 34 35))))),
    (0x8000000000000, .force 9 6 (.force 29 21 (.force 41 57 (.force 46 63 (.force 60 22 (.force 28 44 (.force 30 31 (.force 15 45 (.fork 14 13 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_2000040400000002 : Winning 29 0x21009 0x2000040400000002 :=
  nodePacked 41 2 false
    [(0x5000100810400004, .force 9 6 (.force 4 8 (.force 25 57 (.force 21 29 (.fork 38 51 55))))),
    (0x8dd5a9b3edbdedb0, .force 9 6 (.force 25 57 (.force 38 51 (.force 60 22 (.fork 44 28 35))))),
    (0x22a000002000240, .force 60 22 (.force 20 40 (.force 28 44 (.force 16 24 (.force 18 19 (.fork 48 32 33))))))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_2000000004440002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_2000000040440002,
     True.intro⟩

public theorem win_21009_2000040400000004 : Winning 29 0x21009 0x2000040400000004 :=
  nodePacked 22 1 false
    [(0xcdb3a9bbedb1edb2, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0x48000002000240, .force 8 4 (.force 60 41 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32)))))),
    (0x1200120010080000, .force 6 9 (.force 4 8 (.force 38 54 (.force 21 55 (.fork 25 29 51)))))]
    [18, 38, 46, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_4000020200020002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_4000022200000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_4000220200000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_4002020200000002,
     True.intro⟩

public theorem win_21009_2000040400000040 : Winning 29 0x21009 0x2000040400000040 :=
  nodePacked 38 1 false
    [(0xdf77fbbbddddeea6, .force 4 8 (.force 25 51 (.fork 21 29 55))),
    (0x80000020200110, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 25 35))))),
    (0x8000000000000, .force 1 2 (.force 4 8 (.force 21 55 (.force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_2000002000440400,
     True.intro⟩

public theorem win_21009_2000040400000200 : Winning 29 0x21009 0x2000040400000200 :=
  nodePacked 48 1 false
    [(0x6000200040006, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0xdff8bbb9fff9edf0, .force 33 18 (.fork 1 2 49))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_b000000000000480,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_e000000000000480,
     True.intro⟩

public theorem win_21009_2000044400000000 : Winning 29 0x21009 0x2000044400000000 :=
  nodePacked 46 1 false
    [(0x2000270, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 63 29 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))))),
    (0x80000000000cd80, .force 29 63 (.force 1 2 (.force 49 33 (.force 25 21 (.force 13 37 (.fork 9 5 6)))))),
    (0xd7ffbbbbfdfd2000, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_240008009_2000000004440002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_240008009_2000000004440004,
     True.intro⟩

public theorem win_21009_2000200000002004 : Winning 29 0x21009 0x2000200000002004 :=
  nodePacked 29 1 false
    [(0x5fff0bffddddcff2, .force 63 46 (.fork 21 25 42)),
    (0x200000, .force 4 8 (.force 63 46 (.force 23 43 (.force 6 9 (.force 51 34 (.force 55 59 (.fork 7 5 39))))))),
    (0x2000000, .force 8 4 (.force 9 6 (.force 51 34 (.force 63 46 (.force 43 23 (.force 59 55 (.fork 11 10 27))))))),
    (0x8000d40000000000, .force 25 21 (.fork 51 34 38))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_2000200000040004 : Winning 29 0x21009 0x2000200000040004 :=
  nodePacked 29 1 false
    [(0x5ffb9bfbddd9eff2, .force 21 25 (.fork 63 42 46)),
    (0x2200000, .force 4 8 (.force 6 9 (.force 7 5 (.force 63 46 (.force 23 43 (.force 55 39 (.fork 51 34 59))))))),
    (0x8000440000000000, .force 25 21 (.fork 51 34 38)),
    (0x4000000000000, .force 34 51 (.force 21 25 (.fork 63 42 46)))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_901009_80018001000100,
     True.intro⟩

public theorem win_21009_2000200000042000 : Winning 29 0x21009 0x2000200000042000 :=
  nodePacked 29 1 false
    [(0x5fff0bffddd9cff6, .force 63 46 (.fork 21 25 42)),
    (0x8000d40002200000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_2000200020000004 : Winning 29 0x21009 0x2000200020000004 :=
  nodePacked 13 1 false
    [(0xdfffdfffdffd0002, .force 4 8 (.force 6 9 (.force 5 7 (.fork 15 10 14)))),
    (0xcff0, .force 51 34 (.force 25 38 (.force 49 37 (.force 33 1 (.fork 48 18 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_2000200020040000 : Winning 29 0x21009 0x2000200020040000 :=
  nodePacked 13 1 false
    [(0xdfffdfffdff90006, .force 4 8 (.force 6 9 (.force 5 7 (.fork 15 10 14)))),
    (0xcff0, .force 51 34 (.force 25 38 (.force 49 37 (.fork 1 2 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_2000200400000002 : Winning 29 0x21009 0x2000200400000002 :=
  nodePacked 21 2 false
    [(0x5fff9bfbddddeff4, .force 29 25 (.fork 63 42 46)),
    (0x8000440002000000, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221009_2000200420000002,
     True.intro⟩

public theorem win_21009_2000200400000004 : Winning 29 0x21009 0x2000200400000004 :=
  nodePacked 29 1 false
    [(0x5ffb9bfbddd9eff2, .force 21 25 (.fork 63 42 46)),
    (0x2000000, .force 4 8 (.force 6 9 (.force 7 5 (.force 63 46 (.force 23 43 (.force 55 39 (.fork 21 38 42))))))),
    (0x8000440000000000, .force 4 8 (.force 9 6 (.force 25 21 (.force 41 57 (.force 38 51 (.force 44 35 (.fork 60 22 28)))))))]
    [18, 21, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_901009_80018001000100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_901009_80018000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_901009_180018000000100,
     True.intro⟩

public theorem win_21009_2000200400002000 : Winning 29 0x21009 0x2000200400002000 :=
  nodePacked 29 1 false
    [(0x5ffd9bdbddddcff6, .force 21 25 (.fork 63 42 46)),
    (0x8002442002200000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_2000200420000000 : Winning 29 0x21009 0x2000200420000000 :=
  nodePacked 13 1 false
    [(0x6, .force 4 8 (.force 6 9 (.force 5 7 (.fork 15 10 14)))),
    (0xdfffdffbdffdcd90, .force 9 6 (.fork 1 2 5)),
    (0x20, .force 2 1 (.force 6 9 (.fork 14 10 15))),
    (0x240, .force 1 2 (.force 15 14 (.force 10 5 (.force 49 33 (.force 37 25 (.force 26 48 (.force 42 58 (.force 63 21 (.fork 47 31 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_2000440400000000 : Winning 29 0x21009 0x2000440400000000 :=
  nodePacked 38 1 false
    [(0xdf77bbbbddddeee6, .force 4 8 (.force 25 51 (.fork 21 29 55))),
    (0x80000020200110, .force 6 9 (.force 25 51 (.force 22 54 (.force 28 19 (.fork 60 41 44))))),
    (0x8000002000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_2004200000000004 : Winning 29 0x21009 0x2004200000000004 :=
  nodePacked 29 1 false
    [(0x5ffb9bfbddd9eff2, .force 21 25 (.fork 63 42 46)),
    (0x40000, .force 34 51 (.force 21 25 (.fork 63 42 46))),
    (0x2200000, .force 4 8 (.force 6 9 (.force 7 5 (.force 63 46 (.force 23 43 (.force 55 39 (.fork 51 34 59))))))),
    (0x8000440000000000, .force 25 21 (.fork 51 34 38))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_901009_180018000000100,
     True.intro⟩

public theorem win_21009_2008200000000004 : Winning 29 0x21009 0x2008200000000004 :=
  nodePacked 29 1 false
    [(0x5ff79bffddddeff2, .force 21 25 (.fork 63 42 46)),
    (0x8000400000200000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))))),
    (0x2000000, .force 4 8 (.force 6 9 (.force 7 5 (.force 63 46 (.force 23 43 (.force 55 39 (.fork 21 38 42))))))),
    (0x40000000000, .force 4 8 (.force 6 9 (.force 7 5 (.force 63 46 (.force 23 43 (.force 55 39 (.fork 21 25 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_4000000004210000 : Winning 29 0x21009 0x4000000004210000 :=
  nodePacked 31 1 false
    [(0x100200000cdb6, .force 6 9 (.force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.fork 22 54 60)))))),
    (0x40, .force 1 2 (.force 51 34 (.force 25 38 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))),
    (0x200, .force 51 34 (.force 19 35 (.force 23 27 (.force 25 38 (.force 28 22 (.force 63 43 (.fork 29 30 46))))))),
    (0xbffeffdf7bdc2000, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_4000000080210000 : Winning 29 0x21009 0x4000000080210000 :=
  nodePacked 26 1 false
    [(0x4006, .force 6 9 (.force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.fork 22 54 60)))))),
    (0xbff0bfb939dcaff0, .force 51 34 (.force 38 25 (.force 50 14 (.force 49 48 (.fork 1 2 33))))),
    (0xf404642000000, .force 4 8 (.force 2 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_4000000420000002 : Winning 29 0x21009 0x4000000420000002 :=
  nodePacked 48 2 false
    [(0xbffefff0dff0eff4, .force 16 32 (.fork 18 19 33)),
    (0x10000, .force 24 36 (.force 9 6 (.force 8 4 (.force 11 10 (.force 56 40 (.force 41 26 (.fork 60 22 52))))))),
    (0xa000c0000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 18 19 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000400100002 : Winning 29 0x21009 0x8000000400100002 :=
  nodePacked 25 2 false
    [(0x7f77ffbbddcdeee4, .force 4 8 (.force 21 29 (.fork 38 51 55))),
    (0x80000020200110, .force 9 6 (.force 41 57 (.force 22 60 (.force 51 38 (.fork 19 28 35))))),
    (0x8004000000000, .force 4 8 (.force 6 9 (.force 5 7 (.force 21 29 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000420000002 : Winning 29 0x21009 0x8000000420000002 :=
  nodePacked 48 2 false
    [(0x7ffefff0dff0eff4, .force 16 32 (.fork 18 19 33)),
    (0x10000, .force 9 6 (.force 24 36 (.force 8 4 (.force 56 40 (.force 11 10 (.force 41 26 (.fork 60 22 52))))))),
    (0xa000c0000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 18 19 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000004020000002 : Winning 29 0x21009 0x8000004020000002 :=
  nodePacked 48 2 false
    [(0x7ff6ffb1dff0eff4, .force 18 33 (.force 19 16 (.fork 51 34 35))),
    (0x8000e000d0000, .force 9 6 (.force 24 36 (.force 8 4 (.force 56 40 (.force 11 10 (.force 41 26 (.fork 60 22 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000100400000002 : Winning 29 0x21009 0x8000100400000002 :=
  nodePacked 25 2 false
    [(0x7f77efbbddddeee4, .force 4 8 (.force 21 29 (.fork 38 51 55))),
    (0x80000020200110, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.fork 51 35 38))))),
    (0x8004000000000, .force 4 8 (.force 6 9 (.force 5 7 (.force 21 29 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8008000020000002 : Winning 29 0x21009 0x8008000020000002 :=
  nodePacked 48 2 false
    [(0x7776fffcdff0eff4, .force 16 32 (.fork 18 19 33)),
    (0x200050000, .force 9 6 (.force 24 36 (.force 8 4 (.force 56 40 (.force 11 10 (.force 41 26 (.fork 60 22 52))))))),
    (0x80000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 18 33 (.fork 16 28 32)))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 18 33 (.fork 16 19 28))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_70000000024,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_e0000000024,
     True.intro⟩

public theorem win_21009_8021000000000800 : Winning 29 0x21009 0x8021000000000800 :=
  nodePacked 58 1 false
    [(0xe7f6, .force 51 34 (.force 25 38 (.force 19 35 (.force 22 28 (.force 21 29 (.force 20 23 (.fork 60 40 41))))))),
    (0x7bdefffffffd0000, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8021000000100000 : Winning 29 0x21009 0x8021000000100000 :=
  nodePacked 58 1 false
    [(0xe5b6, .force 51 34 (.force 25 38 (.force 19 35 (.force 22 28 (.force 9 6 (.fork 41 57 60)))))),
    (0x240, .force 2 1 (.force 8 4 (.force 51 34 (.force 25 38 (.force 42 59 (.force 22 62 (.fork 19 28 35))))))),
    (0x7bdeffffffed0800, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8021000020000000 : Winning 29 0x21009 0x8021000020000000 :=
  nodePacked 58 1 false
    [(0xe5b6, .force 51 34 (.force 25 38 (.force 19 35 (.force 22 28 (.force 9 6 (.fork 41 57 60)))))),
    (0x240, .force 8 4 (.force 2 1 (.force 51 34 (.force 25 38 (.force 42 59 (.force 22 62 (.fork 19 28 35))))))),
    (0x7bdeffffdffd0800, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8021100000000000 : Winning 29 0x21009 0x8021100000000000 :=
  nodePacked 58 1 false
    [(0xadb6, .force 9 6 (.force 51 34 (.force 25 38 (.force 19 35 (.force 41 57 (.fork 22 28 60)))))),
    (0x240, .force 8 4 (.force 2 1 (.force 51 34 (.force 25 38 (.force 42 59 (.force 22 62 (.fork 19 28 35))))))),
    (0x7bdeeffffffd4000, .force 8 4 (.force 9 6 (.force 10 11 (.force 1 2 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8088000020000000 : Winning 29 0x21009 0x8088000020000000 :=
  nodePacked 59 1 false
    [(0xa002, .force 9 6 (.force 8 4 (.force 25 42 (.force 41 57 (.force 11 10 (.force 26 56 (.fork 27 24 43))))))),
    (0x4, .force 8 4 (.force 25 42 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.force 57 41 (.force 56 58 (.force 33 49 (.force 48 18 (.fork 24 36 40))))))))))),
    (0x10, .force 9 6 (.force 1 2 (.force 5 13 (.force 10 15 (.force 33 49 (.force 48 18 (.force 24 36 (.force 16 32 (.force 20 28 (.force 40 60 (.fork 8 11 56))))))))))),
    (0x46e0, .force 8 4 (.force 1 2 (.force 33 49 (.force 48 18 (.force 24 36 (.force 16 32 (.force 20 28 (.fork 40 56 60)))))))),
    (0x100, .force 9 6 (.force 1 2 (.force 13 5 (.force 14 15 (.force 49 33 (.force 25 37 (.force 41 57 (.force 60 22 (.force 44 28 (.force 38 35 (.force 26 50 (.force 27 24 (.fork 11 43 56))))))))))))),
    (0x7777ffffdffd0800, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8401000000000800 : Winning 29 0x21009 0x8401000000000800 :=
  nodePacked 53 1 false
    [(0xe7f6, .force 51 34 (.force 25 38 (.force 21 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x7bdefffffffd0000, .force 4 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8401000000100000 : Winning 29 0x21009 0x8401000000100000 :=
  nodePacked 53 1 false
    [(0x6, .force 4 8 (.force 6 9 (.force 5 7 (.force 21 37 (.force 25 29 (.fork 51 34 38)))))),
    (0xcff0, .force 51 34 (.force 25 38 (.force 21 29 (.force 1 2 (.force 61 41 (.fork 49 33 57)))))),
    (0x7bdeffffffed2000, .force 4 8 (.force 6 9 (.force 5 7 (.force 2 1 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8401000020000000 : Winning 29 0x21009 0x8401000020000000 :=
  nodePacked 53 1 false
    [(0xadb6, .force 51 34 (.force 25 38 (.force 19 35 (.force 22 28 (.force 9 6 (.fork 41 57 60)))))),
    (0x240, .force 1 2 (.force 4 8 (.force 49 33 (.force 51 34 (.force 38 25 (.force 21 55 (.fork 61 41 57))))))),
    (0x7bdeffffdffd4000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8401100000000000 : Winning 29 0x21009 0x8401100000000000 :=
  nodePacked 53 1 false
    [(0x6, .force 4 8 (.force 6 9 (.force 5 7 (.force 21 37 (.force 25 29 (.fork 38 51 55)))))),
    (0xaff0, .force 51 34 (.force 25 38 (.force 21 29 (.force 1 2 (.force 49 33 (.fork 61 41 57)))))),
    (0x7bdeeffffffd4000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
