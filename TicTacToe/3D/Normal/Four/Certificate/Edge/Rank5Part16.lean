module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_209028_8000002800000201 : Winning 28 0x209028 0x8000002800000201 :=
  nodePacked 38 1 false
    [(0x7f7fff97ffdf6006, .force 7 11 (.fork 4 6 55)),
    (0xdd0, .force 25 51 (.force 17 29 (.force 14 13 (.force 26 50 (.force 24 27 (.force 16 31 (.force 28 20 (.fork 19 18 22)))))))),
    (0x80000000000000, .force 7 11 (.force 6 4 (.force 22 54 (.force 60 41 (.force 28 44 (.fork 25 19 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_8000004000400201 : Winning 28 0x209028 0x8000004000400201 :=
  nodePacked 26 1 false
    [(0x7f9eff9ffb9f6d96, .fork 37 48 53),
    (0x1000000000000, .force 11 7 (.force 13 14 (.force 41 56 (.force 61 1 (.force 45 29 (.fork 37 33 53)))))),
    (0x20000000000000, .force 11 7 (.force 13 14 (.force 41 56 (.force 61 1 (.force 45 29 (.fork 37 33 48))))))]
    [6, 37, 54] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408209_8002000201420,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408209_8022000201400,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408209_28002000201400,
     True.intro⟩

public theorem win_209028_8000040004000401 : Winning 28 0x209028 0x8000040004000401 :=
  nodePacked 58 1 false
    [(0x8ef88ef88cf6006, .force 6 9 (.fork 7 4 11)),
    (0x7310731073100990, .force 9 6 (.fork 13 1 14)),
    (0x200, .force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.force 38 51 (.force 36 39 (.force 48 24 (.force 33 18 (.force 41 45 (.force 44 35 (.fork 60 22 28))))))))))),
    (0x40, .force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 41 60 (.force 33 45 (.force 48 18 (.force 36 24 (.force 38 39 (.force 35 44 (.fork 51 25 19)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_8000040100010001 : Winning 28 0x209028 0x8000040100010001 :=
  nodePacked 48 1 false
    [(0x7fdefbdefbde6fd6, .fork 37 26 53),
    (0x20000004000000, .force 13 14 (.fork 9 1 6))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2006410001_8021040000200020,
     True.intro⟩

public theorem win_209028_8001000100000041 : Winning 28 0x209028 0x8001000100000041 :=
  nodePacked 16 1 false
    [(0x2100020000000e86, .force 14 13 (.force 26 31 (.force 38 50 (.force 51 25 (.force 39 27 (.fork 37 36 53)))))),
    (0x5adefdfe7bde0110, .force 11 7 (.force 13 14 (.force 1 9 (.force 26 31 (.fork 41 56 61))))),
    (0x6000, .force 11 7 (.force 26 31 (.force 41 56 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))),
    (0x400000084000000, .force 53 37 (.force 7 11 (.force 13 14 (.force 1 9 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 55 4 (.force 39 23 (.fork 51 25 27)))))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_219028_8021000100000041,
     True.intro⟩

public theorem win_209028_8001040000010001 : Winning 28 0x209028 0x8001040000010001 :=
  nodePacked 32 1 false
    [(0x8ce88ee8cce0c94, .force 9 6 (.fork 13 1 14)),
    (0x7310731073106102, .force 6 9 (.fork 7 4 11)),
    (0x400000000000000, .force 53 37 (.force 6 9 (.fork 7 4 11)))]
    [6, 9, 53] (by decide +kernel)
    ⟨moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080201029_8021800004008040),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2080201029_8021800004008040),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100209028_8021040000010001,
     True.intro⟩

public theorem win_209028_8001040100000001 : Winning 28 0x209028 0x8001040100000001 :=
  nodePacked 16 1 false
    [(0x8ce08ce8cce0c94, .force 9 6 (.fork 13 1 14)),
    (0x7310731073106102, .force 6 9 (.fork 7 4 11)),
    (0x40, .force 14 13 (.force 26 31 (.force 38 50 (.force 4 55 (.force 51 25 (.force 39 27 (.fork 37 36 53))))))),
    (0x200, .force 11 7 (.force 26 31 (.force 41 56 (.force 1 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [37, 47, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_219028_8001042100000001,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000219028_8021840100000001),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_219028_8021040100000001,
     moveForcesPacked 53 37 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_106410021_8021842000200000),
     True.intro⟩

public theorem win_209028_8400040000000401 : Winning 28 0x209028 0x8400040000000401 :=
  nodePacked 26 1 false
    [(0x7bdefbdffbdf6bd6, .fork 37 48 53),
    (0x2000000000, .force 13 14 (.fork 9 1 6)),
    (0x1000000000000, .force 53 37 (.force 7 11 (.fork 6 4 9))),
    (0x20000000000000, .force 48 37 (.force 13 14 (.fork 9 1 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_8400040004000001 : Winning 28 0x209028 0x8400040004000001 :=
  nodePacked 10 1 false
    [(0x8ce88ef88cf0982, .force 6 9 (.fork 14 2 13)),
    (0x7310731073106014, .force 9 6 (.fork 11 8 7)),
    (0x40, .force 53 37 (.force 11 7 (.force 13 14 (.fork 9 1 8)))),
    (0x200, .force 53 37 (.force 14 13 (.force 7 11 (.fork 6 4 2)))),
    (0x1000000000000, .force 53 37 (.force 11 7 (.force 13 14 (.fork 9 1 6))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209428_8420040004000001,
     True.intro⟩

public theorem win_209081_2020000830 : Winning 28 0x209081 0x2020000830 :=
  nodePacked 60 1 false
    [(0x4000080000c0000e, .force 28 44 (.force 20 40 (.force 16 24 (.force 31 26 (.fork 63 42 47))))),
    (0x2ffff0dfdf0f6740, .force 20 40 (.force 22 23 (.force 42 63 (.force 2 62 (.fork 3 1 41))))),
    (0x10000100000, .force 63 42 (.force 61 62 (.force 30 45 (.force 41 1 (.force 22 3 (.force 26 18 (.fork 31 16 47))))))),
    (0x8000060000000000, .force 20 40 (.force 22 23 (.force 14 13 (.force 28 44 (.force 16 24 (.force 26 31 (.fork 30 18 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_2020000920 : Winning 28 0x209081 0x2020000920 :=
  nodePacked 3 1 false
    [(0x7777705e55576416, .force 9 6 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))),
    (0x8020002000040, .force 42 63 (.force 2 1 (.force 22 62 (.force 23 20 (.force 55 39 (.force 38 4 (.force 34 46 (.force 50 18 (.fork 14 13 26))))))))),
    (0x88808d8188880000, .force 1 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209089_2020000b20,
     True.intro⟩

public theorem win_209081_2020000a20 : Winning 28 0x209081 0x2020000a20 :=
  nodePacked 3 1 false
    [(0x7000000000500006, .force 13 14 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 8 38))))),
    (0x7ff70ded70f6050, .force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800800108800400, .force 8 4 (.force 1 2 (.force 41 61 (.force 60 22 (.force 42 63 (.fork 40 20 43)))))),
    (0x8000090000000000, .force 1 2 (.force 13 14 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 4 8 55))))))),
    (0x20000000000, .force 2 1 (.force 13 14 (.force 42 63 (.force 22 62 (.force 23 20 (.force 55 39 (.fork 4 8 38))))))),
    (0x40000000000, .force 1 2 (.force 13 14 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 39 (.fork 4 8 38)))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209089_2020000b20,
     True.intro⟩

public theorem win_209081_2020000c20 : Winning 28 0x209081 0x2020000c20 :=
  nodePacked 3 1 false
    [(0x737f7006d35f6046, .force 63 42 (.force 23 43 (.force 55 39 (.fork 4 8 38)))),
    (0xc8088d104000110, .force 9 6 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x40000000200, .force 8 4 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 51 27 (.force 19 35 (.fork 25 28 38))))))))),
    (0x8000000000800000, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 44 28 (.force 38 35 (.fork 4 8 55))))))),
    (0x30808000000, .force 4 8 (.force 9 6 (.force 55 38 (.force 63 42 (.fork 23 39 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_2080000038 : Winning 28 0x209081 0x2080000038 :=
  nodePacked 51 1 false
    [(0xfff7ff9b5ddd6f46, .force 17 34 (.fork 25 29 38)),
    (0x4422020000, .force 63 42 (.force 39 27 (.fork 55 23 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_2200040028 : Winning 28 0x209081 0x2200040028 :=
  nodePacked 48 1 false
    [(0x7ffe59d03b9a6f56, .force 16 32 (.force 31 26 (.fork 63 42 47))),
    (0x8000840dc4010000, .force 4 8 (.force 55 38 (.force 23 39 (.force 36 24 (.fork 20 22 52))))),
    (0x400000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))]
    [41, 45] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2005600001_b000002012000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2005600001_7000002012000,
     True.intro⟩

public theorem win_209081_2200040108 : Winning 28 0x209081 0x2200040108 :=
  nodePacked 48 1 false
    [(0x7ffe59d03b9a6e76, .force 16 32 (.force 31 26 (.fork 63 42 47))),
    (0x80008401c0010000, .force 24 36 (.force 5 10 (.force 4 6 (.force 14 13 (.force 38 55 (.force 26 50 (.fork 25 27 51))))))),
    (0xc04400000, .force 63 42 (.force 36 24 (.force 46 29 (.force 47 31 (.force 32 16 (.fork 44 40 45))))))]
    [41, 45] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2005600001_b000002802000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2005600001_7000002802000,
     True.intro⟩

public theorem win_209081_6000002018 : Winning 28 0x209081 0x6000002018 :=
  nodePacked 25 1 false
    [(0x7fffbb0fdddd4f66, .force 29 17 (.fork 63 42 46)),
    (0x400020020000, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 24 27 36)))))),
    (0x8000000000000000, .force 5 10 (.force 17 29 (.force 51 34 (.force 39 27 (.force 23 55 (.force 22 20 (.force 28 19 (.force 60 44 (.force 57 54 (.force 41 9 (.force 30 45 (.force 61 1 (.force 26 18 (.force 11 56 (.force 16 31 (.force 48 32 (.fork 49 50 53)))))))))))))))))]
    [36, 39, 42] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605009_44400008014,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605009_444000008014,
     moveForcesPacked 29 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_705009_64000808014),
     True.intro⟩

public theorem win_209081_6000004018 : Winning 28 0x209081 0x6000004018 :=
  nodePacked 39 1 false
    [(0x7773fb1f73572f66, .force 51 27 (.force 55 23 (.fork 63 42 59))),
    (0x880000080880000, .force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46)))),
    (0x8008040008000000, .force 23 55 (.force 20 22 (.force 60 40 (.force 30 45 (.force 28 44 (.force 31 29 (.fork 16 24 26)))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200900a_22000402081,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200900a_10022000002081,
     True.intro⟩

public theorem win_209081_6020000820 : Winning 28 0x209081 0x6020000820 :=
  nodePacked 36 1 false
    [(0x7efa798e50de275e, .force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47)))),
    (0x810486018e004000, .force 4 8 (.force 20 52 (.force 24 48 (.force 60 40 (.fork 28 16 44))))),
    (0x1000001010000, .force 4 8 (.force 20 52 (.force 22 23 (.force 42 63 (.force 2 62 (.force 3 1 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_7000000018 : Winning 28 0x209081 0x7000000018 :=
  nodePacked 39 1 false
    [(0x7767fb0f77476f66, .force 51 27 (.force 55 23 (.fork 63 42 59))),
    (0x880000080880000, .force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46)))),
    (0x8008040008000000, .force 5 10 (.force 23 55 (.force 20 22 (.force 60 40 (.force 45 30 (.force 13 14 (.force 61 29 (.fork 1 9 41))))))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200900a_222020002001,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200900a_2000222000002001,
     True.intro⟩

public theorem win_209081_b000000028 : Winning 28 0x209081 0xb000000028 :=
  nodePacked 38 1 false
    [(0xff7fff0fffdf6e46, .fork 4 8 55),
    (0x80000000000110, .force 42 63 (.force 34 46 (.fork 51 17 25)))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_e000000018 : Winning 28 0x209081 0xe000000018 :=
  nodePacked 36 1 false
    [(0x7bfef30e7a5e6b46, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 24 (.fork 16 31 32))))),
    (0x401080105810420, .force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.force 14 13 (.fork 30 60 62)))))),
    (0x80000000, .force 13 14 (.force 5 10 (.force 1 9 (.force 61 41 (.force 63 42 (.fork 29 45 46)))))),
    (0x8000040000000000, .force 5 10 (.force 13 14 (.force 1 9 (.force 61 41 (.force 45 29 (.force 60 30 (.force 40 20 (.fork 44 28 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_e000000028 : Winning 28 0x209081 0xe000000028 :=
  nodePacked 36 1 false
    [(0x7ffa7b0e70de2f56, .force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47)))),
    (0x800484008e014000, .force 8 4 (.force 24 48 (.force 40 56 (.force 60 20 (.fork 44 28 32))))),
    (0x1000101000000, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_22000400028 : Winning 28 0x209081 0x22000400028 :=
  nodePacked 60 1 false
    [(0xfff99df9b9b0f56, .force 45 30 (.force 13 14 (.force 29 61 (.fork 63 42 46)))),
    (0x2000000004046000, .force 63 42 (.force 46 29 (.force 47 31 (.fork 44 28 45)))),
    (0xc000440060000000, .force 44 28 (.force 40 20 (.force 8 4 (.force 24 56 (.fork 36 32 48)))))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2002608040_8004000081088,
     True.intro⟩

public theorem win_209081_22004000820 : Winning 28 0x209081 0x22004000820 :=
  nodePacked 56 1 false
    [(0x76779999f9dd604e, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))),
    (0x888000402020110, .force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0x400000000600, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x4000000000, .force 8 4 (.force 14 13 (.force 63 42 (.force 40 24 (.force 60 20 (.force 62 61 (.fork 30 45 46))))))),
    (0x40000000000, .force 8 4 (.force 13 14 (.force 40 24 (.force 60 20 (.force 45 30 (.force 29 61 (.force 46 63 (.fork 44 28 47)))))))),
    (0x8000000000000000, .force 8 4 (.force 13 14 (.force 40 24 (.force 60 20 (.force 28 44 (.force 52 48 (.force 45 30 (.force 29 61 (.force 25 17 (.force 22 19 (.force 38 51 (.force 6 54 (.force 3 9 (.force 2 1 (.fork 42 59 62)))))))))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_242601000_1101000010040008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_242601000_1011000010040008,
     True.intro⟩

public theorem win_209081_22200000024 : Winning 28 0x209081 0x22200000024 :=
  nodePacked 45 1 false
    [(0x5fff99dddfdf0b1a, .force 13 14 (.force 29 61 (.fork 63 42 46))),
    (0x2000000020006440, .force 63 42 (.force 47 31 (.force 44 46 (.fork 60 28 30)))),
    (0x8000440000000000, .force 13 14 (.force 4 8 (.force 29 61 (.force 38 55 (.fork 25 17 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_22200000028 : Winning 28 0x209081 0x22200000028 :=
  nodePacked 45 1 false
    [(0x4ffe99dddf9b0f56, .force 13 14 (.force 29 61 (.fork 63 42 46))),
    (0xa000400020006000, .force 60 30 (.force 4 8 (.force 20 40 (.force 23 22 (.fork 55 38 39))))),
    (0x40000400000, .force 60 30 (.force 13 14 (.force 29 61 (.force 44 28 (.fork 46 47 63)))))]
    [18, 48, 60] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202001809_222040008200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202001809_1000222000008200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202001809_1222000008200,
     True.intro⟩

public theorem win_209081_22200000820 : Winning 28 0x209081 0x22200000820 :=
  nodePacked 45 1 false
    [(0x5eff99dddbdf075e, .force 13 14 (.force 29 61 (.fork 63 42 46))),
    (0x2000000020006000, .force 63 42 (.force 47 31 (.force 44 46 (.fork 60 28 30)))),
    (0x8000440000000000, .force 13 14 (.force 29 61 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202001809_222000400280,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202001809_10222000000280,
     True.intro⟩

public theorem win_209081_22200100020 : Winning 28 0x209081 0x22200100020 :=
  nodePacked 45 1 false
    [(0x5fff99dddfcf0f5e, .force 13 14 (.force 29 61 (.fork 63 42 46))),
    (0x2000000020006000, .force 63 42 (.force 47 31 (.force 44 46 (.fork 60 28 30)))),
    (0x8000440000000000, .force 13 14 (.force 4 8 (.force 29 61 (.force 25 17 (.fork 38 51 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_22200400020 : Winning 28 0x209081 0x22200400020 :=
  nodePacked 45 1 false
    [(0x5eff99dddb9f0756, .force 3 11 (.force 13 14 (.force 29 61 (.fork 63 42 46)))),
    (0x8, .force 60 30 (.force 13 14 (.force 29 61 (.fork 63 42 46)))),
    (0x2100000024006800, .force 63 42 (.force 47 31 (.force 44 46 (.fork 60 28 30)))),
    (0x8000440000000000, .force 13 14 (.force 4 8 (.force 29 61 (.force 25 17 (.fork 38 51 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_22204000020 : Winning 28 0x209081 0x22204000020 :=
  nodePacked 45 1 false
    [(0x6aff00992bdf635e, .force 63 42 (.force 47 31 (.force 44 46 (.fork 60 28 30)))),
    (0x9400dd0080000400, .force 4 8 (.force 13 14 (.force 38 55 (.force 29 61 (.fork 25 17 51))))),
    (0x100004450000000, .force 11 3 (.force 63 42 (.force 47 31 (.fork 46 29 44))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202001809_222000400280,
     True.intro⟩

public theorem win_209081_24000400018 : Winning 28 0x209081 0x24000400018 :=
  nodePacked 60 1 false
    [(0x6fbf09bf09936f26, .force 44 28 (.force 45 30 (.force 46 47 (.fork 63 29 42)))),
    (0x8000960c0000, .force 14 13 (.force 63 42 (.force 62 61 (.fork 46 29 30)))),
    (0x8000640060000000, .force 44 28 (.force 14 13 (.force 40 20 (.force 36 32 (.force 5 10 (.force 37 53 (.fork 48 24 26)))))))]
    [6, 44, 54] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2002608040_8004000001031,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2002608040_8004000021021,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2002608040_8004000001121,
     True.intro⟩

public theorem win_209081_24000400408 : Winning 28 0x209081 0x24000400408 :=
  nodePacked 60 1 false
    [(0xfbf89959f9f0b32, .force 14 13 (.force 30 45 (.force 46 62 (.fork 63 29 42)))),
    (0xe000642a60006004, .force 44 28 (.force 40 20 (.force 36 32 (.force 8 4 (.fork 24 48 56)))))]
    [6, 44, 54] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2002608040_18004000001011,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2002608040_18004000021001,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2002608040_18004000001101,
     True.intro⟩

public theorem win_209081_24800000018 : Winning 28 0x209081 0x24800000018 :=
  nodePacked 44 1 false
    [(0x6ff700b75f976f66, .force 63 42 (.force 46 29 (.fork 47 31 45))),
    (0x400000, .force 60 28 (.force 45 30 (.force 63 42 (.fork 46 29 47)))),
    (0x8000ed00a0000000, .force 60 28 (.force 5 10 (.force 37 53 (.force 52 22 (.fork 48 26 56)))))]
    [19, 51, 60] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100405009_842080008004,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100405009_8000842000008004,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100405009_1842000008004,
     True.intro⟩

public theorem win_209081_24800000408 : Winning 28 0x209081 0x24800000408 :=
  nodePacked 44 1 false
    [(0x6bf700b75b976b76, .force 63 42 (.force 46 29 (.fork 47 31 45))),
    (0x400010004400000, .force 60 28 (.force 45 30 (.force 46 47 (.fork 63 29 42)))),
    (0x8000ec00a0000000, .force 60 28 (.force 8 4 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))]
    [19, 51, 60] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100405009_842080008200,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100405009_8000842000008200,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100405009_1842000008200,
     True.intro⟩

public theorem win_209081_46000000018 : Winning 28 0x209081 0x46000000018 :=
  nodePacked 39 1 false
    [(0x8f3f00000a0e4f22, .force 23 55 (.force 20 22 (.force 60 40 (.force 30 45 (.force 28 44 (.force 31 29 (.fork 16 24 26))))))),
    (0xa0000000044, .force 27 51 (.force 13 14 (.force 23 55 (.force 19 31 (.force 22 20 (.force 25 28 (.force 29 17 (.force 45 61 (.force 30 60 (.fork 26 18 24)))))))))),
    (0x2000200260002000, .force 27 51 (.force 23 55 (.force 20 22 (.force 60 40 (.force 28 44 (.force 16 24 (.fork 31 19 26))))))),
    (0x5010000, .force 23 55 (.force 27 51 (.force 20 22 (.force 60 40 (.force 30 45 (.force 28 44 (.fork 31 19 29))))))),
    (0x4040001010100000, .force 51 27 (.force 5 10 (.force 55 23 (.force 13 14 (.force 1 9 (.force 63 59 (.force 61 41 (.fork 29 45 46)))))))),
    (0x1000110800400000, .force 5 10 (.force 13 14 (.force 1 9 (.force 51 27 (.force 34 17 (.force 55 23 (.force 63 59 (.force 29 46 (.fork 61 41 45))))))))),
    (0x800000, .force 5 10 (.force 13 14 (.force 1 9 (.force 51 27 (.force 61 41 (.force 45 29 (.force 60 30 (.force 40 20 (.force 57 54 (.force 49 53 (.fork 17 33 34))))))))))),
    (0x80000000, .force 10 5 (.force 13 14 (.force 23 55 (.force 20 22 (.force 51 27 (.force 60 40 (.force 45 30 (.force 29 61 (.fork 17 25 34)))))))))]
    [32, 34, 46, 47, 55] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200900a_126000002001,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200900a_27000002001,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200900a_2e000002001,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200900a_26800002001,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200900a_2026000002001,
     True.intro⟩

public theorem win_209081_82008000820 : Winning 28 0x209081 0x82008000820 :=
  nodePacked 59 1 false
    [(0x77fff3dff5df664e, .force 8 4 (.fork 42 25 63)),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.fork 51 38 55)))),
    (0x2000000, .force 4 8 (.force 55 38 (.fork 63 42 51))),
    (0x8000040000000000, .force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 25 51 (.force 16 31 (.force 17 29 (.force 19 18 (.force 28 22 (.force 24 20 (.fork 48 32 36)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_124000000018 : Winning 28 0x209081 0x124000000018 :=
  nodePacked 35 1 false
    [(0x6b0e6006ff0f6b46, .force 5 10 (.force 37 53 (.force 22 52 (.force 42 63 (.force 47 32 (.force 39 43 (.fork 23 20 55))))))),
    (0x20000000000420, .force 13 14 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 25 49 (.fork 29 17 46))))))),
    (0x4d1899100900000, .force 5 10 (.force 13 14 (.force 1 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 63 42 46))))))),
    (0x2000000000, .force 10 5 (.force 14 13 (.force 2 6 (.force 42 63 (.force 22 62 (.force 23 20 (.force 26 58 (.force 18 30 (.force 16 31 (.force 17 19 (.fork 34 50 51))))))))))),
    (0x40000000000, .force 5 10 (.force 14 13 (.force 37 53 (.force 22 52 (.force 26 48 (.force 31 16 (.force 63 47 (.force 46 29 (.fork 30 18 62))))))))),
    (0x8000000000000000, .force 5 10 (.force 14 13 (.force 37 53 (.force 48 26 (.force 32 16 (.force 34 33 (.force 51 17 (.force 39 27 (.fork 47 42 43)))))))))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100409018_842000200081,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100409018_8000842000000081,
     True.intro⟩

public theorem win_209081_124000000408 : Winning 28 0x209081 0x124000000408 :=
  nodePacked 35 1 false
    [(0x6bde00907b9a6a06, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.fork 4 6 8)))))),
    (0x20000000000130, .force 13 14 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 25 49 (.fork 29 17 46))))))),
    (0x401002000000040, .force 8 4 (.force 14 13 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 39 27 (.force 23 55 (.force 22 20 (.force 19 28 (.force 62 2 (.force 30 46 (.fork 18 16 26))))))))))))),
    (0x8000e80780050000, .force 4 8 (.force 5 6 (.force 37 53 (.force 48 26 (.force 36 24 (.fork 52 20 22)))))),
    (0x4000000, .force 4 8 (.force 5 6 (.force 37 53 (.force 22 52 (.force 23 20 (.force 42 63 (.force 47 32 (.fork 39 43 55)))))))),
    (0x50000000000, .force 4 8 (.force 5 6 (.force 37 53 (.force 22 52 (.force 23 20 (.force 26 48 (.force 31 16 (.force 27 19 (.fork 39 51 55)))))))))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100409018_842000200201,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100409018_8000842000000201,
     True.intro⟩

public theorem win_209081_202200000024 : Winning 28 0x209081 0x202200000024 :=
  nodePacked 41 1 false
    [(0x6fffd0ddff8f6752, .force 3 11 (.force 42 63 (.force 60 22 (.fork 40 20 43)))),
    (0x1000090000500808, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x8000040000000000, .force 4 8 (.force 14 13 (.force 11 3 (.force 38 55 (.fork 26 50 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_202200000028 : Winning 28 0x209081 0x202200000028 :=
  nodePacked 41 1 false
    [(0x7776d11d77536e46, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x88808c088880110, .force 61 1 (.force 63 42 (.force 46 29 (.force 62 60 (.fork 14 13 30))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 36 52 (.force 54 6 (.fork 51 25 57))))))))),
    (0x8000000000000000, .force 4 8 (.force 13 14 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23)))))))))]
    [18, 48] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000405009_d008008040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000405009_800d000008040,
     True.intro⟩

public theorem win_209081_202200000108 : Winning 28 0x209081 0x202200000108 :=
  nodePacked 41 1 false
    [(0x2000000000000002, .force 5 10 (.force 4 6 (.force 42 63 (.force 38 55 (.force 51 25 (.fork 34 17 46)))))),
    (0xdffeddddffdb0854, .force 1 61 (.force 13 14 (.fork 5 9 10))),
    (0x6620, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 47 31 (.force 35 44 (.force 39 43 (.fork 55 4 23))))))))]
    [18, 48] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000405009_d008008002,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000405009_800d000008002,
     True.intro⟩

public theorem win_209081_202200000820 : Winning 28 0x209081 0x202200000820 :=
  nodePacked 41 1 false
    [(0x300009002050200e, .force 4 8 (.force 42 63 (.force 38 55 (.force 34 46 (.fork 51 17 25))))),
    (0x4fffd0dddf8f4750, .force 1 61 (.force 3 2 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x8000040000000000, .force 4 8 (.force 1 61 (.force 3 2 (.force 9 6 (.force 38 55 (.fork 25 51 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_206000000820 : Winning 28 0x209081 0x206000000820 :=
  nodePacked 41 1 false
    [(0x2000000020006202, .force 8 4 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 60 20 (.fork 44 28 32))))))),
    (0xfff190e9fdf055c, .force 61 1 (.force 63 42 (.force 46 29 (.force 62 60 (.fork 14 13 30))))),
    (0x5000c00140000000, .force 8 4 (.force 1 61 (.force 3 2 (.force 9 6 (.force 25 57 (.fork 42 59 63)))))),
    (0x40000000000, .force 13 14 (.force 1 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47))))))))),
    (0x8000000000000000, .force 8 4 (.force 1 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000405009_45400002040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000405009_445000002040,
     True.intro⟩

public theorem win_209081_222000000024 : Winning 28 0x209081 0x222000000024 :=
  nodePacked 33 1 false
    [(0x7777999ddddd6e4a, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 11 (.force 42 63 (.force 48 18 (.force 32 16 (.force 34 35 (.force 38 46 (.fork 51 17 25))))))),
    (0x8000020020000, .force 3 11 (.force 4 8 (.force 55 38 (.force 63 42 (.fork 23 39 43))))),
    (0x8880444002000000, .force 3 11 (.force 4 8 (.force 48 18 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_222000000028 : Winning 28 0x209081 0x222000000028 :=
  nodePacked 33 1 false
    [(0x67779995dd956e46, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80000000000110, .force 63 42 (.force 14 13 (.force 29 46 (.force 25 17 (.force 38 51 (.force 26 50 (.fork 31 16 47))))))),
    (0x400022020000, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x808000800080000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 31 16 (.fork 63 42 47)))))),
    (0x4000000000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 1 (.force 51 34 (.force 48 50 (.force 16 32 (.force 13 14 (.force 26 31 (.fork 24 27 36))))))))))),
    (0x8000040000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 32 48 (.force 34 35 (.fork 51 17 25))))))))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_222000400028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_1000222000000028,
     True.intro⟩

public theorem win_209081_222000000108 : Winning 28 0x209081 0x222000000108 :=
  nodePacked 33 1 false
    [(0x67770090dd956a06, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.fork 5 6 10)))))),
    (0x80000000000470, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 14 13 (.force 26 50 (.fork 31 16 47))))))),
    (0xc10522020000, .force 5 10 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))))),
    (0x808180800080000, .force 5 10 (.force 4 6 (.force 14 13 (.force 38 55 (.force 26 50 (.force 31 16 (.fork 63 42 47))))))),
    (0x4000000000, .force 10 5 (.force 14 13 (.force 2 6 (.force 42 63 (.force 22 62 (.force 23 20 (.force 26 58 (.force 16 31 (.force 18 30 (.force 17 19 (.fork 34 50 51))))))))))),
    (0x40000000000, .force 5 10 (.force 4 6 (.force 38 55 (.force 25 51 (.force 17 29 (.force 1 49 (.fork 13 9 14))))))),
    (0x8000000000000000, .force 5 10 (.force 4 6 (.force 38 55 (.force 51 25 (.force 17 34 (.force 1 49 (.fork 13 9 14)))))))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_222000400108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_1000222000000108,
     True.intro⟩

public theorem win_209081_222000000820 : Winning 28 0x209081 0x222000000820 :=
  nodePacked 33 1 false
    [(0x7677c1157357604e, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x80000000000510, .force 63 42 (.force 14 13 (.force 29 46 (.force 25 17 (.force 38 51 (.force 26 50 (.fork 31 16 47))))))),
    (0x4080000200, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 1 49 (.force 3 2 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))),
    (0x808188808880000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 31 16 (.fork 63 42 47)))))),
    (0x8000040000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 32 48 (.force 34 35 (.fork 51 17 25))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_222004000820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_100222000000820,
     True.intro⟩

public theorem win_209081_222000100020 : Winning 28 0x209081 0x222000100020 :=
  nodePacked 33 1 false
    [(0x7777c91577476e4e, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x8880148888880110, .force 3 11 (.force 1 2 (.force 17 49 (.force 25 29 (.fork 51 34 38))))),
    (0x8004000000000, .force 3 11 (.force 1 2 (.force 17 49 (.force 63 42 (.fork 29 25 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_222000400020 : Winning 28 0x209081 0x222000400020 :=
  nodePacked 33 1 false
    [(0x6777999ddd9d6e46, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x9880400000000110, .force 3 11 (.force 1 2 (.force 17 49 (.force 25 29 (.fork 51 34 38))))),
    (0x8044022020000, .force 4 8 (.force 3 11 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_222000400028,
     True.intro⟩

public theorem win_209081_222004000020 : Winning 28 0x209081 0x222004000020 :=
  nodePacked 33 1 false
    [(0x7677999dd9dd664e, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x88000000000010, .force 13 14 (.force 63 42 (.force 29 46 (.force 17 25 (.force 1 49 (.fork 3 2 11)))))),
    (0x100, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 55 4 (.force 23 39 (.fork 3 11 43))))))),
    (0x22020000, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 32 35 (.force 48 16 (.fork 3 11 18))))))),
    (0x404000000000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 1 49 (.fork 3 2 11)))))),
    (0x40000000000, .force 4 8 (.force 13 14 (.force 38 55 (.force 25 51 (.force 17 29 (.force 1 49 (.fork 3 2 11))))))),
    (0x900000000000000, .force 11 3 (.force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46)))))),
    (0x8000000000000000, .force 4 8 (.force 13 14 (.force 38 55 (.force 51 25 (.force 17 34 (.force 1 49 (.fork 3 2 11)))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_222004000820,
     True.intro⟩

public theorem win_209081_402000000038 : Winning 28 0x209081 0x402000000038 :=
  nodePacked 25 1 false
    [(0xfff7bf9bdddd6f46, .force 17 29 (.fork 51 34 38)),
    (0x20020000, .force 51 38 (.force 39 27 (.force 55 23 (.fork 63 42 59)))),
    (0x8004400000000, .force 13 14 (.force 29 17 (.force 45 61 (.force 30 60 (.force 31 28 (.fork 63 42 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_402000000128 : Winning 28 0x209081 0x402000000128 :=
  nodePacked 51 1 false
    [(0xfff7bb9bdddd6e56, .force 17 34 (.fork 25 29 38)),
    (0x4422020000, .force 39 27 (.force 55 23 (.fork 63 42 59))),
    (0x40000000000, .force 39 27 (.force 55 23 (.fork 38 4 25)))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_402000000508 : Winning 28 0x209081 0x402000000508 :=
  nodePacked 60 1 false
    [(0x6efe00dd3a006076, .force 20 40 (.force 22 23 (.force 30 45 (.force 26 18 (.force 31 16 (.fork 63 42 47)))))),
    (0x8001ba02c40d0000, .force 20 40 (.force 14 13 (.force 23 22 (.force 39 55 (.force 51 27 (.force 17 34 (.fork 25 29 38))))))),
    (0x100010001920000, .force 44 28 (.force 63 42 (.force 61 62 (.force 41 1 (.force 38 35 (.force 55 4 (.fork 51 25 59))))))),
    (0x40000400000, .force 20 40 (.force 14 13 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 38 55 (.force 26 50 (.fork 25 27 51)))))))))]
    [9, 11] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2002608040_b0004000010008,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2002608040_70004000010008,
     True.intro⟩

public theorem win_209081_402000000830 : Winning 28 0x209081 0x402000000830 :=
  nodePacked 25 1 false
    [(0xfff7bf9bdddd674e, .force 17 29 (.fork 51 34 38)),
    (0x20020000, .force 51 38 (.force 39 27 (.force 55 23 (.fork 63 42 59)))),
    (0x8004400000000, .force 13 14 (.force 29 17 (.force 45 61 (.force 30 60 (.force 31 28 (.fork 63 42 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_402000000920 : Winning 28 0x209081 0x402000000920 :=
  nodePacked 3 1 false
    [(0x2000000000000406, .force 9 6 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))),
    (0x4fffb0dfff8f6050, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x90000d0000500000, .force 1 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x20000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 23 20 (.force 55 39 (.force 38 4 (.fork 6 9 54)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209089_402000000b20,
     True.intro⟩

public theorem win_209081_1002000040028 : Winning 28 0x209081 0x1002000040028 :=
  nodePacked 33 1 false
    [(0x7776f31d77536e46, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x88808c008880110, .force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0x8000000080000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 35 32 (.force 39 27 (.force 41 44 (.force 43 47 (.fork 42 40 46))))))))),
    (0x40000000000, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.force 34 17 (.force 35 32 (.force 47 43 (.fork 63 31 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_1002000040108 : Winning 28 0x209081 0x1002000040108 :=
  nodePacked 33 1 false
    [(0x27fc0bdd0ddb0e76, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62)))))),
    (0x6000, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.fork 5 6 10)))))),
    (0x2000002000000, .force 5 10 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 34 17 (.force 35 32 (.force 47 43 (.fork 63 31 42))))))))),
    (0x5800b000f0000000, .force 5 10 (.force 4 6 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46)))))),
    (0x40000000000, .force 5 10 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 34 17 (.force 35 32 (.force 47 43 (.fork 63 31 59))))))))),
    (0x8000400000000000, .force 5 10 (.force 4 6 (.force 38 55 (.force 51 25 (.force 17 34 (.force 1 49 (.fork 13 9 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_1002200000028 : Winning 28 0x209081 0x1002200000028 :=
  nodePacked 18 1 false
    [(0x7776199cddd96e46, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x888004102020110, .force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0x8000c40020000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 50 26 (.force 34 2 (.fork 51 17 25))))))]
    [41, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249081_1022200000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249081_1202200000028,
     True.intro⟩

public theorem win_209081_4042000000018 : Winning 28 0x209081 0x4042000000018 :=
  nodePacked 51 1 false
    [(0xfff33b9addd96f62, .force 17 34 (.fork 25 29 38)),
    (0x40004, .force 25 38 (.fork 17 29 34)),
    (0x400020020000, .force 10 5 (.force 39 27 (.force 23 55 (.force 22 20 (.force 14 13 (.force 6 2 (.fork 38 25 54))))))),
    (0x4402000000, .force 5 10 (.force 39 27 (.force 23 55 (.force 20 22 (.force 60 40 (.force 30 45 (.force 28 44 (.force 31 29 (.fork 16 24 26)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2006420008_1048001000240000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2006420008_1208001000240000,
     True.intro⟩

public theorem win_209081_10000000102018 : Winning 28 0x209081 0x10000000102018 :=
  nodePacked 36 1 false
    [(0xffeeffce7ace4f66, .force 48 24 (.force 16 32 (.fork 26 31 37))),
    (0x1000181010000, .force 63 42 (.force 5 10 (.force 29 46 (.force 25 17 (.force 37 53 (.fork 38 39 51)))))),
    (0x2004000000, .force 63 42 (.force 29 46 (.force 48 24 (.force 31 47 (.force 32 16 (.force 28 30 (.fork 44 40 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_10000000104018 : Winning 28 0x209081 0x10000000104018 :=
  nodePacked 36 1 false
    [(0xff0effcffacf2b02, .force 5 10 (.force 37 53 (.fork 48 24 26))),
    (0xe0002000000464, .force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47)))),
    (0x1000005000000, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 47 31 (.force 37 39 (.fork 5 10 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_10001000002018 : Winning 28 0x209081 0x10001000002018 :=
  nodePacked 20 1 false
    [(0x6fef0aef0fcf4f66, .force 60 40 (.force 44 28 (.force 45 30 (.force 46 47 (.fork 63 29 42))))),
    (0x8000f500d0000000, .force 23 22 (.force 39 55 (.force 51 27 (.force 17 34 (.fork 25 29 38))))),
    (0x1000000020000000, .force 63 42 (.force 5 10 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_10001000004018 : Winning 28 0x209081 0x10001000004018 :=
  nodePacked 20 1 false
    [(0x6fef0aef0fcf2f66, .force 60 40 (.force 44 28 (.force 45 30 (.force 46 47 (.fork 63 29 42))))),
    (0x8000f500d0000000, .force 23 22 (.force 39 55 (.force 51 27 (.force 17 34 (.fork 25 29 38))))),
    (0x1000000020000000, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
