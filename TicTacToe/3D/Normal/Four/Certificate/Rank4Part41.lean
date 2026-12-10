module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200209_20010001002 : Winning 29 0x200209 0x20010001002 :=
  nodePacked 15 2 false
    [(0xefffedffefdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x980, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_120010001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_1000020010001002,
     True.intro⟩

public theorem win_200209_20020000012 : Winning 29 0x200209 0x20020000012 :=
  nodePacked 15 2 false
    [(0xfffffdffdfdf7004, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x9c0, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20020000042 : Winning 29 0x200209 0x20020000042 :=
  nodePacked 15 2 false
    [(0xfffffdffdfdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20020000102 : Winning 29 0x200209 0x20020000102 :=
  nodePacked 15 2 false
    [(0xfefffdffdbdf6004, .force 5 10 (.force 7 11 (.fork 6 4 12))),
    (0x1000000000018d0, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4000420, .force 63 42 (.force 43 23 (.force 47 31 (.force 11 7 (.force 39 35 (.fork 27 51 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20020001002 : Winning 29 0x200209 0x20020001002 :=
  nodePacked 15 2 false
    [(0x7fffbdffdfdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x400000000980, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8000020020001002,
     True.intro⟩

public theorem win_200209_20040000042 : Winning 29 0x200209 0x20040000042 :=
  nodePacked 15 2 false
    [(0xfffffdffbfdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20040001002 : Winning 29 0x200209 0x20040001002 :=
  nodePacked 15 2 false
    [(0xfffffdffbfdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))),
    (0x980, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20080000042 : Winning 29 0x200209 0x20080000042 :=
  nodePacked 51 2 false
    [(0x7f7539b97ddd6ca4, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x2404602021110, .force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))),
    (0x8080800000008000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 28 22 (.force 20 24 (.force 60 40 (.fork 12 38 44)))))))),
    (0x40000000000, .force 17 34 (.force 25 29 (.force 38 12 (.force 19 35 (.force 16 18 (.force 28 22 (.force 24 20 (.force 26 27 (.force 50 14 (.fork 48 32 49))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20080001002 : Winning 29 0x200209 0x20080001002 :=
  nodePacked 15 2 false
    [(0xfffffdff7fdf6054, .force 10 5 (.fork 11 7 8)),
    (0x20, .force 11 7 (.force 8 10 (.force 42 63 (.force 59 25 (.force 27 43 (.force 51 39 (.force 34 17 (.force 35 19 (.force 33 32 (.force 18 48 (.force 2 50 (.force 22 62 (.force 30 26 (.force 60 45 (.fork 20 23 40))))))))))))))),
    (0x980, .force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_20080001402,
     True.intro⟩

public theorem win_200209_20100000042 : Winning 29 0x200209 0x20100000042 :=
  nodePacked 15 2 false
    [(0xfffffdfeffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20100001002 : Winning 29 0x200209 0x20100001002 :=
  nodePacked 15 2 false
    [(0xfffffdfeffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x980, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20200000042 : Winning 29 0x200209 0x20200000042 :=
  nodePacked 15 2 false
    [(0xfffdddddffdd7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [17, 37, 45, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_20200020042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_22200000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_220200000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_2020200000042,
     True.intro⟩

public theorem win_200209_20200001002 : Winning 29 0x200209 0x20200001002 :=
  nodePacked 37 2 false
    [(0x7fdc39dc5bdc69d4, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 11 7 (.force 8 10 (.force 25 59 (.force 49 13 (.force 51 50 (.fork 17 29 34)))))))))),
    (0xc00020000400, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x8001040180010000, .force 5 53 (.force 15 10 (.force 7 11 (.force 4 6 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))))]
    [15, 17, 26, 49] (by decide +kernel)
    ⟨moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 43 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004218018_1004080400023)),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_202200009_1020000000222,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_202200009_1024000000202,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_202200009_1020000002202,
     True.intro⟩

public theorem win_200209_20400000042 : Winning 29 0x200209 0x20400000042 :=
  nodePacked 15 2 false
    [(0xfffffdfbffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20400001002 : Winning 29 0x200209 0x20400001002 :=
  nodePacked 15 2 false
    [(0xfffffdfbffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20800000042 : Winning 29 0x200209 0x20800000042 :=
  nodePacked 15 2 false
    [(0xffffedb7ffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))]
    [38, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_24800000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_120800000042,
     True.intro⟩

public theorem win_200209_20800001002 : Winning 29 0x200209 0x20800001002 :=
  nodePacked 15 2 false
    [(0xffffedb7ffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [38, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_24800001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_120800001002,
     True.intro⟩

public theorem win_200209_21000000042 : Winning 29 0x200209 0x21000000042 :=
  nodePacked 15 2 false
    [(0xfffffdefffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_21000001002 : Winning 29 0x200209 0x21000001002 :=
  nodePacked 48 2 false
    [(0x7fde39ce5bde69d4, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0x8020c40000008420, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0x1a0010000, .force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))),
    (0x4000000, .force 32 16 (.force 33 18 (.force 35 34 (.force 63 42 (.force 43 23 (.force 47 39 (.force 15 31 (.force 10 5 (.fork 11 7 8))))))))),
    (0x2000000000, .force 16 32 (.force 33 18 (.force 26 31 (.force 42 63 (.force 10 58 (.force 11 8 (.fork 15 5 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_22000000042 : Winning 29 0x200209 0x22000000042 :=
  nodePacked 15 2 false
    [(0xffffddddffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x530, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x80, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.force 11 59 (.fork 10 5 8)))))))]
    [11, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_22000000842,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_22200000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_222000000042,
     True.intro⟩

public theorem win_200209_22000001002 : Winning 29 0x200209 0x22000001002 :=
  nodePacked 15 2 false
    [(0xffffddddffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x520, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x80, .force 10 5 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 8 59)))))))]
    [11, 33, 45] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 10 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 58 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_100400710d001_100c003008212010))))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_22200001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_222000001002,
     True.intro⟩

public theorem win_200209_24000000042 : Winning 29 0x200209 0x24000000042 :=
  nodePacked 15 2 false
    [(0xffbfedb7ff9f7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))]
    [22, 35, 44, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_24000400042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_24800000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_124000000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_40024000000042,
     True.intro⟩

public theorem win_200209_24000000082 : Winning 29 0x200209 0x24000000082 :=
  nodePacked 22 2 false
    [(0x7fffe1b7ff0ffd74, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 6 12 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))))),
    (0x80000c0000000000, .force 20 23 (.force 40 60 (.force 12 6 (.force 4 8 (.force 36 52 (.force 48 24 (.fork 32 16 44)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600209_24800000082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600209_124000000082,
     True.intro⟩

public theorem win_200209_24000000802 : Winning 29 0x200209 0x24000000802 :=
  nodePacked 15 2 false
    [(0x7ade69977bde71d4, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421002000010420, .force 12 6 (.force 14 13 (.force 63 42 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44))))))),
    (0x8000800080000000, .force 5 10 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48))))))))),
    (0x40000000000, .force 5 10 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45)))))))))]
    [26, 35, 44, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_24004000802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_24800000802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_124000000802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_100024000000802,
     True.intro⟩

public theorem win_200209_24000001002 : Winning 29 0x200209 0x24000001002 :=
  nodePacked 15 2 false
    [(0xfff7edb7fddf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 11 7 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [25, 35, 44, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_24002001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_24800001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_124000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8024000001002,
     True.intro⟩

public theorem win_200209_28000000042 : Winning 29 0x200209 0x28000000042 :=
  nodePacked 15 2 false
    [(0xfffffd7fffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_28000001002 : Winning 29 0x200209 0x28000001002 :=
  nodePacked 15 2 false
    [(0xfffffd7fffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_30000000042 : Winning 29 0x200209 0x30000000042 :=
  nodePacked 26 2 false
    [(0x7bdef8fffbdf7004, .force 42 63 (.force 10 58 (.force 15 5 (.fork 11 7 8)))),
    (0x8db0, .force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 43 23 (.force 15 47 (.force 10 5 (.fork 11 7 8)))))),
    (0x8420000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 11 7 8)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_8088000010020000,
     True.intro⟩

public theorem win_200209_30000001002 : Winning 29 0x200209 0x30000001002 :=
  nodePacked 15 2 false
    [(0xfffff0ffffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x80000000980, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_70000001002,
     True.intro⟩

public theorem win_200209_60000000042 : Winning 29 0x200209 0x60000000042 :=
  nodePacked 26 2 false
    [(0xfffc50d00000fdb4, .force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0xb080000, .force 16 31 (.force 48 32 (.force 18 33 (.force 37 15 (.force 53 5 (.force 63 58 (.force 22 30 (.fork 23 20 43)))))))),
    (0x10100000, .force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 30 22 (.force 37 15 (.force 49 13 (.fork 51 34 50))))))))),
    (0x200000400000, .force 16 31 (.force 48 32 (.force 18 33 (.force 37 15 (.force 17 19 (.force 25 29 (.force 27 24 (.force 53 5 (.force 49 13 (.force 61 57 (.fork 51 34 50))))))))))),
    (0x2000040000000, .force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 29 25 (.force 37 15 (.force 53 5 (.force 63 58 (.force 12 46 (.force 36 24 (.force 38 39 (.fork 4 8 55))))))))))))]
    [16, 17, 18, 23, 29, 31, 32, 33, 34, 35, 37, 40, 43, 47, 48] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_8008000010020020,
     moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 33 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 53 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 58 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_100700240b084_401a008005004058)))))),
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_8008000010022000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_8008000010020100,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_8008000010020004,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_8008000010020400,
     moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288401_8028000010020020),
     moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104210209_1060280000042)),
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_a008000010020000,
     moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288021_8208000010020400),
     moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104210209_1062080000042)),
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_8088000010020000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_8808000010020000,
     moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288021_8408000010020400),
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_8008002010020000,
     True.intro⟩

