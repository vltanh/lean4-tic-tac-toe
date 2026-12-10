module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_40002000180 : Winning 29 0x200029 0x40002000180 :=
  nodePacked 59 1 false
    [(0x7202220240404046, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 51 55 (.force 19 35 (.fork 23 27 43)))))))),
    (0x81ddd9ddb99f3010, .force 1 2 (.force 37 53 (.force 41 61 (.force 15 10 (.force 45 33 (.fork 60 22 30)))))),
    (0x420002004008e00, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 51 55 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40004000012 : Winning 29 0x200029 0x40004000012 :=
  nodePacked 22 2 false
    [(0xebfff8fffb0ffbc4, .force 20 23 (.fork 60 40 41)),
    (0x100000, .force 41 60 (.force 37 53 (.force 33 45 (.force 48 18 (.force 32 16 (.force 35 34 (.force 38 44 (.force 36 39 (.force 6 54 (.fork 12 9 24)))))))))),
    (0x1000030000800000, .force 37 53 (.force 7 52 (.fork 15 10 11))),
    (0x400000000000000, .force 10 15 (.force 20 23 (.fork 60 40 41)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_8088000000100020,
     True.intro⟩

public theorem win_200029_40004000014 : Winning 29 0x200029 0x40004000014 :=
  nodePacked 22 1 false
    [(0xebfff8fffb0ffbc2, .force 20 23 (.fork 60 40 41)),
    (0x400000000100000, .force 10 15 (.force 41 60 (.force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))),
    (0x1000030000800000, .force 37 53 (.force 7 52 (.fork 15 10 11)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_8088000000800020,
     True.intro⟩

public theorem win_200029_40004000410 : Winning 29 0x200029 0x40004000410 :=
  nodePacked 58 1 false
    [(0x4, .force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 25 29 (.force 1 49 (.force 9 13 (.fork 41 57 61)))))))))),
    (0x6000020000004040, .force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))),
    (0x99ddd9ddd99d9980, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x202200222022200, .force 53 37 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 43 48)))))),
    (0x400000, .force 2 1 (.force 53 37 (.force 48 63 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))))),
    (0x2000000000, .force 1 2 (.force 9 13 (.force 41 61 (.force 22 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 17 29 34)))))))),
    (0x20000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 57 25 (.force 59 56 (.force 51 55 (.force 17 34 (.force 35 19 (.fork 38 44 54)))))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_184408000_1000048010001,
     True.intro⟩

public theorem win_200029_40004010002 : Winning 29 0x200029 0x40004010002 :=
  nodePacked 22 2 false
    [(0xebfff8fffb0efbd4, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 37 53 (.force 7 52 (.fork 15 10 11))),
    (0x400000000000000, .force 10 15 (.force 20 23 (.fork 60 40 41)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_8088000000120000,
     True.intro⟩

public theorem win_200029_40004010004 : Winning 29 0x200029 0x40004010004 :=
  nodePacked 22 1 false
    [(0xebfff8fffb0efbd2, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 37 53 (.force 7 52 (.fork 15 10 11))),
    (0x400000000000000, .force 10 15 (.force 20 23 (.fork 60 40 41)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_8088000000820000,
     True.intro⟩

public theorem win_200029_40004010400 : Winning 29 0x200029 0x40004010400 :=
  nodePacked 58 1 false
    [(0xbdef1dfea0ebb90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 53 37 48)))))),
    (0xc04040, .force 2 1 (.force 53 37 (.force 48 63 (.force 18 33 (.force 50 34 (.force 54 62 (.force 52 55 (.force 60 56 (.fork 51 49 57))))))))),
    (0x8021082011100000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))),
    (0x3000020000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 53 37 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 43 48)))))))))]
    [1, 2, 62] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_184408000_1000040010401,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_184408000_1000000050401,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_184408000_1000200010401,
     True.intro⟩

