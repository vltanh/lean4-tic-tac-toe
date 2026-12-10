module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_201008009_100000e000400 : Winning 28 0x201008009 0x100000e000400 :=
  nodePacked 42 1 false
    [(0x5910000000000b86, .force 63 21 (.force 43 23 (.force 41 40 (.force 37 45 (.fork 47 31 32))))),
    (0xa6eed1ddf0bf7070, .force 2 1 (.force 7 11 (.force 22 62 (.force 37 52 (.fork 41 45 60))))),
    (0x400000, .force 1 2 (.force 11 7 (.force 21 63 (.force 41 61 (.force 40 43 (.force 60 20 (.fork 45 30 37))))))),
    (0x282000000000, .force 2 1 (.force 22 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x20000000000, .force 2 1 (.force 22 62 (.force 21 63 (.force 20 23 (.force 28 16 (.force 60 40 (.force 12 44 (.force 4 8 (.force 14 13 (.force 38 55 (.fork 6 9 54)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201008009_100000e000800 : Winning 28 0x201008009 0x100000e000800 :=
  nodePacked 41 1 false
    [(0xe7fcd5ddb0bf57f6, .force 45 37 (.fork 60 22 30)),
    (0x1002000040402000, .force 1 2 (.force 5 10 (.force 37 45 (.fork 21 53 61)))),
    (0x202000000000, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23)))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_203009001_1222020002000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_203009001_2001222000002000,
     True.intro⟩

public theorem win_201008009_1001004001002 : Winning 28 0x201008009 0x1001004001002 :=
  nodePacked 60 2 false
    [(0xeffeddcdbabb6ff4, .force 41 22 (.fork 45 30 37)),
    (0x222040440000, .force 40 20 (.force 8 56 (.force 11 7 (.fork 10 5 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202001009_24800040200 : Winning 28 0x202001009 0x24800040200 :=
  nodePacked 44 1 false
    [(0xeefeeca4eceaece6, .force 60 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56))))),
    (0x110, .force 1 2 (.force 28 60 (.force 17 49 (.force 21 29 (.force 22 19 (.force 23 20 (.fork 63 42 43))))))),
    (0x1101011111110000, .force 1 2 (.force 17 49 (.force 21 29 (.force 42 63 (.fork 8 4 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202001009_1024800000200 : Winning 28 0x202001009 0x1024800000200 :=
  nodePacked 44 1 false
    [(0x6, .force 8 4 (.force 28 60 (.force 22 19 (.force 42 59 (.force 21 63 (.force 20 23 (.force 16 24 (.force 29 17 (.fork 31 26 30))))))))),
    (0x800000000000110, .force 1 2 (.force 28 60 (.force 17 49 (.force 21 29 (.force 22 19 (.force 23 20 (.fork 63 42 43))))))),
    (0x77f0e9b5ddddece0, .force 1 2 (.force 17 49 (.force 8 4 (.force 21 29 (.fork 42 59 63))))),
    (0x800e000020020000, .force 28 60 (.force 8 4 (.force 22 19 (.force 42 59 (.fork 2 1 62))))),
    (0x40000200000, .force 4 8 (.force 1 2 (.force 60 28 (.force 49 17 (.force 13 37 (.force 15 14 (.force 45 30 (.force 29 61 (.fork 46 47 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202001808_1222000008000 : Winning 28 0x202001808 0x1222000008000 :=
  nodePacked 26 0 false
    [(0xe7fed0ddb0ff60b7, .force 9 6 (.force 27 24 (.force 59 43 (.fork 8 10 42)))),
    (0x50000000740, .force 27 24 (.force 43 59 (.force 23 63 (.force 51 38 (.fork 19 31 35))))),
    (0x800080009000000, .force 9 6 (.force 8 10 (.force 0 4 (.force 51 38 (.force 35 19 (.fork 34 17 32))))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001808_1222040008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001808_1001222000008000,
     True.intro⟩

public theorem win_202001808_1000222000008000 : Winning 28 0x202001808 0x1000222000008000 :=
  nodePacked 30 0 false
    [(0xe7fed00db0fb60b7, .force 48 18 (.force 9 6 (.force 24 36 (.force 27 26 (.force 59 43 (.fork 8 10 42)))))),
    (0x8000d0009000740, .force 48 18 (.force 51 38 (.force 35 19 (.force 49 50 (.force 17 1 (.fork 34 0 32)))))),
    (0xd000040000, .force 9 6 (.force 8 10 (.force 0 4 (.force 42 59 (.force 21 63 (.force 17 29 (.fork 1 2 49))))))),
    (0x4000000, .force 48 18 (.force 51 38 (.force 35 19 (.force 34 32 (.force 17 0 (.fork 49 1 50))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242001808_1001222000008000,
     True.intro⟩

public theorem win_202008009_100000d001000 : Winning 28 0x202008009 0x100000d001000 :=
  nodePacked 36 1 false
    [(0x2000000022006, .force 11 7 (.force 10 5 (.force 9 8 (.force 41 57 (.force 60 22 (.fork 45 30 37)))))),
    (0xfffcffcdf0fd49d0, .force 1 2 (.force 49 17 (.force 13 37 (.fork 5 9 10)))),
    (0x2000000620, .force 1 2 (.force 17 49 (.force 21 29 (.force 51 34 (.force 19 35 (.force 22 28 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008009_100100c001000 : Winning 28 0x202008009 0x100100c001000 :=
  nodePacked 24 1 false
    [(0x200c000022006, .force 11 7 (.force 10 5 (.force 9 8 (.force 41 57 (.force 60 22 (.fork 45 30 37)))))),
    (0xfffcff0df0fd49d0, .force 1 2 (.force 49 17 (.force 13 37 (.fork 5 9 10)))),
    (0x2000000620, .force 1 2 (.force 17 49 (.force 21 29 (.force 51 34 (.force 19 35 (.force 28 22 (.fork 16 18 20)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008009_8020000041002 : Winning 28 0x202008009 0x8020000041002 :=
  nodePacked 21 2 false
    [(0x7777b9fddddb4004, .force 10 5 (.force 11 7 (.force 42 63 (.fork 8 9 59)))),
    (0x880400020002ff0, .force 63 42 (.force 31 47 (.force 26 16 (.force 27 24 (.fork 23 19 43))))),
    (0x8000040000000000, .force 5 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008009_8024800001000 : Winning 28 0x202008009 0x8024800001000 :=
  nodePacked 44 1 false
    [(0x2000000022206, .force 48 18 (.force 16 32 (.force 10 5 (.force 26 37 (.force 42 58 (.fork 21 31 63)))))),
    (0xfff5ed05fdfd49d0, .force 1 2 (.force 49 17 (.force 13 37 (.fork 5 9 10)))),
    (0xb000000420, .force 1 2 (.force 17 49 (.force 21 29 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008009_8124000001000 : Winning 28 0x202008009 0x8124000001000 :=
  nodePacked 35 1 false
    [(0xeff6edb0edfa6ff6, .force 48 18 (.fork 32 16 34)),
    (0x1000500050000, .force 1 2 (.force 49 17 (.force 13 37 (.fork 5 9 10))))]
    [28, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_504001009_1842080008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_504001009_8001842000008000,
     True.intro⟩

public theorem win_202008009_9020000001002 : Winning 28 0x202008009 0x9020000001002 :=
  nodePacked 21 2 false
    [(0x7350b9eddcdf4004, .force 10 5 (.force 11 7 (.force 42 63 (.fork 8 9 59)))),
    (0xca0400000002ff0, .force 29 17 (.force 63 42 (.force 31 47 (.force 28 30 (.force 22 19 (.fork 23 20 43)))))),
    (0x8000040020000000, .force 5 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [24, 36, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202208009_9020001001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202208009_9021000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202208009_b020000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202208009_d020000001002,
     True.intro⟩

public theorem win_202008009_9020000001400 : Winning 28 0x202008009 0x9020000001400 :=
  nodePacked 63 1 false
    [(0x400010024020006, .force 43 23 (.force 11 7 (.force 59 27 (.fork 42 8 21)))),
    (0x7bf0f0edd8dd6bf0, .force 21 42 (.force 17 29 (.fork 1 2 49))),
    (0x40000200000, .force 1 2 (.force 49 17 (.force 37 13 (.force 7 11 (.force 31 47 (.force 22 52 (.force 19 28 (.fork 23 27 43)))))))),
    (0x80000000000, .force 1 2 (.force 49 17 (.force 37 13 (.force 47 31 (.fork 42 21 32)))))]
    [24, 36, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004601002_10124002000001,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004601002_10024802000001,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004601002_10024002000201,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004601002_210024002000001,
     True.intro⟩

public theorem win_202008009_9020001001000 : Winning 28 0x202008009 0x9020001001000 :=
  nodePacked 36 1 false
    [(0x22002, .force 7 11 (.force 5 10 (.force 4 6 (.force 52 20 (.force 37 22 (.force 38 39 (.fork 21 53 55))))))),
    (0x4, .force 10 5 (.force 11 7 (.force 8 9 (.force 42 59 (.force 63 21 (.force 43 23 (.force 47 31 (.force 37 32 (.fork 39 35 38))))))))),
    (0xfff0fdcdfcfd49d0, .force 1 2 (.force 49 17 (.force 13 37 (.fork 5 9 10)))),
    (0x620, .force 1 2 (.force 49 17 (.force 37 13 (.force 39 38 (.force 7 11 (.force 23 55 (.force 63 43 (.force 47 31 (.fork 42 21 32)))))))))]
    [37, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1200409001_1001006000040008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1200409001_1011004000040008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1200409001_1101004000040008,
     True.intro⟩

public theorem win_202008009_9021000001000 : Winning 28 0x202008009 0x9021000001000 :=
  nodePacked 24 1 false
    [(0xe000022006, .force 11 7 (.force 27 26 (.force 59 43 (.force 10 5 (.fork 8 9 42))))),
    (0xfff0fd0dfcfd49d0, .force 1 2 (.force 49 17 (.force 13 37 (.fork 5 9 10)))),
    (0x620, .force 1 2 (.force 11 7 (.force 27 26 (.force 59 43 (.force 42 8 (.force 21 63 (.fork 17 29 49)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_203008009_b021000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_203008009_d021000001000,
     True.intro⟩

public theorem win_202008009_9022000001000 : Winning 28 0x202008009 0x9022000001000 :=
  nodePacked 24 1 false
    [(0x7050f9ddf0df6056, .force 10 5 (.force 26 27 (.force 42 58 (.force 8 59 (.fork 11 7 9))))),
    (0x380000000000620, .force 1 2 (.force 11 7 (.force 27 26 (.force 59 43 (.force 42 8 (.force 21 63 (.fork 17 29 49))))))),
    (0x800000000000980, .force 2 1 (.force 10 5 (.force 6 14 (.force 26 27 (.force 42 58 (.force 22 62 (.force 28 19 (.force 16 20 (.fork 21 31 63))))))))),
    (0x8020000000200000, .force 1 2 (.force 11 7 (.force 27 26 (.force 59 43 (.force 8 42 (.force 40 56 (.fork 10 5 9))))))),
    (0x400000004000000, .force 10 5 (.force 11 7 (.force 8 9 (.force 40 56 (.force 59 42 (.force 43 27 (.force 60 20 (.force 30 45 (.force 63 23 (.force 62 61 (.force 14 46 (.fork 2 1 6)))))))))))),
    (0x40000000000, .force 10 5 (.force 11 7 (.force 8 9 (.force 27 26 (.force 40 56 (.force 43 59 (.force 60 20 (.force 30 45 (.force 63 23 (.force 47 31 (.force 62 61 (.force 14 46 (.fork 2 1 6)))))))))))))]
    [27, 49, 50] (by decide +kernel)
    ⟨moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20300800b_9022008001004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_203008009_b022000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_203008009_d022000001000,
     True.intro⟩

public theorem win_202008009_b020000001000 : Winning 28 0x202008009 0xb020000001000 :=
  nodePacked 50 1 false
    [(0x4000000000400004, .force 11 7 (.force 10 5 (.force 8 9 (.force 42 59 (.force 63 21 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 26 24 58))))))))),
    (0x10, .force 10 5 (.force 2 1 (.force 18 34 (.force 14 6 (.force 7 11 (.force 26 38 (.force 42 58 (.fork 22 30 62)))))))),
    (0x9ac0000000000900, .force 10 5 (.force 2 1 (.force 18 34 (.force 14 6 (.force 26 38 (.force 22 30 (.fork 42 58 62))))))),
    (0x2000, .force 11 7 (.force 1 2 (.force 10 5 (.force 8 9 (.force 42 59 (.force 63 21 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 26 24 58)))))))))),
    (0x2130f9edf8bf4000, .force 11 7 (.force 10 5 (.force 8 9 (.force 42 59 (.force 58 26 (.force 62 54 (.fork 2 1 22))))))),
    (0x400000004000000, .force 11 7 (.force 10 5 (.force 8 9 (.force 42 59 (.force 63 21 (.force 31 47 (.force 23 43 (.force 19 27 (.force 22 28 (.fork 2 1 62))))))))))]
    [1, 5, 6, 7, 9, 10, 24, 36, 42] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008611000_4007100001,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008611000_10004007000001,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008611000_80004007000001,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008611000_20004007000001,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008611000_4007000011,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008611000_4007000081,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008611000_4007004001,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008611000_4004007000001,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008611000_4007000009,
     True.intro⟩

public theorem win_202008009_d020000001000 : Winning 28 0x202008009 0xd020000001000 :=
  nodePacked 49 1 false
    [(0x20006, .force 37 13 (.force 5 10 (.force 21 53 (.force 7 11 (.force 63 42 (.force 22 52 (.fork 23 20 43))))))),
    (0xfff0fdedfcfd6ff0, .fork 1 2 17)]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000601202_200124002000001,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000601202_200024802000001,
     True.intro⟩

public theorem win_202008048_222000000201 : Winning 28 0x202008048 0x222000000201 :=
  nodePacked 51 1 false
    [(0xffb7cd95edb76db6, .force 19 35 (.force 22 28 (.fork 38 12 54))),
    (0x4000401000, .force 7 11 (.force 39 27 (.force 35 19 (.force 23 55 (.fork 43 47 63))))),
    (0x40100810080000, .force 27 39 (.force 24 26 (.force 48 18 (.fork 12 36 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008048_222000000204 : Winning 28 0x202008048 0x222000000204 :=
  nodePacked 51 0 false
    [(0xffb7dd95edb76db3, .force 19 35 (.force 38 12 (.fork 22 28 54))),
    (0x4000401000, .force 35 19 (.force 34 32 (.force 17 0 (.force 48 18 (.fork 49 1 50))))),
    (0x40000810080000, .force 27 39 (.force 24 26 (.force 48 18 (.fork 12 36 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008048_222000000210 : Winning 28 0x202008048 0x222000000210 :=
  nodePacked 51 0 false
    [(0xffb7cd95edb76da7, .force 19 35 (.force 22 28 (.fork 38 12 54))),
    (0x4000401000, .force 39 27 (.force 35 19 (.force 43 47 (.force 23 63 (.fork 7 11 55))))),
    (0x40100810080000, .force 27 39 (.force 24 26 (.force 48 18 (.fork 12 36 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008048_222000000220 : Winning 28 0x202008048 0x222000000220 :=
  nodePacked 1 0 false
    [(0xff90dd91ed906d91, .force 48 18 (.force 49 17 (.force 51 50 (.force 38 12 (.force 19 35 (.fork 22 28 54)))))),
    (0x400000004, .force 17 49 (.force 18 48 (.force 19 16 (.force 22 28 (.force 38 54 (.fork 51 12 35)))))),
    (0x8004000001000, .force 0 2 (.force 17 49 (.force 21 29 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47))))))),
    (0x450008104d0000, .force 0 2 (.force 17 49 (.force 21 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))),
    (0x2000000020000, .force 2 0 (.force 14 10 (.force 12 13 (.force 18 48 (.force 34 50 (.force 51 38 (.fork 35 19 32)))))))]
    [21, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20200804a_222000200220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20200804a_20222000000220,
     True.intro⟩

public theorem win_202008048_222000000280 : Winning 28 0x202008048 0x222000000280 :=
  nodePacked 22 0 false
    [(0xffb7dd95edb76d37, .force 19 28 (.force 38 54 (.fork 51 12 35))),
    (0x48004000001000, .force 18 48 (.force 19 28 (.force 16 17 (.force 26 30 (.force 31 21 (.fork 27 23 24)))))),
    (0x810080000, .force 18 48 (.force 26 30 (.force 27 24 (.force 38 54 (.fork 51 12 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008048_222000000300 : Winning 28 0x202008048 0x222000000300 :=
  nodePacked 10 0 false
    [(0x1, .force 48 18 (.force 14 2 (.force 12 13 (.force 24 36 (.force 38 51 (.fork 26 27 50)))))),
    (0xffffddddfdff6006, .force 5 0 (.fork 7 4 11)),
    (0x1890, .force 2 14 (.force 18 48 (.force 34 50 (.force 35 32 (.force 51 19 (.fork 0 1 5)))))),
    (0x20, .force 2 14 (.force 18 48 (.force 34 50 (.force 35 32 (.force 51 19 (.fork 0 1 17))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008048_222000000600 : Winning 28 0x202008048 0x222000000600 :=
  nodePacked 38 0 false
    [(0xffb7dd95edb76137, .force 11 7 (.force 22 54 (.force 19 28 (.fork 51 12 35)))),
    (0x40000810480080, .force 12 51 (.force 48 18 (.force 24 36 (.force 26 27 (.fork 14 13 50))))),
    (0x8000000001000, .force 22 54 (.force 19 28 (.force 18 48 (.force 16 17 (.force 26 30 (.force 31 21 (.fork 27 23 24)))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2004021401_22200070,
     True.intro⟩

public theorem win_202008048_222000000a00 : Winning 28 0x202008048 0x222000000a00 :=
  nodePacked 38 0 false
    [(0xfeb7dd95e9b760b7, .force 22 54 (.force 19 28 (.fork 51 12 35))),
    (0x8000000001000, .force 18 48 (.force 22 54 (.force 19 28 (.force 16 17 (.force 26 30 (.force 31 21 (.fork 27 23 24))))))),
    (0x40000810480000, .force 12 51 (.force 48 18 (.force 24 36 (.force 26 27 (.fork 14 13 50)))))]
    [8, 10, 26, 56] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2004021401_222000b0,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2004021401_22200070,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2004021401_4022200030,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2004021401_80000022200030,
     True.intro⟩

public theorem win_202008048_222000001200 : Winning 28 0x202008048 0x222000001200 :=
  nodePacked 0 1 false
    [(0xffffddddfdff6006, .force 5 10 (.fork 7 4 11)),
    (0xdb0, .force 1 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008048_222000002200 : Winning 28 0x202008048 0x222000002200 :=
  nodePacked 5 0 false
    [(0xdfffddddddff5507, .fork 7 4 11),
    (0x90, .force 18 48 (.force 0 10 (.force 1 2 (.force 17 49 (.force 51 34 (.fork 19 16 35)))))),
    (0x800, .force 4 7 (.force 0 10 (.force 8 12 (.force 1 2 (.force 17 49 (.force 42 59 (.fork 21 29 63)))))))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202008068_222020002200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202008068_2000222000002200,
     True.intro⟩

public theorem win_202008048_222000004200 : Winning 28 0x202008048 0x222000004200 :=
  nodePacked 0 1 false
    [(0xffffddddfdff3006, .force 5 10 (.fork 7 4 11)),
    (0xdb0, .force 1 2 (.force 17 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008048_222004000200 : Winning 28 0x202008048 0x222004000200 :=
  nodePacked 38 0 false
    [(0xfeb7dd95e9b765b7, .force 22 54 (.force 19 28 (.fork 51 12 35))),
    (0x8000000001000, .force 18 48 (.force 22 54 (.force 19 28 (.force 17 16 (.force 21 29 (.force 4 55 (.fork 7 5 11))))))),
    (0x40000810480000, .force 12 51 (.force 14 13 (.force 10 2 (.force 5 0 (.fork 7 4 11))))),
    (0x100000000000000, .force 11 7 (.force 22 54 (.force 19 28 (.fork 51 12 35))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2004021401_4022200030,
     True.intro⟩

public theorem win_202008048_222020000200 : Winning 28 0x202008048 0x222020000200 :=
  nodePacked 5 0 false
    [(0xdfffddddddff5507, .fork 7 4 11),
    (0x90, .force 0 10 (.force 1 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))))),
    (0x800, .force 4 7 (.force 0 10 (.force 8 12 (.force 1 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))))))]
    [13, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202008068_222020002200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202008068_2000222020000200,
     True.intro⟩

public theorem win_202008048_226000000200 : Winning 28 0x202008048 0x226000000200 :=
  nodePacked 39 0 false
    [(0x77e74515753f7537, .force 11 7 (.force 27 51 (.force 43 59 (.force 63 23 (.fork 47 31 35))))),
    (0x8810880080c00880, .force 48 18 (.force 51 27 (.force 49 50 (.force 17 1 (.force 34 0 (.fork 35 19 32)))))),
    (0x8000000, .force 7 11 (.force 48 18 (.force 23 55 (.force 43 63 (.force 35 47 (.force 32 34 (.force 0 16 (.fork 5 4 10)))))))),
    (0x8000000000000, .force 7 11 (.force 23 55 (.force 63 43 (.force 31 47 (.force 27 19 (.force 26 24 (.force 5 4 (.force 21 16 (.fork 0 10 42)))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_204800029_2000740080,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_204800029_10002000740000,
     True.intro⟩

public theorem win_202008048_8222000000200 : Winning 28 0x202008048 0x8222000000200 :=
  nodePacked 0 1 false
    [(0xfff7ddddfdff7006, .force 5 10 (.fork 7 4 11)),
    (0xdb0, .force 1 2 (.force 17 49 (.force 21 29 (.force 48 18 (.force 32 16 (.force 63 42 (.force 43 23 (.force 47 31 (.fork 35 34 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008048_100222000000200 : Winning 28 0x202008048 0x100222000000200 :=
  nodePacked 26 0 false
    [(0xeca0dd9db9bb0db7, .force 18 48 (.force 22 30 (.force 38 54 (.force 12 51 (.fork 14 13 50))))),
    (0x1257004040447000, .force 7 11 (.force 27 24 (.force 39 51 (.force 23 55 (.force 63 43 (.fork 31 19 47)))))),
    (0x8000000000000, .force 27 24 (.force 18 48 (.force 22 30 (.force 19 28 (.force 31 23 (.fork 16 17 21))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008048_2000222000000200 : Winning 28 0x202008048 0x2000222000000200 :=
  nodePacked 5 0 false
    [(0xdfffdddddddf5505, .fork 7 4 11),
    (0x90, .force 0 10 (.force 1 2 (.force 17 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))),
    (0x800, .force 4 7 (.force 0 10 (.force 8 12 (.force 1 2 (.force 17 49 (.force 42 59 (.fork 21 29 63)))))))]
    [1, 13, 21, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202008068_2000222000000202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202008068_2000222000002200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202008068_2000222000200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202008068_2000222020000200,
     True.intro⟩

public theorem win_202008201_1000004440008 : Winning 28 0x202008201 0x1000004440008 :=
  nodePacked 30 1 false
    [(0xedfeddddb9bb7df6, .force 41 57 (.fork 45 37 60)),
    (0x1000202000000000, .force 41 57 (.force 5 10 (.force 1 13 (.force 17 49 (.fork 21 29 61))))),
    (0x200020000000000, .force 60 45 (.force 5 10 (.force 1 13 (.force 17 49 (.force 29 21 (.force 51 34 (.force 12 38 (.fork 28 31 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008201_1000044040008 : Winning 28 0x202008201 0x1000044040008 :=
  nodePacked 22 1 false
    [(0x400040000002002, .force 28 19 (.force 10 5 (.force 8 11 (.force 12 4 (.force 44 60 (.force 41 57 (.fork 38 35 51))))))),
    (0xf9fcd9ddb9bb59d4, .force 5 10 (.force 13 1 (.force 41 57 (.fork 37 45 49)))),
    (0x420, .force 28 19 (.force 41 57 (.force 37 45 (.force 13 49 (.force 12 14 (.force 44 60 (.fork 38 35 51))))))),
    (0x202222000000000, .force 5 10 (.force 13 1 (.force 12 14 (.force 4 8 (.force 6 7 (.fork 38 51 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008201_1002000040028 : Winning 28 0x202008201 0x1002000040028 :=
  nodePacked 21 1 false
    [(0x2202020000000002, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0xddfcfdddddd97dd4, .force 17 29 (.force 41 57 (.fork 1 49 61))),
    (0x20020000, .force 41 57 (.force 42 63 (.force 8 59 (.force 11 10 (.force 56 26 (.fork 40 24 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008201_1002000040408 : Winning 28 0x202008201 0x1002000040408 :=
  nodePacked 21 1 false
    [(0x2202020000000002, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xddfcfdddddd979f4, .force 17 29 (.force 41 57 (.fork 1 49 61))),
    (0x20020000, .force 41 57 (.force 1 61 (.force 13 5 (.force 12 14 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008201_1020000040028 : Winning 28 0x202008201 0x1020000040028 :=
  nodePacked 21 1 false
    [(0x2004400007002, .force 29 17 (.force 63 42 (.force 31 47 (.force 16 26 (.force 28 30 (.force 22 19 (.fork 20 23 24))))))),
    (0xeff4fd99dd990dd4, .force 17 29 (.force 49 1 (.force 13 37 (.force 12 14 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 27 39 (.force 10 11 (.fork 26 24 58))))))),
    (0x8002000000000, .force 29 17 (.force 63 42 (.force 46 12 (.force 47 31 (.force 45 44 (.force 60 30 (.fork 61 13 62)))))))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202208201_1020000440028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202208201_1001020000040028,
     True.intro⟩

public theorem win_202008201_1020000040408 : Winning 28 0x202008201 0x1020000040408 :=
  nodePacked 42 1 false
    [(0x2002000006066, .force 21 63 (.force 8 59 (.force 17 29 (.force 12 4 (.fork 51 34 38))))),
    (0x1010, .force 63 21 (.force 47 31 (.force 32 37 (.force 34 35 (.force 51 17 (.fork 59 8 55)))))),
    (0xe7fcf9ddfdb90880, .force 8 59 (.force 12 4 (.force 13 14 (.force 49 37 (.fork 1 5 17))))),
    (0x800000000020100, .force 63 21 (.force 47 31 (.force 37 32 (.force 13 49 (.force 12 14 (.force 46 29 (.fork 38 34 51)))))))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2000411018_8000000084200081,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2000411018_40084200081,
     True.intro⟩

public theorem win_202008201_1020000440008 : Winning 28 0x202008201 0x1020000440008 :=
  nodePacked 60 1 false
    [(0xe2fef0fdb00b70d6, .force 40 20 (.force 10 5 (.force 8 11 (.force 24 56 (.force 26 27 (.fork 42 58 59)))))),
    (0x9000d0009900900, .force 5 10 (.force 13 1 (.force 37 49 (.force 21 53 (.force 29 17 (.fork 45 30 61)))))),
    (0x200000, .force 10 5 (.force 8 11 (.force 42 59 (.force 26 58 (.force 27 24 (.force 51 39 (.fork 12 4 38))))))),
    (0x400000004000000, .force 30 45 (.force 5 10 (.force 13 1 (.force 49 37 (.force 12 14 (.force 28 44 (.force 29 31 (.force 21 17 (.fork 63 42 46)))))))))]
    [5, 10, 30] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2002400803_1100020004002008,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2002400803_1102020004000008,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2002400803_1110020004000008,
     True.intro⟩

public theorem win_202008201_111000000040008 : Winning 28 0x202008201 0x111000000040008 :=
  nodePacked 60 1 false
    [(0xe0eeddddbdfb7df6, .force 41 57 (.fork 45 30 37)),
    (0xe00222040000000, .force 5 10 (.force 13 1 (.force 40 20 (.force 12 14 (.force 28 44 (.force 4 8 (.force 22 19 (.force 6 7 (.fork 38 51 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008201_1001020000040008 : Winning 28 0x202008201 0x1001020000040008 :=
  nodePacked 22 1 false
    [(0x2048004000200002, .force 10 5 (.force 8 11 (.force 12 4 (.force 14 13 (.force 42 59 (.fork 2 6 62)))))),
    (0x60c4, .force 10 5 (.force 8 11 (.force 42 59 (.force 26 58 (.force 27 24 (.force 51 39 (.fork 12 4 38))))))),
    (0x1110, .force 5 10 (.force 1 13 (.force 17 49 (.force 21 29 (.force 23 20 (.force 51 34 (.force 27 39 (.fork 19 28 31)))))))),
    (0xcea6fdbdfd9b0800, .force 5 10 (.force 13 1 (.force 12 14 (.force 4 8 (.force 6 7 (.fork 38 51 54))))))]
    [5, 10, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202408201_1001020000040028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202408201_1001020000040408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202408201_1011020000040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202408201_1101020000040008,
     True.intro⟩

public theorem win_202008201_1011000000040008 : Winning 28 0x202008201 0x1011000000040008 :=
  nodePacked 56 1 false
    [(0xeceefdfdf9bb70d6, .force 10 5 (.force 11 8 (.fork 41 26 57))),
    (0x4400d20, .force 41 57 (.force 37 45 (.force 49 13 (.force 17 1 (.force 51 34 (.force 38 12 (.fork 39 27 36))))))),
    (0x200000000000000, .force 10 5 (.force 8 11 (.force 42 59 (.force 24 40 (.fork 26 27 58)))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2000411410_400040084200001,
     True.intro⟩

public theorem win_202008201_1101000000040008 : Winning 28 0x202008201 0x1101000000040008 :=
  nodePacked 52 1 false
    [(0x202202000002002, .force 10 5 (.force 8 11 (.force 12 4 (.force 51 38 (.force 17 34 (.force 21 29 (.fork 42 59 63))))))),
    (0xece0ddddfdbb59d4, .force 5 10 (.force 13 1 (.force 37 49 (.fork 41 45 57)))),
    (0x400420, .force 41 57 (.force 37 45 (.force 49 13 (.force 17 1 (.force 51 34 (.force 39 27 (.fork 38 12 36))))))),
    (0xc000000000000, .force 10 5 (.force 8 11 (.force 42 59 (.force 63 21 (.force 47 31 (.force 37 32 (.fork 41 45 57)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2008404011_4004007001000,
     True.intro⟩

public theorem win_202008801_100000404000a : Winning 28 0x202008801 0x100000404000a :=
  nodePacked 51 2 false
    [(0xfff2ffbdb9bb00c4, .force 10 5 (.force 12 38 (.fork 8 4 9))),
    (0x4004000007630, .force 27 39 (.force 59 43 (.force 42 8 (.fork 63 21 55)))),
    (0x100, .force 17 34 (.force 27 39 (.force 21 29 (.force 59 43 (.fork 63 42 55)))))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002410028_8000000084228000,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002410028_800084228000,
     True.intro⟩

public theorem win_202008801_1000004040028 : Winning 28 0x202008801 0x1000004040028 :=
  nodePacked 21 1 false
    [(0x2006000007002, .force 17 29 (.force 51 34 (.force 27 39 (.force 59 43 (.fork 63 42 55))))),
    (0xfff0ff99999907d4, .force 17 29 (.force 49 1 (.force 13 37 (.force 12 14 (.fork 51 34 38))))),
    (0x4000020020000, .force 42 63 (.force 8 59 (.force 9 10 (.force 12 4 (.force 41 57 (.force 37 45 (.fork 13 14 49))))))),
    (0x8000400000000, .force 17 29 (.force 42 63 (.force 49 1 (.force 13 37 (.force 12 14 (.fork 8 4 59))))))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202208801_1000004440028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202208801_1000044040028,
     True.intro⟩

public theorem win_202008801_1000004040108 : Winning 28 0x202008801 0x1000004040108 :=
  nodePacked 51 1 false
    [(0x6006000007006, .force 27 39 (.force 59 43 (.force 63 55 (.force 21 42 (.fork 17 29 34))))),
    (0xfff0ff99b9b906f0, .force 17 34 (.force 49 1 (.force 13 37 (.fork 12 14 38)))),
    (0x400020000, .force 12 38 (.force 14 13 (.force 27 39 (.force 59 43 (.force 63 55 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60)))))))))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002410028_8000000084208200,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002410028_800084208200,
     True.intro⟩

public theorem win_202008801_1000004040208 : Winning 28 0x202008801 0x1000004040208 :=
  nodePacked 12 1 false
    [(0x6002400026002, .force 8 4 (.force 59 42 (.force 27 43 (.fork 51 38 39)))),
    (0xfff0ff99b9b905f4, .force 13 14 (.force 49 37 (.force 17 1 (.fork 51 34 38)))),
    (0x4000000000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 49 1 (.fork 13 14 37)))))),
    (0x8000000000000, .force 13 14 (.force 49 37 (.force 17 1 (.force 21 29 (.force 10 5 (.force 8 4 (.fork 42 59 63)))))))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202009801_1000004440208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202009801_1000044040208,
     True.intro⟩

public theorem win_202008801_1000004040408 : Winning 28 0x202008801 0x1000004040408 :=
  nodePacked 42 1 false
    [(0x7776f37d319a72f6, .force 63 21 (.force 59 8 (.force 27 43 (.fork 51 39 55)))),
    (0x800000000000100, .force 21 63 (.force 17 29 (.force 49 1 (.force 51 34 (.force 13 37 (.fork 12 14 38)))))),
    (0x8080088088210000, .force 8 59 (.force 12 4 (.force 13 14 (.force 49 37 (.force 17 1 (.fork 51 34 38)))))),
    (0x8000000000000, .force 59 8 (.force 43 27 (.force 41 40 (.force 63 21 (.force 37 45 (.fork 47 31 32))))))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2000411028_8000000084208080,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2000411028_800084208080,
     True.intro⟩

public theorem win_202008801_1000004042008 : Winning 28 0x202008801 0x1000004042008 :=
  nodePacked 51 1 false
    [(0x4004000005632, .force 27 39 (.force 59 43 (.force 42 8 (.fork 63 21 55)))),
    (0xfff2ffbdb9bb00c4, .force 10 5 (.force 12 38 (.fork 8 4 9))),
    (0x100, .force 27 39 (.force 59 43 (.force 17 34 (.force 63 55 (.fork 21 29 42)))))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002410028_8000000284208000,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002410028_800284208000,
     True.intro⟩

public theorem win_202008801_1000004440008 : Winning 28 0x202008801 0x1000004440008 :=
  nodePacked 30 1 false
    [(0xedfeddddb9bb70d6, .force 10 5 (.force 9 8 (.force 41 57 (.fork 45 37 60)))),
    (0x20, .force 45 60 (.force 41 37 (.force 9 57 (.force 8 10 (.force 42 59 (.force 21 63 (.force 61 1 (.fork 29 13 17)))))))),
    (0x100, .force 5 10 (.force 45 60 (.force 41 37 (.force 9 57 (.force 1 13 (.force 17 49 (.fork 21 29 61))))))),
    (0x200202000000000, .force 10 5 (.force 8 9 (.force 12 4 (.force 59 42 (.force 27 43 (.fork 51 38 39)))))),
    (0x20000000000, .force 60 45 (.force 10 5 (.force 8 9 (.force 12 4 (.force 51 38 (.force 27 39 (.fork 59 42 43)))))))]
    [9, 10, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242008801_1000004440208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242008801_1000004440408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242008801_1001000004440008,
     True.intro⟩

public theorem win_202008801_1000044040008 : Winning 28 0x202008801 0x1000044040008 :=
  nodePacked 22 1 false
    [(0x8000400000000d6, .force 10 5 (.force 9 8 (.force 28 19 (.force 41 57 (.force 37 45 (.force 13 49 (.force 12 14 (.force 44 60 (.fork 38 35 51))))))))),
    (0x4000000000005000, .force 10 5 (.force 9 8 (.force 41 57 (.force 37 45 (.force 7 52 (.force 49 13 (.force 17 1 (.force 51 34 (.force 39 27 (.force 23 55 (.fork 21 20 29))))))))))),
    (0xb7fefbfdb9bb0000, .force 10 5 (.force 8 9 (.force 12 4 (.force 42 59 (.force 2 62 (.fork 14 6 13))))))]
    [5, 8, 9, 10, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202408801_1000044040028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202408801_1000044040108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202408801_1000044040208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202408801_1000044040408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202408801_1000044042008,
     True.intro⟩

public theorem win_202009008_20020220002 : Winning 28 0x202009008 0x20020220002 :=
  nodePacked 61 0 false
    [(0xdffefdcdd0d06ff5, .force 48 18 (.force 24 36 (.fork 26 27 37))),
    (0x10020000d0000, .force 7 11 (.force 6 9 (.force 5 4 (.force 14 13 (.fork 10 0 2))))),
    (0x100d000000, .force 13 14 (.force 49 37 (.force 48 18 (.fork 51 38 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009008_2000020020220000 : Winning 28 0x202009008 0x2000020020220000 :=
  nodePacked 1 0 false
    [(0xdffffdfddddd0d95, .force 13 14 (.fork 9 5 6)),
    (0x4260, .force 48 18 (.force 24 36 (.fork 26 27 37)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20200900a_2000020020222000,
     True.intro⟩

public theorem win_202200009_1020000000222 : Winning 28 0x202200009 0x1020000000222 :=
  nodePacked 13 2 false
    [(0x7776b0b9ddddcdc4, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x88804d0000001010, .force 17 29 (.force 51 34 (.force 19 35 (.force 16 18 (.force 22 28 (.force 23 20 (.fork 31 26 27))))))),
    (0x4420020000, .force 37 49 (.force 42 63 (.force 8 59 (.force 12 4 (.force 15 14 (.force 7 11 (.force 22 52 (.force 20 23 (.force 28 19 (.fork 60 40 44)))))))))),
    (0x8000000000000, .force 29 17 (.force 45 61 (.force 63 42 (.force 12 46 (.force 15 14 (.force 30 60 (.fork 31 28 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202200009_1020000002202 : Winning 28 0x202200009 0x1020000002202 :=
  nodePacked 5 2 false
    [(0x7f70b0bdddddccc4, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xe404020021110, .force 15 10 (.force 11 7 (.force 63 42 (.force 31 47 (.force 43 23 (.force 27 59 (.fork 26 16 24))))))),
    (0x80800d0000000000, .force 17 29 (.force 51 34 (.force 19 35 (.force 16 18 (.force 22 28 (.force 23 20 (.fork 31 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202200009_1024000000202 : Winning 28 0x202200009 0x1024000000202 :=
  nodePacked 5 2 false
    [(0x7256e1b5f1df6004, .force 15 10 (.force 42 63 (.force 7 11 (.force 8 59 (.fork 4 6 12))))),
    (0x8da00800000000d0, .force 15 10 (.force 17 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 16 31 (.fork 19 18 35))))))),
    (0x4001100, .force 15 10 (.force 11 7 (.force 17 29 (.force 51 34 (.force 27 39 (.force 43 59 (.fork 63 23 42))))))),
    (0x8c00, .force 29 17 (.force 37 53 (.force 13 49 (.force 61 45 (.force 63 42 (.force 46 12 (.force 62 60 (.force 30 14 (.force 28 31 (.force 22 19 (.fork 23 20 43))))))))))),
    (0x40008000000, .force 15 10 (.force 17 29 (.force 37 53 (.force 13 49 (.force 12 14 (.force 7 11 (.force 8 4 (.force 22 52 (.force 19 28 (.fork 51 34 35)))))))))),
    (0x8000000000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 31 47 (.force 26 16 (.force 27 24 (.fork 23 19 43)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202200029_1024800000202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202200029_1124000000202,
     True.intro⟩

public theorem win_202200009_1024800000200 : Winning 28 0x202200009 0x1024800000200 :=
  nodePacked 44 1 false
    [(0x6, .force 42 63 (.force 8 59 (.force 12 4 (.force 28 60 (.force 22 19 (.force 20 23 (.force 16 24 (.force 29 17 (.fork 31 26 30))))))))),
    (0xfffcedb5ddddfdf0, .force 1 2 (.fork 17 29 49)),
    (0x2000020020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 28 60 (.force 22 19 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202200009_1124000000200 : Winning 28 0x202200009 0x1124000000200 :=
  nodePacked 35 1 false
    [(0x11500020006, .force 19 51 (.force 22 28 (.force 23 20 (.fork 63 42 43)))),
    (0xfffceca0ddddfdf0, .force 1 2 (.force 34 32 (.fork 17 29 49))),
    (0x20000000, .force 1 2 (.force 34 32 (.fork 17 49 51))),
    (0x2000000000000, .force 1 2 (.force 34 32 (.fork 17 29 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202200009_8020008048000 : Winning 28 0x202200009 0x8020008048000 :=
  nodePacked 39 1 false
    [(0x6, .force 29 17 (.force 63 42 (.force 12 46 (.force 6 9 (.force 4 8 (.force 5 7 (.force 38 55 (.fork 37 36 53)))))))),
    (0xfff5fd7dd5d97ff0, .force 17 29 (.fork 1 2 49)),
    (0x2000020020000, .force 42 63 (.force 2 1 (.force 22 62 (.force 23 20 (.force 8 59 (.force 55 7 (.fork 4 12 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202200009_8028000048000 : Winning 28 0x202200009 0x8028000048000 :=
  nodePacked 27 1 false
    [(0x2000020000006, .force 26 24 (.force 31 16 (.force 63 42 (.fork 23 19 43)))),
    (0xfff5fd7dd5d97ff0, .force 17 29 (.fork 1 2 49)),
    (0x20000, .force 2 1 (.force 42 63 (.force 22 62 (.force 19 28 (.fork 23 20 31)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