public theorem win_200209_60000000082 : Winning 29 0x200209 0x60000000082 :=
  nodePacked 48 2 false
    [(0xeefe60ceeeceec04, .force 12 6 (.force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))),
    (0x1150, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0x1100903011100020, .force 33 18 (.force 12 6 (.force 4 8 (.force 38 55 (.force 32 16 (.force 34 35 (.fork 51 17 25))))))),
    (0x100010000, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 24 36 (.force 26 27 (.force 14 50 (.fork 15 13 37))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200201009_70000080002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200201009_e0000080002,
     True.intro⟩

public theorem win_200209_60000000802 : Winning 29 0x200209 0x60000000802 :=
  nodePacked 26 2 false
    [(0xf75af09ff9df0084, .force 12 6 (.force 4 8 (.force 38 55 (.force 14 50 (.force 15 13 (.force 5 10 (.fork 37 48 53))))))),
    (0x8a400400000f570, .force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0x2000000, .force 12 6 (.force 16 31 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))))),
    (0x1002000000000, .force 16 31 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 19 18 (.force 28 22 (.fork 24 20 27)))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_8088000008020000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_8808000008020000,
     True.intro⟩

public theorem win_200209_60000001002 : Winning 29 0x200209 0x60000001002 :=
  nodePacked 15 2 false
    [(0xfffff0ffffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x100, .force 5 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))]
    [5, 7, 10, 11, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_60000001022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_60000001082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_60000001402,
     moveForcesPacked 5 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_100400710d001_100c003008212010))))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_70000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_e0000001002,
     True.intro⟩