public theorem win_200029_40004800400 : Winning 29 0x200029 0x40004800400 :=
  nodePacked 58 1 false
    [(0x4, .force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 25 29 (.force 1 49 (.force 9 13 (.fork 41 57 61)))))))))),
    (0x99ddd9ddd91d9990, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x6200220022006240, .force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))),
    (0x22002200020000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 41 61 (.force 22 60 (.fork 38 54 55))))))),
    (0x400000, .force 2 1 (.force 53 37 (.force 48 63 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_184408000_1000040010081,
     True.intro⟩

public theorem win_200029_40014000002 : Winning 29 0x200029 0x40014000002 :=
  nodePacked 22 2 false
    [(0xebfff8ffeb0ffbd4, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 37 53 (.force 7 52 (.fork 15 10 11))),
    (0x400000000000000, .force 10 15 (.force 20 23 (.fork 60 40 41)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_8088000200100000,
     True.intro⟩

public theorem win_200029_40014000400 : Winning 29 0x200029 0x40014000400 :=
  nodePacked 58 1 false
    [(0x4, .force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 25 29 (.force 1 49 (.force 9 13 (.fork 41 57 61)))))))))),
    (0x99ddd9ddc99d9990, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x6200220022006240, .force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))),
    (0x22002200020000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))),
    (0x400000, .force 2 1 (.force 53 37 (.force 48 63 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_184408000_1000040010201,
     True.intro⟩

public theorem win_200029_40084000002 : Winning 29 0x200029 0x40084000002 :=
  nodePacked 22 2 false
    [(0xebfff8ff7307fbd4, .force 20 23 (.fork 60 40 41)),
    (0x1000030008980000, .force 37 53 (.force 7 52 (.fork 15 10 11))),
    (0x400000000000000, .force 10 15 (.force 20 23 (.fork 60 40 41)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_8088000400100000,
     True.intro⟩

public theorem win_200029_41004000002 : Winning 29 0x200029 0x41004000002 :=
  nodePacked 22 2 false
    [(0xebfff8effb0ffbd4, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 37 53 (.force 7 52 (.force 4 6 (.fork 15 10 11)))),
    (0x400000000000000, .force 10 15 (.force 20 23 (.fork 60 40 41)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_8088000000102000,
     True.intro⟩

public theorem win_200029_41004000400 : Winning 29 0x200029 0x41004000400 :=
  nodePacked 58 1 false
    [(0x4, .force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 25 29 (.force 1 49 (.force 9 13 (.fork 41 57 61)))))))))),
    (0x99ddd9cdd99d9990, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x6200220022006240, .force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))),
    (0x22002200020000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))),
    (0x400000, .force 2 1 (.force 53 37 (.force 48 63 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_184408000_801000040010001,
     True.intro⟩

public theorem win_200029_42000040002 : Winning 29 0x200029 0x42000040002 :=
  nodePacked 51 2 false
    [(0x4002000004, .force 15 10 (.force 7 11 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47)))))),
    (0x48000000400dfd0, .force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0xfb777b9ef9db2000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 12 8 25)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_40002000142,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_800040002000042,
     True.intro⟩

