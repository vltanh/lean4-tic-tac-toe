module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200051_6000400100 : Winning 29 0x200051 0x6000400100 :=
  nodePacked 3 1 false
    [(0x14000004004002, .force 7 5 (.force 15 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8420, .force 1 2 (.force 9 12 (.force 41 61 (.force 25 57 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))),
    (0xffebff0ffb9f3a00, .force 2 1 (.force 10 14 (.fork 5 7 15)))]
    [2, 7, 36, 39] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_20040090c0_1004000604800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200059_6000400180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200059_7000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200059_e000400100,
     True.intro⟩

public theorem win_200051_14000400020 : Winning 29 0x200051 0x14000400020 :=
  nodePacked 26 1 false
    [(0x12000000100020a, .force 16 31 (.force 48 32 (.force 15 37 (.force 42 63 (.force 10 58 (.force 14 2 (.fork 12 8 13))))))),
    (0x8400040000004004, .force 16 31 (.force 12 8 (.force 3 9 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.fork 24 27 36)))))))),
    (0x7adefabffa9fa880, .force 12 8 (.force 42 63 (.force 10 58 (.force 2 14 (.fork 3 1 9))))),
    (0x1100, .force 16 31 (.force 48 32 (.force 42 63 (.force 10 58 (.force 2 14 (.force 3 1 (.force 18 33 (.force 17 19 (.fork 34 50 51))))))))),
    (0x1000000000400, .force 31 16 (.force 12 8 (.force 63 42 (.force 15 47 (.force 3 9 (.force 11 7 (.force 56 41 (.force 43 23 (.force 27 59 (.force 25 24 (.fork 29 17 46)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200051_70000000002 : Winning 29 0x200051 0x70000000002 :=
  nodePacked 43 2 false
    [(0xff2f508cff0fdd0c, .force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x8020008002a0, .force 12 8 (.force 38 55 (.force 22 54 (.force 25 51 (.force 29 17 (.force 28 19 (.force 31 30 (.force 16 26 (.force 24 20 (.fork 48 32 36)))))))))),
    (0xd0205300502000, .force 5 7 (.force 15 10 (.force 12 8 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 3 9 23))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200051_e0000000002 : Winning 29 0x200051 0xe0000000002 :=
  nodePacked 40 2 false
    [(0xef3ff0bfff0fffac, .force 38 55 (.force 20 60 (.fork 22 23 54))),
    (0x1000000000500000, .force 5 7 (.force 37 53 (.force 15 10 (.force 38 55 (.force 26 48 (.force 14 50 (.fork 12 8 13))))))),
    (0xc0004000800000, .force 12 8 (.force 20 60 (.force 36 52 (.force 48 24 (.fork 32 16 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200051_400040004400 : Winning 29 0x200051 0x400040004400 :=
  nodePacked 62 1 false
    [(0x3f0fbbbfbf9fbbaa, .force 38 55 (.force 22 54 (.fork 42 2 63))),
    (0x8000040000400004, .force 38 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 9 3 (.force 13 1 (.fork 25 49 51))))))),
    (0xf0004000000000, .force 12 8 (.force 42 63 (.force 2 22 (.fork 3 1 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200051_804000400100 : Winning 29 0x200051 0x804000400100 :=
  nodePacked 3 1 false
    [(0x6, .force 5 7 (.force 9 12 (.force 15 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50))))))))))),
    (0x1000200000c4a0, .force 1 2 (.force 9 12 (.force 41 61 (.force 25 57 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))),
    (0xffef7f9fff9f3a00, .force 2 1 (.force 5 7 (.fork 10 14 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200051_1004000400100 : Winning 29 0x200051 0x1004000400100 :=
  nodePacked 41 1 false
    [(0x2000000000000002, .force 5 7 (.force 37 53 (.force 45 33 (.force 15 10 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))),
    (0xc, .force 5 7 (.force 37 53 (.force 1 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0xa0, .force 1 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 2 (.force 12 9 (.force 44 28 (.force 32 36 (.force 37 47 (.force 33 45 (.force 17 49 (.fork 34 35 51)))))))))))),
    (0x10202020003200, .force 1 61 (.force 2 3 (.force 10 14 (.fork 5 7 15)))),
    (0xdfeedd9fdf9fcc00, .force 1 61 (.force 5 7 (.force 9 13 (.fork 3 2 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200051_20004000400100 : Winning 29 0x200051 0x20004000400100 :=
  nodePacked 60 1 false
    [(0x2000000000e, .force 40 20 (.force 5 7 (.force 15 10 (.force 30 45 (.force 63 42 (.force 62 61 (.force 46 14 (.force 29 12 (.fork 31 28 47))))))))),
    (0xa0, .force 40 20 (.force 42 63 (.force 41 43 (.force 1 61 (.force 3 2 (.force 12 9 (.force 44 28 (.force 32 36 (.force 37 47 (.force 33 45 (.fork 48 16 18))))))))))),
    (0x7cbb99bb99f0200, .force 5 7 (.force 10 15 (.force 2 14 (.force 63 42 (.force 61 62 (.fork 1 3 41)))))),
    (0x1000200000cc00, .force 40 20 (.force 42 63 (.force 41 43 (.force 1 61 (.force 3 2 (.force 9 12 (.fork 5 7 13))))))),
    (0x4804400446003000, .force 40 20 (.force 5 7 (.force 10 15 (.force 42 63 (.force 41 43 (.force 1 61 (.fork 2 3 14))))))),
    (0xa000040000000000, .force 20 40 (.force 5 7 (.force 10 15 (.force 2 14 (.force 3 1 (.force 12 9 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200051_4000400000004400 : Winning 29 0x200051 0x4000400000004400 :=
  nodePacked 30 1 false
    [(0xbb2bbf8fbf0fbb0e, .force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x4140030009000a0, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 28 31 (.fork 22 19 54)))))),
    (0xc0000000400000, .force 5 7 (.force 12 8 (.force 9 3 (.force 1 13 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))),
    (0x4000000000, .force 5 7 (.force 12 8 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200051_8000004000400100 : Winning 29 0x200051 0x8000004000400100 :=
  nodePacked 41 1 false
    [(0x200000000000100e, .force 5 7 (.force 37 53 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 52 36 (.fork 48 26 56)))))))),
    (0x80, .force 1 61 (.force 3 2 (.force 9 12 (.force 5 13 (.force 37 53 (.force 15 10 (.force 48 26 (.fork 33 18 45)))))))),
    (0x5feb7d9f7b9f0200, .force 5 7 (.force 10 15 (.force 2 14 (.fork 1 3 61)))),
    (0x1480208400cc00, .force 1 61 (.force 3 2 (.force 9 12 (.fork 5 7 13)))),
    (0x2000, .force 1 61 (.force 3 2 (.force 9 12 (.force 5 7 (.force 37 53 (.force 15 10 (.force 48 26 (.fork 33 18 45))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_204200003_8000022000020004,
     True.intro⟩

public theorem win_200061_2480002 : Winning 29 0x200061 0x2480002 :=
  nodePacked 28 2 false
    [(0x7bde7bdee9967b9c, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x8420800004008400, .force 4 7 (.force 12 8 (.force 60 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))),
    (0x2100010000, .force 10 15 (.force 14 2 (.force 42 63 (.force 26 58 (.force 38 50 (.fork 4 7 55)))))),
    (0x40000000000, .force 4 7 (.force 15 10 (.force 37 53 (.force 26 48 (.force 38 55 (.force 14 50 (.fork 12 8 13))))))),
    (0x1000000000000, .force 4 7 (.force 38 55 (.force 12 8 (.force 60 44 (.force 20 40 (.force 36 52 (.fork 37 39 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_12400002 : Winning 29 0x200061 0x12400002 :=
  nodePacked 19 2 false
    [(0x7bde7bdee9967b9c, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x421800104018400, .force 4 7 (.force 38 55 (.force 12 8 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 3 9 35))))))),
    (0x8000042000000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 51 35 (.force 9 12 (.force 17 34 (.force 27 39 (.force 31 23 (.fork 16 18 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_2002002002 : Winning 29 0x200061 0x2002002002 :=
  nodePacked 49 2 false
    [(0x440500048404c404, .force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.fork 12 8 9))))))),
    (0x3b187b9b79db1b08, .force 10 15 (.force 14 2 (.force 42 63 (.force 26 58 (.force 38 50 (.fork 4 7 55)))))),
    (0x10, .force 10 15 (.force 14 2 (.force 42 63 (.force 26 58 (.force 38 50 (.force 54 22 (.force 34 46 (.force 51 17 (.force 60 57 (.force 40 20 (.force 41 43 (.force 35 44 (.force 32 33 (.fork 16 31 48)))))))))))))),
    (0x80, .force 10 15 (.force 14 2 (.force 42 63 (.force 26 58 (.force 38 50 (.force 4 55 (.force 34 46 (.force 51 17 (.force 12 8 (.force 3 9 (.force 35 19 (.force 32 33 (.fork 16 31 48))))))))))))),
    (0x60004000000000, .force 4 7 (.force 12 8 (.force 3 9 (.force 10 15 (.force 2 14 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))))),
    (0x8000840000000000, .force 4 7 (.force 38 55 (.force 22 54 (.force 8 12 (.force 10 15 (.force 14 2 (.force 11 9 (.force 26 50 (.force 41 56 (.force 60 3 (.fork 20 23 40))))))))))),
    (0x80000000000000, .force 10 15 (.force 14 2 (.force 42 63 (.force 26 58 (.force 38 50 (.force 4 7 (.force 34 46 (.force 51 17 (.force 12 8 (.force 3 9 (.force 35 19 (.force 32 33 (.fork 16 31 48)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_2000000b000 : Winning 29 0x200061 0x2000000b000 :=
  nodePacked 14 1 false
    [(0x3f0ff9cfff8f0b0a, .force 2 10 (.force 7 4 (.force 37 53 (.force 22 52 (.fork 42 62 63))))),
    (0x40000000404, .force 4 7 (.force 38 55 (.force 22 54 (.force 26 50 (.force 16 31 (.force 18 30 (.force 19 17 (.force 28 25 (.fork 20 23 24))))))))),
    (0x80000000000090, .force 2 10 (.force 42 63 (.force 22 62 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x4070003000500000, .force 4 7 (.force 10 2 (.force 38 55 (.force 26 50 (.fork 42 58 63))))),
    (0x8000000000000000, .force 4 7 (.force 2 10 (.force 38 55 (.force 22 54 (.force 26 50 (.force 30 18 (.fork 62 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_20002000202 : Winning 29 0x200061 0x20002000202 :=
  nodePacked 57 2 false
    [(0x79de79de79de799c, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x421802184018400, .force 4 7 (.force 42 63 (.force 38 55 (.force 34 46 (.force 51 17 (.fork 54 22 60)))))),
    (0x8000040000000000, .force 15 10 (.force 37 53 (.force 4 7 (.force 38 55 (.force 39 36 (.force 51 27 (.fork 54 22 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_20200020002 : Winning 29 0x200061 0x20200020002 :=
  nodePacked 49 2 false
    [(0xff55fd9dfdddce0c, .force 37 53 (.force 4 7 (.force 12 8 (.force 25 13 (.fork 38 51 55))))),
    (0x88004002003190, .force 37 53 (.force 42 63 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20000000000000, .force 4 7 (.force 38 55 (.force 12 8 (.force 15 10 (.force 13 14 (.fork 25 37 51))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_242003_80000000b0008,
     True.intro⟩

public theorem win_200061_24002001000 : Winning 29 0x200061 0x24002001000 :=
  nodePacked 51 1 false
    [(0x79d62996d9de699e, .force 37 53 (.force 42 63 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400, .force 53 37 (.force 63 42 (.force 58 48 (.force 59 55 (.force 57 56 (.force 60 54 (.fork 61 49 62))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 48 58 (.force 49 50 (.force 57 61 (.force 54 60 (.fork 55 52 59))))))),
    (0x421c02120010000, .force 7 4 (.force 15 10 (.force 39 27 (.force 55 23 (.fork 63 42 59))))),
    (0x4000000, .force 17 34 (.force 7 4 (.force 37 53 (.force 22 52 (.force 10 15 (.force 42 63 (.fork 2 14 62))))))),
    (0x8000040000000000, .force 34 17 (.force 7 4 (.force 37 53 (.force 22 52 (.force 15 10 (.force 39 27 (.fork 23 20 55)))))))]
    [9, 35, 44, 57] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_268001_1022204000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_268001_1022004000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_268001_101022004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_268001_1222004000000,
     True.intro⟩

public theorem win_200061_24800001000 : Winning 29 0x200061 0x24800001000 :=
  nodePacked 44 1 false
    [(0x7bd6698778de6b9e, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4008400, .force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.force 40 60 (.force 32 36 (.fork 42 47 63))))))),
    (0x401801081010000, .force 15 10 (.force 7 4 (.force 3 11 (.force 2 1 (.force 42 63 (.force 22 62 (.fork 37 52 53))))))),
    (0x20002000000000, .force 15 10 (.force 7 4 (.force 3 11 (.force 2 1 (.force 42 63 (.force 22 62 (.force 23 20 (.force 39 55 (.force 51 27 (.force 34 17 (.force 18 50 (.force 26 30 (.force 16 31 (.fork 48 32 33)))))))))))))),
    (0x40000000000, .force 15 10 (.force 7 4 (.force 11 3 (.force 37 53 (.force 22 52 (.force 20 23 (.force 40 60 (.force 32 36 (.fork 48 16 26))))))))),
    (0x8000000000000000, .force 15 10 (.force 7 4 (.force 11 3 (.force 37 53 (.force 22 52 (.force 48 26 (.force 32 16 (.force 40 36 (.fork 20 23 60)))))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100400448_842000200001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100400448_8000842000000001,
     True.intro⟩

public theorem win_200061_e0000001000 : Winning 29 0x200061 0xe0000001000 :=
  nodePacked 40 1 false
    [(0xef3fe03fef0fef0e, .force 4 7 (.force 38 55 (.force 20 60 (.fork 22 23 54)))),
    (0xc000c000000090, .force 20 60 (.force 37 53 (.force 22 23 (.force 15 10 (.force 26 48 (.force 16 31 (.force 18 30 (.force 19 17 (.fork 28 24 25))))))))),
    (0x1000000000100000, .force 4 7 (.force 37 53 (.force 10 15 (.force 14 2 (.force 38 55 (.force 26 50 (.force 16 31 (.force 32 48 (.fork 36 39 44))))))))),
    (0xc00000, .force 4 7 (.force 55 38 (.force 53 37 (.force 52 54 (.fork 20 36 60))))),
    (0x100010000000, .force 4 7 (.force 38 55 (.force 22 54 (.fork 20 23 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_124000001000 : Winning 29 0x200061 0x124000001000 :=
  nodePacked 35 1 false
    [(0x6bd6698768de6b9e, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4008400, .force 7 4 (.force 37 53 (.force 22 52 (.force 42 63 (.force 47 32 (.force 39 43 (.fork 23 20 55))))))),
    (0x421043081010000, .force 7 4 (.force 15 10 (.force 3 11 (.force 51 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))),
    (0x8000800000000000, .force 7 4 (.force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 33 34 (.fork 3 11 18)))))))]
    [25, 28, 51, 60] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_260801_101022004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_260801_111020004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_260801_101020004008000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_260801_1101020004000000,
     True.intro⟩

public theorem win_200061_2020000020002 : Winning 29 0x200061 0x2020000020002 :=
  nodePacked 33 2 false
    [(0x59dc79dcfbdc7b9c, .force 37 53 (.force 42 63 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x8000840000008400, .force 53 37 (.force 4 7 (.force 12 8 (.force 55 38 (.force 52 54 (.force 36 20 (.force 48 24 (.fork 3 9 18)))))))),
    (0x2621002104010000, .force 4 7 (.force 38 55 (.force 10 15 (.force 2 14 (.force 42 63 (.fork 22 54 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_8024000001000 : Winning 29 0x200061 0x8024000001000 :=
  nodePacked 25 1 false
    [(0x200000000a60e, .force 17 29 (.force 7 4 (.force 37 53 (.force 22 52 (.force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27)))))))),
    (0xddd0ed17f5df0990, .force 10 15 (.force 37 53 (.force 13 49 (.force 1 9 (.fork 2 3 14))))),
    (0x2225008008004000, .force 17 29 (.force 7 4 (.force 15 10 (.force 3 11 (.force 1 2 (.force 49 33 (.fork 13 9 37))))))),
    (0x2000000000, .force 29 17 (.force 4 7 (.force 10 15 (.force 42 63 (.force 26 58 (.force 31 16 (.force 28 30 (.force 27 24 (.fork 19 22 23)))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_291001_1048004002000000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_291001_1208004002000000,
     True.intro⟩

public theorem win_200061_40020000001400 : Winning 29 0x200061 0x40020000001400 :=
  nodePacked 48 1 false
    [(0x7b9ed9ddffdfeb9e, .force 53 37 (.fork 63 42 58)),
    (0x8400240200000000, .force 16 32 (.force 26 31 (.fork 37 15 53))),
    (0x20002000000000, .force 32 16 (.force 4 7 (.force 55 38 (.force 63 42 (.force 51 59 (.force 34 17 (.force 50 49 (.force 18 2 (.fork 33 3 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_200000002000202 : Winning 29 0x200061 0x200000002000202 :=
  nodePacked 41 2 false
    [(0x59dc79de79de799c, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xa403842184010400, .force 4 7 (.force 38 55 (.force 22 54 (.force 60 3 (.fork 20 23 40))))),
    (0x20000000008000, .force 4 7 (.force 12 8 (.force 38 55 (.force 44 35 (.force 60 28 (.fork 22 3 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_200020002000002 : Winning 29 0x200061 0x200020002000002 :=
  nodePacked 9 2 false
    [(0xfdfffdfffddfec04, .force 4 7 (.fork 12 3 8)),
    (0x1198, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_8000000002000012 : Winning 29 0x200061 0x8000000002000012 :=
  nodePacked 22 2 false
    [(0x6ffed6de31027b84, .force 20 23 (.force 60 40 (.force 15 10 (.force 30 45 (.force 26 18 (.force 16 31 (.fork 48 32 37))))))),
    (0x200040000008, .force 37 53 (.force 52 7 (.force 15 10 (.force 48 26 (.force 16 32 (.force 60 56 (.fork 20 23 40))))))),
    (0xc008400, .force 20 23 (.force 37 53 (.force 52 7 (.force 38 54 (.force 60 40 (.force 48 56 (.force 16 32 (.force 24 28 (.fork 36 12 39))))))))),
    (0x901809d0000, .force 37 53 (.force 52 7 (.force 15 10 (.force 48 26 (.force 60 56 (.force 45 30 (.fork 41 3 33))))))),
    (0x1002000000000, .force 20 23 (.force 54 38 (.force 60 40 (.force 51 57 (.force 34 17 (.force 10 15 (.force 2 14 (.force 50 18 (.fork 62 42 58))))))))),
    (0x1000000000000000, .force 20 23 (.force 37 53 (.force 7 52 (.force 15 10 (.force 3 11 (.force 48 26 (.force 16 32 (.force 24 28 (.fork 12 9 36)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_8000000002000082 : Winning 29 0x200061 0x8000000002000082 :=
  nodePacked 22 2 false
    [(0x6f7ed65e31027b14, .force 20 23 (.force 15 10 (.force 60 40 (.force 30 45 (.force 26 18 (.force 16 31 (.fork 48 32 37))))))),
    (0x10000900c09c0008, .force 37 53 (.force 38 54 (.force 39 36 (.force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.force 34 46 (.fork 51 17 27))))))))),
    (0x400, .force 20 23 (.force 37 53 (.force 38 54 (.force 55 4 (.force 36 39 (.force 40 60 (.force 32 44 (.force 48 16 (.force 12 24 (.force 3 9 (.force 18 33 (.fork 26 15 30)))))))))))),
    (0x100010c018000, .force 20 23 (.force 53 37 (.force 54 38 (.force 60 40 (.force 3 41 (.force 12 9 (.force 57 51 (.force 4 8 (.fork 52 36 55))))))))),
    (0x8020a000000000, .force 54 38 (.force 10 15 (.force 2 14 (.force 62 42 (.force 50 58 (.force 34 18 (.force 51 17 (.force 60 57 (.fork 20 23 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200068_4004400200 : Winning 29 0x200068 0x4004400200 :=
  nodePacked 0 1 false
    [(0x6, .force 7 4 (.fork 15 10 11)),
    (0xfffbffbfbb9b3990, .force 2 1 (.fork 10 14 15)),
    (0x8400, .force 1 2 (.force 4 7 (.force 8 12 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 25 59 (.fork 17 29 49)))))))))]
    [14, 18, 30, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200069_4004404200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200069_4004440200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200069_4044400200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200069_4004004400200,
     True.intro⟩

public theorem win_200068_4004404000 : Winning 29 0x200068 0x4004404000 :=
  nodePacked 50 0 false
    [(0x102, .force 37 53 (.force 7 4 (.force 15 11 (.force 9 12 (.force 0 10 (.force 42 63 (.force 32 47 (.force 48 16 (.force 18 33 (.force 34 2 (.fork 51 17 49))))))))))),
    (0x4, .force 7 4 (.force 37 53 (.force 15 11 (.force 9 12 (.force 1 13 (.force 0 10 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45))))))))))),
    (0x400, .force 7 4 (.force 37 53 (.force 15 11 (.force 9 12 (.force 1 13 (.force 0 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45))))))))))),
    (0x800, .force 4 7 (.force 37 53 (.force 12 9 (.force 0 8 (.force 10 15 (.force 2 1 (.force 18 34 (.force 48 33 (.force 36 24 (.force 32 16 (.fork 42 47 63))))))))))),
    (0x8000002003000, .force 7 4 (.force 53 37 (.force 15 11 (.force 0 10 (.force 2 1 (.force 18 34 (.force 48 33 (.fork 63 42 58)))))))),
    (0x100020000008000, .force 4 7 (.force 37 53 (.force 12 9 (.force 0 8 (.force 2 1 (.force 18 34 (.force 48 33 (.force 32 16 (.fork 42 47 63))))))))),
    (0xfef3fdbfb99b0000, .force 7 4 (.force 15 11 (.force 9 12 (.force 1 13 (.fork 0 2 10)))))]
    [0, 4, 7, 9, 18, 30] (by decide +kernel)
    ⟨moveForcesPacked 7 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 12 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_214311000_1000083040009)),
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_243002_1000200000209,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_24b002_1000200004029),
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_243002_2001000200000009,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_243002_1000200010009,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_243002_1000300000009,
     True.intro⟩

public theorem win_200068_4004440000 : Winning 29 0x200068 0x4004440000 :=
  nodePacked 30 0 false
    [(0x405, .force 7 4 (.force 15 11 (.force 37 53 (.force 45 60 (.force 41 33 (.force 1 61 (.fork 9 12 13))))))),
    (0xfefbfdbfbb9b0102, .force 7 4 (.force 15 11 (.force 12 9 (.force 10 0 (.fork 14 2 13))))),
    (0x890, .force 37 53 (.force 9 12 (.force 1 13 (.force 0 2 (.force 41 61 (.force 45 33 (.fork 15 10 60))))))),
    (0x1200, .force 7 4 (.force 15 11 (.force 37 53 (.force 45 60 (.force 41 33 (.force 1 61 (.fork 0 2 10))))))),
    (0x10002000000a000, .force 4 7 (.force 12 9 (.force 0 8 (.force 2 1 (.force 63 42 (.force 46 29 (.fork 14 10 62)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_290108_1000001001011,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_290108_1001000001011,
     True.intro⟩

public theorem win_200068_4044400000 : Winning 29 0x200068 0x4044400000 :=
  nodePacked 18 0 false
    [(0x4000040000008d95, .force 37 53 (.force 33 48 (.force 9 12 (.force 13 1 (.force 25 49 (.fork 41 45 57)))))),
    (0x8000002003202, .force 7 4 (.force 53 37 (.force 48 33 (.force 15 11 (.force 63 58 (.fork 0 10 42)))))),
    (0xbff3fbbfb99b0000, .force 7 4 (.force 9 12 (.force 1 13 (.force 0 2 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_210098_1001100001001,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_210098_1000101001001,
     True.intro⟩

public theorem win_200068_4004004400000 : Winning 29 0x200068 0x4004004400000 :=
  nodePacked 14 0 false
    [(0xfffbffbfbb9b0507, .force 12 9 (.force 7 4 (.fork 15 11 13))),
    (0x8890, .force 9 12 (.force 1 13 (.fork 2 0 10))),
    (0x3200, .force 7 4 (.force 15 11 (.fork 10 0 2)))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201a20_100020007000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201a20_10002000e000000,
     True.intro⟩

public theorem win_200083_78 : Winning 29 0x200083 0x78 :=
  nodePacked 51 2 false
    [(0x800098002900104, .force 17 34 (.force 49 33 (.force 61 41 (.force 57 53 (.force 60 54 (.fork 63 42 62)))))),
    (0x777f07ffd0fec00, .force 63 42 (.force 55 59 (.force 23 39 (.force 61 41 (.force 60 62 (.fork 20 22 40)))))),
    (0xd080060000400000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0x2000000000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 42 63 (.fork 37 13 47)))))))]
    [9, 12] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_288003_200070008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_288003_1000000070008,
     True.intro⟩

public theorem win_200083_10002000400004 : Winning 29 0x200083 0x10002000400004 :=
  nodePacked 25 3 false
    [(0x7767fb8bdd8dee68, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20001010, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15)))))),
    (0x8888005400120100, .force 41 61 (.force 9 57 (.force 5 13 (.force 15 10 (.force 3 11 (.fork 6 4 12))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_341001_8001000200800008,
     True.intro⟩

public theorem win_200083_10002000400008 : Winning 29 0x200083 0x10002000400008 :=
  nodePacked 25 2 false
    [(0xd888c44500020004, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 4 6 12)))))),
    (0x20001010, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15)))))),
    (0x2767399add9def60, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12)))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_341001_1001000200400008,
     True.intro⟩

public theorem win_200083_10002000400800 : Winning 29 0x200083 0x10002000400800 :=
  nodePacked 12 2 false
    [(0x66c, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 57 (.fork 3 2 6)))))),
    (0xffefffdfff9fe000, .force 4 8 (.force 6 5 (.fork 3 2 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200083_10042000400000 : Winning 29 0x200083 0x10042000400000 :=
  nodePacked 25 2 false
    [(0x2000000000008, .force 17 29 (.force 51 34 (.force 38 12 (.force 4 55 (.force 5 6 (.force 9 13 (.fork 41 57 61))))))),
    (0xbfe07bd0dd90ff70, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x400d000e000f0000, .force 2 3 (.force 41 61 (.force 9 57 (.force 5 13 (.force 6 4 (.fork 10 14 15))))))]
    [2, 29, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_341001_8001000200800008,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_603011_2042002800100),
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_341001_8021000200000008,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_341001_8401000200000008,
     True.intro⟩

public theorem win_200089_2002022000 : Winning 29 0x200089 0x2002022000 :=
  nodePacked 49 1 false
    [(0x7000200020500006, .force 15 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))),
    (0xffdd0dfdd8ddf70, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x30000000000, .force 15 11 (.force 5 10 (.force 4 6 (.force 55 38 (.force 63 42 (.fork 23 39 43)))))),
    (0xc0000000000, .force 15 11 (.force 5 10 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))),
    (0x8000000000000000, .force 1 2 (.force 11 15 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 56 26 (.force 48 52 (.force 32 16 (.force 36 44 (.fork 24 8 12)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_2002102000 : Winning 29 0x200089 0x2002102000 :=
  nodePacked 49 1 false
    [(0x7775701e75474676, .force 63 42 (.force 23 43 (.force 39 55 (.force 15 11 (.force 27 51 (.fork 31 19 47)))))),
    (0x88888cc100800100, .force 1 2 (.force 33 17 (.force 18 48 (.force 41 61 (.force 11 15 (.force 26 56 (.fork 22 30 60))))))),
    (0x88089800, .force 1 2 (.force 17 33 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 51 34 59)))))),
    (0x30000000000, .force 15 11 (.force 5 10 (.force 4 6 (.force 55 38 (.force 63 42 (.fork 23 39 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_2002800004 : Winning 29 0x200089 0x2002800004 :=
  nodePacked 41 1 false
    [(0x6ffdf0dffd0fdf72, .force 42 63 (.force 40 43 (.fork 60 20 22))),
    (0x90000d0000500000, .force 15 11 (.force 1 61 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040800a_4200200810,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040800a_80004200200800,
     True.intro⟩

public theorem win_200089_2002802000 : Winning 29 0x200089 0x2002802000 :=
  nodePacked 49 1 false
    [(0x2, .force 15 11 (.force 5 10 (.force 4 6 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 48 50 (.force 32 16 (.fork 33 18 35)))))))))),
    (0x3000220020400004, .force 15 11 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 51 50 (.force 17 34 (.fork 18 19 33))))))))),
    (0xffdd0dfdd0fdf70, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xc0000d0000100000, .force 1 2 (.force 33 17 (.force 18 48 (.force 41 61 (.force 11 15 (.force 26 56 (.fork 22 30 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_2082002000 : Winning 29 0x200089 0x2082002000 :=
  nodePacked 49 1 false
    [(0x7000200020500006, .force 63 42 (.force 15 11 (.force 5 10 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0xffdd1df5d0fdf70, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xc0000800000, .force 1 2 (.force 33 17 (.force 18 48 (.force 41 61 (.force 22 60 (.force 11 15 (.fork 26 30 56))))))),
    (0x20000000000, .force 15 11 (.force 5 10 (.force 4 6 (.force 55 38 (.force 63 42 (.fork 23 39 43)))))),
    (0x8000000000000000, .force 1 2 (.force 33 17 (.force 48 18 (.force 41 61 (.force 60 22 (.force 56 52 (.fork 11 15 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_2402002000 : Winning 29 0x200089 0x2402002000 :=
  nodePacked 49 1 false
    [(0x7000000000500226, .force 63 42 (.force 15 11 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))),
    (0xffdf8dbfd0fdd50, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000050000800000, .force 1 2 (.force 33 17 (.force 18 48 (.force 41 61 (.force 11 15 (.force 26 56 (.fork 22 30 60))))))),
    (0x20000000000, .force 15 11 (.force 5 10 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_12002002000 : Winning 29 0x200089 0x12002002000 :=
  nodePacked 49 1 false
    [(0x3000220020400006, .force 11 15 (.force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 48 33 50))))))))),
    (0xffdd0dfdd0fdf70, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xc0000c0000900000, .force 1 2 (.force 33 17 (.force 18 48 (.force 41 61 (.force 11 15 (.force 26 56 (.fork 22 30 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_1000000400014 : Winning 29 0x200089 0x1000000400014 :=
  nodePacked 51 1 false
    [(0x3776f37ff71f7762, .force 15 11 (.force 39 27 (.force 23 55 (.fork 63 42 43)))),
    (0x4000000000008800, .force 42 63 (.force 34 17 (.force 35 19 (.force 32 33 (.force 38 46 (.force 41 44 (.force 43 40 (.fork 47 37 39)))))))),
    (0x8880088008800000, .force 17 34 (.force 25 29 (.force 12 38 (.force 15 11 (.force 13 14 (.force 37 49 (.fork 5 10 53)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_288009_40000411004,
     True.intro⟩

public theorem win_200089_1000000400810 : Winning 29 0x200089 0x1000000400810 :=
  nodePacked 51 1 false
    [(0x3776f07ff71ff762, .force 63 42 (.force 23 43 (.fork 55 39 59))),
    (0x4000000000000004, .force 42 63 (.force 34 17 (.force 35 19 (.force 32 33 (.force 37 47 (.force 53 5 (.force 38 46 (.force 36 39 (.fork 44 40 41))))))))),
    (0x8880098008800000, .force 1 2 (.force 17 34 (.force 19 35 (.force 25 29 (.force 41 61 (.force 9 57 (.fork 12 6 38))))))),
    (0x60000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 26 31 (.force 27 24 (.force 15 39 (.force 5 10 (.force 37 53 (.force 13 49 (.fork 12 14 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_1000001001010 : Winning 29 0x200089 0x1000001001010 :=
  nodePacked 36 1 false
    [(0x7000020000500006, .force 15 11 (.force 5 10 (.force 37 53 (.force 39 38 (.force 23 55 (.fork 63 42 43)))))),
    (0xffef1effe0fef60, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xc0000800000, .force 1 2 (.force 15 11 (.force 5 10 (.force 37 53 (.force 41 61 (.fork 22 52 60)))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 15 11 (.force 45 30 (.force 37 33 (.fork 5 10 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_1000001001100 : Winning 29 0x200089 0x1000001001100 :=
  nodePacked 36 1 false
    [(0x76663023fc0fee66, .force 63 42 (.force 23 43 (.force 55 39 (.force 4 38 (.fork 20 22 52))))),
    (0x8898c8cc02900010, .force 1 2 (.force 15 11 (.force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53))))))),
    (0x60000400000, .force 1 2 (.force 15 11 (.force 5 10 (.force 9 13 (.force 37 53 (.force 38 39 (.fork 4 6 55)))))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_602041_2022002002000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_602041_222002002000000,
     True.intro⟩

public theorem win_200089_1000001011000 : Winning 29 0x200089 0x1000001011000 :=
  nodePacked 36 1 false
    [(0xf0000e0000c00002, .force 15 11 (.force 5 10 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x4, .force 15 11 (.force 5 10 (.force 37 53 (.force 52 22 (.fork 4 6 20))))),
    (0xffef1efee0eef70, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_602041_2002002020002,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_602041_2002202020000,
     True.intro⟩

public theorem win_200089_1000001101000 : Winning 29 0x200089 0x1000001101000 :=
  nodePacked 36 1 false
    [(0xff5eff0feece2002, .force 15 11 (.force 5 10 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x20002000008004, .force 63 42 (.force 23 43 (.force 55 39 (.force 38 4 (.force 51 59 (.force 35 19 (.force 34 17 (.force 32 33 (.fork 44 40 41))))))))),
    (0x8000c000004f70, .force 2 1 (.force 42 63 (.force 22 62 (.force 37 52 (.force 32 47 (.force 40 44 (.fork 41 43 60)))))))]
    [16, 28] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_602041_2002002020002,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_602041_2002202000002,
     True.intro⟩

public theorem win_200089_1000001110000 : Winning 29 0x200089 0x1000001110000 :=
  nodePacked 28 1 false
    [(0x6676, .force 63 42 (.force 23 43 (.force 39 55 (.force 15 11 (.force 27 51 (.fork 31 19 47)))))),
    (0xfffeffefeece0100, .force 1 2 (.force 15 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))),
    (0x8800, .force 1 2 (.force 41 61 (.force 60 22 (.force 12 44 (.force 6 9 (.fork 4 5 8))))))]
    [12, 36] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_283001_1000000070008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_283001_1000200070000,
     True.intro⟩

public theorem win_200089_1000001801000 : Winning 29 0x200089 0x1000001801000 :=
  nodePacked 36 1 false
    [(0xf0000f0010510002, .force 15 11 (.force 5 10 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x4, .force 15 11 (.force 5 10 (.force 37 53 (.force 52 22 (.fork 4 6 20))))),
    (0xffef0efee0eef70, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_1000004008010 : Winning 29 0x200089 0x1000004008010 :=
  nodePacked 37 1 false
    [(0x5100001000000006, .force 63 42 (.force 23 43 (.fork 22 20 52))),
    (0x2eeefbcffb8f7f60, .force 22 52 (.force 2 1 (.fork 42 62 63))),
    (0x8010040000500000, .force 53 5 (.force 1 2 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_1000010110000 : Winning 29 0x200089 0x1000010110000 :=
  nodePacked 24 1 false
    [(0x7676, .force 63 42 (.force 23 43 (.force 39 55 (.force 15 11 (.force 27 51 (.fork 31 19 47)))))),
    (0xfffeffffeece0100, .force 1 2 (.force 15 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))),
    (0x8800, .force 63 42 (.force 23 43 (.force 55 39 (.force 4 38 (.force 6 5 (.fork 12 8 9))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_1000011001000 : Winning 29 0x200089 0x1000011001000 :=
  nodePacked 36 1 false
    [(0xe0000e0000c00002, .force 15 11 (.force 5 10 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x4, .force 15 11 (.force 5 10 (.force 37 53 (.force 38 39 (.fork 4 6 55))))),
    (0xffee1efee0eef70, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [16, 20, 44, 60] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_602041_2002202020000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_602041_2002202000002,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_602041_2202202000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_602041_2022202000000,
     True.intro⟩

public theorem win_200089_1000011100000 : Winning 29 0x200089 0x1000011100000 :=
  nodePacked 16 1 false
    [(0x7ffe7bef6ace6776, .force 15 11 (.force 63 42 (.fork 31 26 47))),
    (0x84008800, .force 63 42 (.force 23 43 (.force 55 39 (.force 4 38 (.force 6 5 (.fork 12 8 9)))))),
    (0x8000840000000000, .force 1 2 (.force 41 61 (.force 11 15 (.fork 26 31 56))))]
    [12, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_210089_1000011101000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_210089_1001011100000,
     True.intro⟩

public theorem win_200089_1000101001000 : Winning 29 0x200089 0x1000101001000 :=
  nodePacked 36 1 false
    [(0xf0000f0010510002, .force 15 11 (.force 5 10 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x4, .force 15 11 (.force 5 10 (.force 37 53 (.force 52 22 (.fork 4 6 20))))),
    (0xffef0eeee8eef70, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_1001000001010 : Winning 29 0x200089 0x1001000001010 :=
  nodePacked 24 1 false
    [(0x7000020000400006, .force 15 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 27 25 (.fork 23 19 43)))))),
    (0xfeef1effe0fef60, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000000000800000, .force 1 2 (.force 11 15 (.force 41 61 (.force 26 56 (.force 60 22 (.force 20 40 (.fork 16 28 31))))))),
    (0xc0000000000, .force 15 11 (.force 5 10 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_243001_100020002000a,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_243001_300020000000a,
     True.intro⟩

public theorem win_200089_1001000001100 : Winning 29 0x200089 0x1001000001100 :=
  nodePacked 24 1 false
    [(0x7010000000500016, .force 15 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 23 43 (.fork 27 19 25)))))),
    (0xfeef0effe8fee60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xb0000000000, .force 2 1 (.force 15 11 (.force 42 63 (.force 22 62 (.force 37 52 (.fork 5 10 53)))))),
    (0x40000000000, .force 1 2 (.force 11 15 (.force 41 61 (.force 26 56 (.force 16 31 (.force 20 28 (.fork 60 22 40))))))),
    (0x8000000000000000, .force 1 2 (.force 11 15 (.force 41 61 (.force 26 56 (.force 60 22 (.force 20 40 (.fork 16 28 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_1001000011000 : Winning 29 0x200089 0x1001000011000 :=
  nodePacked 24 1 false
    [(0x7000000000500006, .force 63 42 (.force 15 11 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))),
    (0xffef1effe0eef70, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000080000800000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 56 8 (.fork 11 15 26)))))),
    (0x60000000000, .force 15 11 (.force 5 10 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_1001000100010 : Winning 29 0x200089 0x1001000100010 :=
  nodePacked 52 1 false
    [(0xffceffcffe8f6346, .force 37 22 (.force 15 11 (.fork 5 10 53))),
    (0x20000000008c20, .force 1 2 (.force 41 61 (.fork 22 37 60))),
    (0x2000400000, .force 63 42 (.force 23 43 (.force 39 55 (.force 15 11 (.force 27 51 (.fork 31 19 47))))))]
    [12, 24] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600241_2002002022,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600241_2000002002022,
     True.intro⟩

public theorem win_200089_1001000101000 : Winning 29 0x200089 0x1001000101000 :=
  nodePacked 24 1 false
    [(0x7420402020400726, .force 63 42 (.force 23 43 (.force 39 55 (.force 15 11 (.force 27 51 (.fork 31 19 47)))))),
    (0xbcebbcfde8f6040, .force 2 1 (.force 15 11 (.force 5 10 (.force 42 63 (.force 22 62 (.fork 37 52 53)))))),
    (0x800, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.force 23 43 (.force 55 39 (.force 38 4 (.force 52 37 (.fork 54 6 53))))))))),
    (0x8000, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.fork 38 4 44)))))))),
    (0x40000000000, .force 1 2 (.force 15 11 (.force 5 10 (.force 37 53 (.force 41 61 (.fork 22 52 60)))))),
    (0x8000000000000000, .force 1 2 (.force 15 11 (.force 5 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [4, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_243001_100020002000a,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_243001_3000200020008,
     True.intro⟩

public theorem win_200089_1001000801000 : Winning 29 0x200089 0x1001000801000 :=
  nodePacked 24 1 false
    [(0x7000030000000002, .force 15 11 (.force 5 10 (.force 4 6 (.force 55 38 (.force 63 42 (.force 31 47 (.force 26 16 (.force 27 25 (.fork 51 39 59))))))))),
    (0x40000000004, .force 15 11 (.force 5 10 (.force 37 53 (.force 22 52 (.force 60 41 (.force 30 45 (.force 26 18 (.force 16 31 (.fork 20 28 40))))))))),
    (0x10000000500010, .force 11 15 (.force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 56 8 26)))))),
    (0xfeef0effe0fef60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000080000000000, .force 11 15 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 56 8 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_1001001100000 : Winning 29 0x200089 0x1001001100000 :=
  nodePacked 12 1 false
    [(0x1000000000e666, .force 4 8 (.force 55 38 (.force 63 42 (.fork 23 39 43)))),
    (0xffeeffefeece0900, .force 2 1 (.force 6 9 (.force 10 14 (.fork 5 4 15))))]
    [4, 16, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_1001001100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_1001001110000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_1001011100000,
     True.intro⟩

end TicTacToe.Qubic