public theorem win_200209_60000002002 : Winning 29 0x200209 0x60000002002 :=
  nodePacked 15 2 false
    [(0xfffff0ffffdf5054, .force 10 5 (.fork 11 7 8)),
    (0xca0, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 31 47 (.force 26 16 (.force 14 50 (.force 24 27 (.fork 48 36 37))))))))))),
    (0x100, .force 5 10 (.force 6 12 (.fork 7 4 11)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_70000002002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_e0000002002,
     True.intro⟩

public theorem win_200209_60000004002 : Winning 29 0x200209 0x60000004002 :=
  nodePacked 15 2 false
    [(0xfffff0ffffdf3054, .force 10 5 (.fork 11 7 8)),
    (0x8a0, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 31 47 (.force 26 16 (.force 24 27 (.fork 48 36 37)))))))))),
    (0x500, .force 6 12 (.force 7 11 (.force 4 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_70000004002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_e0000004002,
     True.intro⟩

public theorem win_200209_60000008002 : Winning 29 0x200209 0x60000008002 :=
  nodePacked 48 2 false
    [(0xefeec0a6aece6ca4, .force 32 16 (.force 12 6 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52)))))),
    (0x1010101051100110, .force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 12 6 (.fork 51 34 38)))))),
    (0x4000001040, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0x200900010000, .force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 22 23 (.force 38 55 (.force 25 51 (.force 28 19 (.fork 60 40 44)))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200201009_8070000000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200201009_80e0000000002,
     True.intro⟩

public theorem win_200209_60010000002 : Winning 29 0x200209 0x60010000002 :=
  nodePacked 15 2 false
    [(0xfffff0ffefdf7054, .force 10 5 (.fork 11 7 8)),
    (0xca0, .force 12 6 (.force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37))))))),
    (0x100, .force 5 10 (.force 7 11 (.fork 6 4 12)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_70010000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_e0010000002,
     True.intro⟩

public theorem win_200209_60020000002 : Winning 29 0x200209 0x60020000002 :=
  nodePacked 15 2 false
    [(0xfffff0ffdfdf7054, .force 10 5 (.fork 11 7 8)),
    (0xca0, .force 12 6 (.force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37))))))),
    (0x100, .force 5 10 (.force 7 11 (.fork 6 4 12)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_70020000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_e0020000002,
     True.intro⟩

public theorem win_200209_a0000000012 : Winning 29 0x200209 0xa0000000012 :=
  nodePacked 17 2 false
    [(0xfff7f0bbddddeda4, .force 25 29 (.force 51 34 (.fork 12 6 38))),
    (0x10022001040, .force 42 63 (.force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.force 10 58 (.force 11 8 (.fork 15 5 7)))))))),
    (0x8004400000000, .force 12 6 (.force 29 25 (.fork 63 42 46)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220209_e0000000012,
     True.intro⟩

public theorem win_200209_a0000001002 : Winning 29 0x200209 0xa0000001002 :=
  nodePacked 48 2 false
    [(0x7bfe50dc7bde69d4, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x20, .force 42 63 (.force 16 32 (.force 26 31 (.force 10 58 (.force 11 8 (.fork 15 7 37)))))),
    (0x8000800000008400, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0x4000000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 42 63 (.force 38 46 (.force 29 25 (.force 37 47 (.force 39 36 (.force 5 53 (.force 55 4 (.force 7 23 (.fork 15 10 11))))))))))))),
    (0x400210280000000, .force 42 63 (.force 32 16 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0x2000000000, .force 42 63 (.force 16 32 (.force 26 31 (.force 10 58 (.force 11 8 (.fork 15 5 7))))))]
    [16, 32, 42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200201009_10a0000000012,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200201009_10a0000000102,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200201009_10e0000000002,
     True.intro⟩

public theorem win_200209_e0000000002 : Winning 29 0x200209 0xe0000000002 :=
  nodePacked 40 2 false
    [(0xeefe60ceeeceeca4, .force 60 20 (.force 12 6 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0x101800101010100, .force 6 12 (.force 20 60 (.force 22 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))))),
    (0x1000100010000000, .force 12 6 (.force 8 4 (.force 11 10 (.force 24 56 (.force 48 36 (.force 16 32 (.force 26 31 (.fork 15 7 37)))))))),
    (0x3000000000, .force 12 6 (.force 20 60 (.force 22 23 (.force 8 4 (.force 24 56 (.force 28 16 (.force 25 19 (.force 17 29 (.fork 51 34 38)))))))))]
    [4, 6, 12, 20] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200408028_222000000084,
     moveForcesPacked 20 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200448028_1222000000480),
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200408028_222000000081,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200408028_222000040080,
     True.intro⟩