public theorem win_200029_42100040000 : Winning 29 0x200029 0x42100040000 :=
  nodePacked 47 1 false
    [(0x1000000005356, .force 15 10 (.force 11 7 (.force 63 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0x4008480, .force 1 2 (.force 41 61 (.force 22 60 (.force 9 13 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 17 29 34)))))))),
    (0xfffe7bdefbdb2800, .force 10 15 (.force 2 1 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_44400020000 : Winning 29 0x200029 0x44400020000 :=
  nodePacked 46 1 false
    [(0x6, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4044000000443350, .force 37 53 (.force 15 10 (.force 26 48 (.force 11 7 (.force 41 56 (.fork 1 2 61)))))),
    (0xbfbbbbbbff994080, .force 1 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))),
    (0x8c00, .force 37 53 (.force 1 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 9 13 (.fork 6 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_44401000000 : Winning 29 0x200029 0x44401000000 :=
  nodePacked 46 1 false
    [(0x4000000000206, .force 37 53 (.force 15 10 (.force 26 48 (.force 11 7 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x400d5d0, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0xfffbbbbbfadf2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_48004000400 : Winning 29 0x200029 0x48004000400 :=
  nodePacked 58 1 false
    [(0x4, .force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 25 29 (.force 1 49 (.force 9 13 (.fork 41 57 61)))))))))),
    (0x99ddd95dd99d9990, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x6200220022006240, .force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))),
    (0x22002200020000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 41 61 (.force 22 60 (.fork 38 54 55))))))),
    (0x400000, .force 2 1 (.force 53 37 (.force 48 63 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_184408000_81000040010001,
     True.intro⟩

public theorem win_200029_80000070000 : Winning 29 0x200029 0x80000070000 :=
  nodePacked 19 1 false
    [(0xd002070200d00006, .force 51 35 (.force 37 53 (.force 15 10 (.force 39 27 (.force 38 36 (.force 4 55 (.fork 7 6 11))))))),
    (0x2ffdf0fdff00ffd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_800000b0000 : Winning 29 0x200029 0x800000b0000 :=
  nodePacked 18 1 false
    [(0x7bde70dcffd0ffd6, .force 53 37 (.force 63 42 (.fork 48 33 58))),
    (0x8421872300000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_84004004000 : Winning 29 0x200029 0x84004004000 :=
  nodePacked 50 1 false
    [(0x400006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 51 49 (.force 35 19 (.fork 33 18 34))))))),
    (0xffbb0bfbb0fbfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000470040900000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_100000070000 : Winning 29 0x200029 0x100000070000 :=
  nodePacked 19 1 false
    [(0x7bf763777b507bd6, .force 35 51 (.force 15 10 (.force 63 42 (.force 43 23 (.fork 47 31 39))))),
    (0x84088c8884808400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000b0000 : Winning 29 0x200029 0x1000000b0000 :=
  nodePacked 18 1 false
    [(0xffdeefddfbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_100014001000 : Winning 29 0x200029 0x100014001000 :=
  nodePacked 60 1 false
    [(0x2000020000000006, .force 20 40 (.force 23 22 (.fork 63 42 43))),
    (0xcfffedffeb9fefd0, .force 1 2 (.fork 41 22 61)),
    (0x400000, .force 1 2 (.force 61 41 (.fork 63 42 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_102004008000 : Winning 29 0x200029 0x102004008000 :=
  nodePacked 48 1 false
    [(0x400006, .force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))),
    (0xffe68df7b0f7fd0, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000870080900000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_140004000002 : Winning 29 0x200029 0x140004000002 :=
  nodePacked 22 2 false
    [(0xebffe8fffb0ffbd4, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 37 53 (.force 7 52 (.fork 15 10 11))),
    (0x400000000000000, .force 10 15 (.force 20 23 (.fork 60 40 41)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_8088200000100000,
     True.intro⟩

public theorem win_200029_140004000400 : Winning 29 0x200029 0x140004000400 :=
  nodePacked 58 1 false
    [(0x4, .force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 25 29 (.force 1 49 (.force 9 13 (.fork 41 57 61)))))))))),
    (0x73504998fbd0bbd0, .force 2 1 (.force 53 37 (.force 48 63 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))))),
    (0x4000, .force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))),
    (0x882f8027000f0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))),
    (0x80224000000000, .force 1 2 (.force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_184408000_201000040010001,
     True.intro⟩

public theorem win_200029_200000070000 : Winning 29 0x200029 0x200000070000 :=
  nodePacked 19 1 false
    [(0x77ff50ff775073d6, .force 63 42 (.force 23 43 (.force 31 27 (.fork 15 10 47)))),
    (0x88008f0088808c00, .force 1 2 (.force 51 35 (.force 37 53 (.force 13 9 (.force 25 49 (.force 22 28 (.force 7 52 (.force 6 4 (.fork 38 12 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2000000b0000 : Winning 29 0x200029 0x2000000b0000 :=
  nodePacked 18 1 false
    [(0xffdedfddfbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_202200040000 : Winning 29 0x200029 0x202200040000 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 42 63 (.force 40 43 (.fork 60 20 22))),
    (0xdfffddddffdbffd0, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_204004004000 : Winning 29 0x200029 0x204004004000 :=
  nodePacked 50 1 false
    [(0x20000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 51 49 (.force 35 19 (.fork 33 18 34))))))),
    (0xffb98bfbb0fbfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000450040d00000, .force 1 2 (.force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_222000040000 : Winning 29 0x200029 0x222000040000 :=
  nodePacked 33 1 false
    [(0x100000000003b56, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 35 39 (.force 34 32 (.fork 51 17 19))))))),
    (0x4008480, .force 1 2 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))),
    (0xfeffddddfbdb4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400000070000 : Winning 29 0x200029 0x400000070000 :=
  nodePacked 19 1 false
    [(0x7ff7337777507bd6, .force 51 35 (.force 15 10 (.force 27 39 (.force 23 31 (.fork 63 42 43))))),
    (0x80088c8888808400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4000000b0000 : Winning 29 0x200029 0x4000000b0000 :=
  nodePacked 18 1 false
    [(0xffdebfddfbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_444000020000 : Winning 29 0x200029 0x444000020000 :=
  nodePacked 34 1 false
    [(0x4006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4000000000403b50, .force 2 1 (.force 18 50 (.force 37 53 (.force 15 10 (.fork 48 26 33))))),
    (0xbfffbbbbff9d0080, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6))))),
    (0x8400, .force 1 2 (.force 37 53 (.force 9 13 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 6 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_444001000000 : Winning 29 0x200029 0x444001000000 :=
  nodePacked 34 1 false
    [(0x6, .force 51 17 (.force 35 19 (.force 33 32 (.force 37 53 (.force 15 10 (.fork 48 18 26)))))),
    (0xfbdabb99fadb3bd0, .force 2 1 (.force 18 50 (.force 15 10 (.force 37 53 (.fork 48 26 33))))),
    (0x42500220404c400, .force 1 2 (.force 9 13 (.force 41 61 (.force 17 51 (.fork 25 29 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_800000070000 : Winning 29 0x200029 0x800000070000 :=
  nodePacked 19 1 false
    [(0x4000400003ad6, .force 15 10 (.force 63 42 (.force 23 43 (.force 27 31 (.fork 51 35 39))))),
    (0xfffb7ffbffd04100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x8400, .force 63 42 (.force 1 2 (.force 41 61 (.force 22 60 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000000b0000 : Winning 29 0x200029 0x8000000b0000 :=
  nodePacked 18 1 false
    [(0xffde7fddfbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000000e0000 : Winning 29 0x200029 0x8000000e0000 :=
  nodePacked 16 1 false
    [(0xffde7fde7bd07fd6, .force 37 53 (.force 48 32 (.fork 26 15 31))),
    (0x21002184008000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_801000100010 : Winning 29 0x200029 0x801000100010 :=
  nodePacked 52 1 false
    [(0xffcf7fcfff8f7346, .force 37 53 (.force 7 22 (.fork 15 10 11))),
    (0x20002000400080, .force 1 2 (.force 9 13 (.force 41 61 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))),
    (0x8c00, .force 2 1 (.force 37 53 (.force 22 7 (.fork 42 62 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_804004004000 : Winning 29 0x200029 0x804004004000 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x800000200bed0, .force 2 1 (.force 18 34 (.force 48 33 (.force 53 37 (.fork 63 42 58))))),
    (0xfbf37bbff9df0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x400040000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_808800000010 : Winning 29 0x200029 0x808800000010 :=
  nodePacked 43 1 false
    [(0x7000070000500006, .force 15 10 (.force 11 7 (.force 27 59 (.force 23 63 (.force 31 19 (.force 26 16 (.fork 37 48 53))))))),
    (0x8fff7077ff8fffc0, .force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_808800020000 : Winning 29 0x200029 0x808800020000 :=
  nodePacked 43 1 false
    [(0x7fff7377ff5dffd6, .fork 63 23 42),
    (0x8000040000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_808800040000 : Winning 29 0x200029 0x808800040000 :=
  nodePacked 43 1 false
    [(0x7fff7377ff5bffd6, .fork 63 23 42),
    (0x8000040000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_842000040000 : Winning 29 0x200029 0x842000040000 :=
  nodePacked 32 1 false
    [(0x2000020000400002, .force 16 48 (.force 26 31 (.force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 14 50 (.fork 12 8 13)))))))),
    (0x4, .force 16 48 (.force 26 31 (.force 15 10 (.force 11 7 (.force 41 56 (.force 1 61 (.force 9 13 (.force 25 57 (.force 24 27 (.force 20 28 (.fork 22 23 60))))))))))),
    (0xceee79de7b9a7350, .force 16 48 (.force 26 31 (.force 15 10 (.force 11 7 (.force 41 56 (.fork 1 2 61)))))),
    (0x1111000084018880, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 12 6 (.force 51 38 (.fork 17 29 34))))))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_880800000010 : Winning 29 0x200029 0x880800000010 :=
  nodePacked 39 1 false
    [(0xf000070080000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 23 55 (.fork 22 20 52))))),
    (0xfff70777f0f7fc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd08000, .force 53 37 (.force 1 2 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.fork 63 42 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_880800020000 : Winning 29 0x200029 0x880800020000 :=
  nodePacked 39 1 false
    [(0xff0f7707ffddec06, .force 37 53 (.force 38 36 (.force 4 55 (.force 6 7 (.fork 12 8 9))))),
    (0xf00070000013d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_888000000010 : Winning 29 0x200029 0x888000000010 :=
  nodePacked 35 1 false
    [(0xf0007000e0006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfff07770ffd1ffc0, .force 2 1 (.force 51 19 (.force 34 17 (.force 18 50 (.fork 33 32 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_888000020000 : Winning 29 0x200029 0x888000020000 :=
  nodePacked 35 1 false
    [(0xfbde7350fbd07bd6, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 33 18 34))))),
    (0x4210427040d8400, .force 1 2 (.force 9 13 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 6 7 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_888000040000 : Winning 29 0x200029 0x888000040000 :=
  nodePacked 35 1 false
    [(0x8006, .force 51 19 (.force 37 53 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))))),
    (0x2fff70777f0b7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000070080d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b00000020000 : Winning 29 0x200029 0xb00000020000 :=
  nodePacked 46 1 false
    [(0x5fff0bdedfddcc06, .force 63 42 (.force 12 29 (.force 6 9 (.fork 4 7 8)))),
    (0x21200033d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xa000040000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b00000040000 : Winning 29 0x200029 0xb00000040000 :=
  nodePacked 46 1 false
    [(0x5fff0bdedfdbcc06, .force 63 42 (.force 12 29 (.force 6 9 (.fork 4 7 8)))),
    (0x21200033d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xa000040000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e00000020000 : Winning 29 0x200029 0xe00000020000 :=
  nodePacked 44 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xbfd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xffff0fffffdd4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e00000040000 : Winning 29 0x200029 0xe00000040000 :=
  nodePacked 44 1 false
    [(0x8000000000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x2000bfd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x7fff0fffdfdb4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000000412 : Winning 29 0x200029 0x1000000000412 :=
  nodePacked 22 2 false
    [(0xeffefcffff0ffbc4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 53 37 (.force 60 41 (.force 63 42 (.force 61 62 (.force 57 49 (.force 51 54 (.force 17 34 (.force 19 35 (.fork 25 28 29))))))))),
    (0x1000030000000000, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000008012 : Winning 29 0x200029 0x1000000008012 :=
  nodePacked 51 2 false
    [(0xeff6fcd009057fc4, .force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x1000000ff40a0000, .force 37 53 (.force 63 42 (.force 55 59 (.force 23 43 (.force 22 20 (.fork 7 39 52)))))),
    (0x2500000, .force 17 34 (.force 19 35 (.force 16 18 (.force 63 42 (.force 23 43 (.fork 31 26 27)))))),
    (0x30000800000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 26 31 (.force 24 27 (.fork 28 20 22)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8000002011002,
     True.intro⟩

public theorem win_200029_1000000070000 : Winning 29 0x200029 0x1000000070000 :=
  nodePacked 19 1 false
    [(0x7bfe73de73507bd6, .force 15 10 (.force 63 42 (.force 31 47 (.fork 23 27 43)))),
    (0x84008c218c808400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10000000b0000 : Winning 29 0x200029 0x10000000b0000 :=
  nodePacked 18 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 15 10 (.fork 7 11 52)))))),
    (0xbfd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xfffeffffffd04000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10000000d0000 : Winning 29 0x200029 0x10000000d0000 :=
  nodePacked 17 1 false
    [(0x26002622002006, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 22 20 (.force 55 39 (.fork 4 6 38))))))),
    (0xffd8ffd9ddd0dfd0, .force 25 29 (.force 1 2 (.force 49 33 (.fork 37 13 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10000000e0000 : Winning 29 0x200029 0x10000000e0000 :=
  nodePacked 16 1 false
    [(0x7bfe7bff7bd07bd6, .force 15 10 (.force 63 42 (.fork 31 26 47))),
    (0x400800084008400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8000040000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000001001002 : Winning 29 0x200029 0x1000001001002 :=
  nodePacked 36 2 false
    [(0x7b0eff0ffe8fef04, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 52 20 22))))),
    (0x100000005000d0, .force 37 53 (.force 39 38 (.force 15 10 (.force 63 42 (.force 43 23 (.fork 47 31 35)))))),
    (0x84e000e000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 20 52 (.force 22 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000001001010 : Winning 29 0x200029 0x1000001001010 :=
  nodePacked 36 1 false
    [(0x7000020000500006, .force 63 42 (.force 37 53 (.force 39 38 (.force 15 10 (.force 47 31 (.fork 43 23 35)))))),
    (0xffef1effe0fefc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xc0000800000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 44 32 (.force 38 35 (.fork 37 39 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000001001100 : Winning 29 0x200029 0x1000001001100 :=
  nodePacked 36 1 false
    [(0x70000e0010510006, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 15 10 11))))),
    (0xefef0efee8eeed0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000000000000000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_1000700000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_1000b00000008,
     True.intro⟩

public theorem win_200029_1000001001400 : Winning 29 0x200029 0x1000001001400 :=
  nodePacked 36 1 false
    [(0x5000470020000006, .force 37 53 (.force 38 39 (.force 4 55 (.force 52 20 (.fork 7 6 22))))),
    (0x2bdeb8efde0febd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd00000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x8420000000000000, .force 1 2 (.force 9 13 (.force 41 61 (.force 60 22 (.force 40 20 (.force 44 32 (.force 35 38 (.force 51 19 (.fork 57 25 54)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