public theorem win_200209_120000000042 : Winning 29 0x200209 0x120000000042 :=
  nodePacked 15 2 false
    [(0xffffedb7ffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))]
    [35, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_120800000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_124000000042,
     True.intro⟩

public theorem win_200209_120000001002 : Winning 29 0x200209 0x120000001002 :=
  nodePacked 15 2 false
    [(0xefffedb7efdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 11 7 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [28, 35, 38, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_120010001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_120800001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_124000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_1000120000001002,
     True.intro⟩

public theorem win_200209_220000000042 : Winning 29 0x200209 0x220000000042 :=
  nodePacked 15 2 false
    [(0xffffddddffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [33, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_220200000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_222000000042,
     True.intro⟩

public theorem win_200209_220000001002 : Winning 29 0x200209 0x220000001002 :=
  nodePacked 37 2 false
    [(0x6bded0de3bde0dd4, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000004020, .force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 15 26 (.force 11 7 (.force 8 10 (.fork 25 29 59)))))))))),
    (0x94010d01c0012000, .force 5 53 (.force 15 10 (.force 7 11 (.force 4 6 (.force 22 52 (.force 23 20 (.fork 55 38 39))))))),
    (0x8000, .force 53 5 (.force 63 42 (.force 43 23 (.force 48 58 (.force 32 16 (.force 33 18 (.force 35 34 (.force 39 47 (.force 38 36 (.force 55 4 (.fork 51 19 59)))))))))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_202200009_201024000000002,
     True.intro⟩

public theorem win_200209_420000000042 : Winning 29 0x200209 0x420000000042 :=
  nodePacked 15 2 false
    [(0xffffbdffffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_420000001002 : Winning 29 0x200209 0x420000001002 :=
  nodePacked 15 2 false
    [(0x7fffbdffdfdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x20000980, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8000420000001002,
     True.intro⟩

public theorem win_200209_820000000042 : Winning 29 0x200209 0x820000000042 :=
  nodePacked 51 2 false
    [(0x777739bbdddded04, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x404422021010, .force 63 42 (.force 43 23 (.force 59 55 (.force 11 27 (.force 10 8 (.fork 15 5 7)))))),
    (0x88800400000000a0, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 22 28 (.force 23 20 (.fork 31 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_820000001002 : Winning 29 0x200209 0x820000001002 :=
  nodePacked 11 2 false
    [(0xffff7dffffdf6054, .force 10 8 (.fork 15 5 7)),
    (0x20, .force 10 8 (.force 15 7 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0x80, .force 10 8 (.force 15 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0x500, .force 7 15 (.force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 22 28 (.force 37 52 (.force 53 5 (.fork 48 32 58))))))))))))),
    (0x8000, .force 8 10 (.force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 26 31 (.force 28 22 (.force 24 20 (.force 56 40 (.force 58 57 (.fork 48 32 53)))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_1000004008020 : Winning 29 0x200209 0x1000004008020 :=
  nodePacked 37 1 false
    [(0x2000020000000006, .force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))),
    (0xdddcddddd9dd5dd0, .force 1 2 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 33 45 49))))),
    (0x222200222022000, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_1002000008020 : Winning 29 0x200209 0x1002000008020 :=
  nodePacked 26 1 false
    [(0x3110020000000006, .force 63 42 (.force 12 6 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))),
    (0x5d50, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xceeefddffbdf2080, .force 1 2 (.force 41 61 (.force 11 56 (.force 8 10 (.fork 12 4 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_1002004000020 : Winning 29 0x200209 0x1002004000020 :=
  nodePacked 15 1 false
    [(0xfbeefbdffb9f6006, .force 11 7 (.force 8 10 (.fork 12 4 6))),
    (0x410040000400010, .force 2 1 (.force 6 12 (.force 10 14 (.fork 11 7 8)))),
    (0x1dc0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_1020000000042 : Winning 29 0x200209 0x1020000000042 :=
  nodePacked 15 2 false
    [(0xfffefdffffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x530, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x880, .force 5 10 (.force 37 53 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_1020000001002 : Winning 29 0x200209 0x1020000001002 :=
  nodePacked 15 2 false
    [(0xfffefdeffedf6054, .force 10 5 (.fork 11 7 8)),
    (0x520, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x80, .force 10 5 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 8 59)))))))]
    [11, 24, 36] (by decide +kernel)
    ⟨moveForcesPacked 5 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_100400710d001_100c003008212010))))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_1020001001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_1021000001002,
     True.intro⟩

public theorem win_200209_2020000000042 : Winning 29 0x200209 0x2020000000042 :=
  nodePacked 15 2 false
    [(0xfffdfdfdffdd7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [17, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_2020000020042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_2020200000042,
     True.intro⟩

public theorem win_200209_2020000001002 : Winning 29 0x200209 0x2020000001002 :=
  nodePacked 51 2 false
    [(0x76757075f3556574, .force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))),
    (0x98080800c008880, .force 63 42 (.force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.fork 23 20 43)))))),
    (0xa00080000, .force 17 34 (.force 25 29 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 26 24 (.force 31 16 (.fork 15 39 47))))))))),
    (0xd0000800000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 26 31 (.force 24 27 (.fork 28 20 22))))))),
    (0x8000000000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 23 27 (.force 22 20 (.fork 25 28 29)))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200208009_1020000002022,
     True.intro⟩

public theorem win_200209_4004000004010 : Winning 29 0x200209 0x4004000004010 :=
  nodePacked 26 1 false
    [(0x2400043046, .force 42 63 (.force 10 58 (.force 11 8 (.fork 15 5 7)))),
    (0x21000000008420, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xffdaff9bfbdb0980, .force 1 2 (.force 5 13 (.force 37 53 (.fork 15 10 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_4004004000010 : Winning 29 0x200209 0x4004004000010 :=
  nodePacked 14 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))),
    (0xfffbffbffbdfa9a0, .force 2 1 (.fork 6 10 12)),
    (0x1440, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_4020000000042 : Winning 29 0x200209 0x4020000000042 :=
  nodePacked 15 2 false
    [(0xfffbfdffffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_4020000001002 : Winning 29 0x200209 0x4020000001002 :=
  nodePacked 15 2 false
    [(0xfffbfdffffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x980, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_8004000000012 : Winning 29 0x200209 0x8004000000012 :=
  nodePacked 15 2 false
    [(0xfff7ffbffddf6004, .force 10 5 (.fork 11 7 8)),
    (0x460, .force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37))))))),
    (0x2000980, .force 12 6 (.force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8004000001012,
     True.intro⟩

public theorem win_200209_8004000001010 : Winning 29 0x200209 0x8004000001010 :=
  nodePacked 25 1 false
    [(0x6db7b1bbfd0fede6, .force 63 42 (.force 23 43 (.force 41 57 (.fork 22 20 60)))),
    (0x92404e0400d00000, .force 1 2 (.force 13 5 (.force 49 37 (.fork 17 29 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_8020000000042 : Winning 29 0x200209 0x8020000000042 :=
  nodePacked 15 2 false
    [(0xfff7fdffffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_8020000000044 : Winning 29 0x200209 0x8020000000044 :=
  nodePacked 10 1 false
    [(0xfff7fdffffdf7012, .force 11 8 (.fork 15 5 7)),
    (0x8020, .force 8 11 (.force 4 12 (.force 42 63 (.force 25 59 (.force 55 38 (.force 26 58 (.force 27 24 (.force 29 17 (.force 31 16 (.force 19 23 (.fork 28 22 30))))))))))),
    (0x980, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
