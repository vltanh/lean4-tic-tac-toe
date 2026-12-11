module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1029_1000804008000 : Winning 29 0x1029 0x1000804008000 :=
  nodePacked 37 1 false
    [(0x2246, .force 4 8 (.force 21 53 (.force 38 55 (.force 39 36 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))),
    (0xfffeffd7fbff4d90, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1002000008040 : Winning 29 0x1029 0x1002000008040 :=
  nodePacked 26 1 false
    [(0x717cf09ff90f0080, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 63 21 (.force 43 23 (.force 41 40 (.fork 25 57 59))))))))),
    (0x800b0000d00000, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 27 24 (.force 38 51 (.force 63 21 (.fork 46 29 34)))))))))),
    (0x200000, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 57))))))))))),
    (0x200000000000000, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 63 21 (.force 43 23 (.force 41 40 (.force 46 29 (.force 38 34 (.fork 25 51 59))))))))))),
    (0x800000000000000, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 63 21 (.force 43 23 (.force 41 40 (.force 46 29 (.force 38 34 (.fork 25 51 57)))))))))))]
    [1, 2, 4, 8, 9, 10, 11, 13, 14, 25, 38, 42, 49, 58, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000040000000841,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_80000400000000c1,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8000040000000a01,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8000040000000281,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8000040000000241,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000040000000061,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000040000000043,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000040000000141,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000040000000051,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209c08_80000400020000c1),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000044000000041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000042000000041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8800040000000041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8020040000000041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8001040000000041,
     True.intro⟩

public theorem win_1029_1002000008080 : Winning 29 0x1029 0x1002000008080 :=
  nodePacked 26 1 false
    [(0x2006, .force 9 6 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))))))),
    (0xffeeffdffbbf4d10, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))))))))]
    [9, 22, 52] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8000040000000141,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000040000400005,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8800040000000101,
     True.intro⟩

public theorem win_1029_1002000008400 : Winning 29 0x1029 0x1002000008400 :=
  nodePacked 26 1 false
    [(0x8cee8ccf88ef6006, .force 6 9 (.fork 4 7 8)),
    (0x7310731073100990, .force 9 6 (.fork 1 13 2))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000040000000061,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8000040000000061,
     True.intro⟩

public theorem win_1029_1002000008800 : Winning 29 0x1029 0x1002000008800 :=
  nodePacked 26 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xfffeffdffbff4590, .force 9 6 (.fork 1 2 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000040000000043,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8000040000000051,
     True.intro⟩

public theorem win_1029_1002000018000 : Winning 29 0x1029 0x1002000018000 :=
  nodePacked 26 1 false
    [(0x8cee8ccf88ee0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7)),
    (0x200, .force 4 8 (.force 6 7 (.force 2 1 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))))))),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1002000088000 : Winning 29 0x1029 0x1002000088000 :=
  nodePacked 26 1 false
    [(0xfffeffdffbf76c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1002000408000 : Winning 29 0x1029 0x1002000408000 :=
  nodePacked 26 1 false
    [(0xffeeffdffbbf6c06, .force 6 9 (.fork 4 7 8)),
    (0x110, .force 1 2 (.fork 9 6 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))))))))]
    [7, 9, 52] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000040000400005,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209c08_80000400020000c1),
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8800040002000001,
     True.intro⟩

public theorem win_1029_1002000808000 : Winning 29 0x1029 0x1002000808000 :=
  nodePacked 26 1 false
    [(0xfffeffdffb7f6c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 22 62 (.force 63 21 (.force 46 29 (.fork 38 34 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1002008008000 : Winning 29 0x1029 0x1002008008000 :=
  nodePacked 26 1 false
    [(0xfff6ff5ff3ff6c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 63 21 (.force 25 59 (.force 43 23 (.fork 41 40 57))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))))))]
    [39, 51] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000040400020001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8008040000020001,
     True.intro⟩

public theorem win_1029_1002080008000 : Winning 29 0x1029 0x1002080008000 :=
  nodePacked 26 1 false
    [(0xcee0ccf08ef0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7)),
    (0x200, .force 4 8 (.force 6 7 (.force 2 1 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))))))),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))))))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8000040100010001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8001040000010001,
     True.intro⟩

public theorem win_1029_1002100008000 : Winning 29 0x1029 0x1002100008000 :=
  nodePacked 26 1 false
    [(0x8cee08ce88ef0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7)),
    (0x200, .force 4 8 (.force 6 7 (.force 2 1 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))))))),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))))))))]
    [42, 47] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8000842000000001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8000840100000001,
     True.intro⟩

public theorem win_1029_1002200008000 : Winning 29 0x1029 0x1002200008000 :=
  nodePacked 26 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xfffeddddfbff4d90, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))))))]
    [41, 45] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_80000e0000000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_80000d0000000001,
     True.intro⟩

public theorem win_1029_1002400008000 : Winning 29 0x1029 0x1002400008000 :=
  nodePacked 26 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xfffeffdbfbff4d90, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 63 21 (.force 43 23 (.fork 41 40 57))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1002800008000 : Winning 29 0x1029 0x1002800008000 :=
  nodePacked 26 1 false
    [(0xfffeffd7fbff6c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1004000000300 : Winning 29 0x1029 0x1004000000300 :=
  nodePacked 60 1 false
    [(0x40400f0000700002, .force 44 28 (.force 15 10 (.force 11 7 (.force 45 30 (.force 46 47 (.force 13 14 (.fork 29 61 63))))))),
    (0x8000000000000004, .force 41 22 (.force 44 28 (.force 40 20 (.force 32 36 (.force 42 43 (.force 37 47 (.force 45 33 (.fork 15 10 30)))))))),
    (0xfbef0bfff8fe090, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0x2000000000000840, .force 10 15 (.force 20 40 (.force 44 28 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_1080000002800080,
     True.intro⟩

public theorem win_1029_1004000008040 : Winning 29 0x1029 0x1004000008040 :=
  nodePacked 22 1 false
    [(0xc000000000000006, .force 4 8 (.force 60 41 (.force 20 40 (.force 52 36 (.force 37 7 (.fork 21 23 53)))))),
    (0x2ffee097fb0f6f90, .force 60 41 (.force 20 40 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x1000000000900000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.force 51 35 (.force 17 34 (.fork 21 29 63)))))))),
    (0x200000, .force 1 2 (.force 4 8 (.force 13 9 (.force 60 41 (.force 20 40 (.force 52 36 (.force 37 7 (.force 25 49 (.fork 28 19 44))))))))),
    (0x1b0800000000, .force 2 1 (.force 4 8 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.fork 37 7 53))))))),
    (0x40000000000, .force 1 2 (.force 4 8 (.force 41 60 (.force 21 61 (.force 20 23 (.force 37 53 (.fork 52 7 36)))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_8002002001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_8006000001020,
     True.intro⟩

public theorem win_1029_1004000008200 : Winning 29 0x1029 0x1004000008200 :=
  nodePacked 37 1 false
    [(0x40000000006, .force 4 8 (.force 7 6 (.force 22 52 (.force 21 53 (.force 20 23 (.fork 60 40 41)))))),
    (0x4fdeb09bff0f6dd0, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x20004b0400900000, .force 2 1 (.force 4 8 (.force 7 6 (.force 22 52 (.force 42 62 (.fork 21 53 63)))))),
    (0x20000000200000, .force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 44 28 (.force 40 20 (.force 32 36 (.force 42 47 (.fork 2 1 62))))))))),
    (0x1000000000000000, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 4 8 (.fork 7 6 52)))))),
    (0x8000000000000000, .force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 20 40 (.fork 21 23 53))))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8000004000400201,
     True.intro⟩

public theorem win_1029_1006000008000 : Winning 29 0x1029 0x1006000008000 :=
  nodePacked 26 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xfffeff0ffbff4d90, .force 1 2 (.fork 9 6 13)),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))))))]
    [6, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000044000000041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_80000e0000000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000044400000001,
     True.intro⟩

public theorem win_1029_1008000008040 : Winning 29 0x1029 0x1008000008040 :=
  nodePacked 22 1 false
    [(0x4800004812080006, .force 4 8 (.force 60 41 (.force 20 40 (.force 52 36 (.force 37 7 (.fork 21 23 53)))))),
    (0x40000000110, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))),
    (0xb7f6fb17e1b76e80, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38))))))]
    [26, 27, 37, 51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_8001002001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_8001001001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_8005000001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_9001000001020,
     True.intro⟩

public theorem win_1029_1008000008200 : Winning 29 0x1029 0x1008000008200 :=
  nodePacked 37 1 false
    [(0x7756bb1bd5dd60c6, .force 4 8 (.force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))),
    (0x880404422020d10, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x8020040000200000, .force 1 2 (.force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 49 13 (.force 17 33 (.fork 51 34 38))))))))))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8000000400020041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8008000000020041,
     True.intro⟩

public theorem win_1029_1008004008000 : Winning 29 0x1029 0x1008004008000 :=
  nodePacked 37 1 false
    [(0x2246, .force 21 53 (.force 63 42 (.force 43 23 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))))),
    (0xfff6ff5ff3ff4d90, .force 9 6 (.fork 1 2 13))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8000040400020001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8008040000020001,
     True.intro⟩

public theorem win_1029_1008008008000 : Winning 29 0x1029 0x1008008008000 :=
  nodePacked 51 1 false
    [(0x2246, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0xfff6ff5ff3ff4d90, .force 1 2 (.fork 9 6 13))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_c004002004000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_4004002005000,
     True.intro⟩

public theorem win_1029_100a000008000 : Winning 29 0x1029 0x100a000008000 :=
  nodePacked 26 1 false
    [(0xfff6ff0ff3ff6c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 63 21 (.force 43 23 (.fork 41 40 57))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))))))]
    [27, 36, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000040400020001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_80000d0000000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000044400000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8008040400000001,
     True.intro⟩

public theorem win_1029_1080000008040 : Winning 29 0x1029 0x1080000008040 :=
  nodePacked 37 1 false
    [(0x7f56b09bdddd6e86, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))),
    (0x8088454400000110, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.fork 21 53 61)))))),
    (0x2020000, .force 1 2 (.force 13 9 (.force 8 4 (.force 21 53 (.force 63 42 (.force 29 46 (.fork 61 41 45))))))),
    (0x20020020200000, .force 1 2 (.force 13 9 (.force 25 49 (.force 51 38 (.force 35 19 (.force 34 17 (.force 32 33 (.force 42 47 (.fork 8 4 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1080000008200 : Winning 29 0x1029 0x1080000008200 :=
  nodePacked 37 1 false
    [(0x7f56b09bdddd60c6, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))),
    (0x88000000000d10, .force 1 2 (.force 21 53 (.force 41 61 (.force 63 42 (.force 29 46 (.force 33 45 (.fork 17 25 49))))))),
    (0x8000470422020000, .force 4 8 (.force 7 6 (.force 52 22 (.force 36 20 (.force 38 39 (.fork 21 53 55)))))),
    (0x20004000200000, .force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 44 28 (.force 40 20 (.force 32 36 (.force 42 47 (.fork 2 1 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1080004008000 : Winning 29 0x1029 0x1080004008000 :=
  nodePacked 37 1 false
    [(0x2246, .force 4 8 (.force 21 53 (.force 38 55 (.force 39 36 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))),
    (0xfffef7dffbff4d90, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1082000008000 : Winning 29 0x1029 0x1082000008000 :=
  nodePacked 26 1 false
    [(0xfffef7dffbff6c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 63 21 (.force 46 29 (.force 38 34 (.fork 25 51 59))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 22 62 (.force 63 21 (.force 46 29 (.fork 38 34 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1800000008040 : Winning 29 0x1029 0x1800000008040 :=
  nodePacked 21 1 false
    [(0x77763b9b79dd6e86, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888404482020110, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x40004000000, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [37, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_1802000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_8001800000008040,
     True.intro⟩

public theorem win_1029_1800004008000 : Winning 29 0x1029 0x1800004008000 :=
  nodePacked 37 1 false
    [(0xcee0ccf08ef2c06, .force 6 9 (.fork 4 7 8)),
    (0x7310731073104190, .force 9 6 (.fork 1 13 2)),
    (0x40, .force 1 2 (.force 13 9 (.force 21 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x200, .force 4 8 (.force 7 6 (.force 21 53 (.force 22 52 (.force 23 20 (.fork 55 38 39))))))]
    [31, 63] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8000040100010001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8001040000010001,
     True.intro⟩

public theorem win_1029_1800080008000 : Winning 29 0x1029 0x1800080008000 :=
  nodePacked 63 1 false
    [(0xcee0ccf08ef0d90, .force 1 2 (.fork 9 6 13)),
    (0x7310731073106006, .force 4 8 (.fork 6 9 7)),
    (0x40, .force 4 8 (.force 21 42 (.force 38 55 (.force 29 46 (.fork 25 17 51))))),
    (0x200, .force 1 2 (.force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60)))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006410000_8020040000200020,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006410000_20040000200021,
     True.intro⟩

public theorem win_1029_1802000008000 : Winning 29 0x1029 0x1802000008000 :=
  nodePacked 26 1 false
    [(0xcee08ce08ef0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7)),
    (0x200, .force 4 8 (.force 6 7 (.force 2 1 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))))))),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))))))))]
    [31, 32, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8000040100010001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8000840100000001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8000042100000001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8001040100000001,
     True.intro⟩

public theorem win_1029_3000000008040 : Winning 29 0x1029 0x3000000008040 :=
  nodePacked 51 1 false
    [(0x77b4bb9bd99d6e86, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0x8800440400220110, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.fork 1 2 13)))))),
    (0x40000020400000, .force 4 8 (.force 38 25 (.force 21 55 (.force 34 17 (.fork 42 46 63)))))]
    [25, 26, 37, 38] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_1004003000080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_8004003000080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_4003001080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_4003008080,
     True.intro⟩

public theorem win_1029_3000000008200 : Winning 29 0x1029 0x3000000008200 :=
  nodePacked 37 1 false
    [(0xb2000f0000000006, .force 4 8 (.force 7 6 (.force 52 22 (.force 36 20 (.force 38 39 (.fork 21 53 55)))))),
    (0x4dd0f0dfff0f6dd0, .force 21 53 (.force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61)))))),
    (0xd00000, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))),
    (0x20000000200000, .force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 44 28 (.force 40 20 (.force 32 36 (.force 42 47 (.fork 2 1 62)))))))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8880000000000041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8088000000000041,
     True.intro⟩

public theorem win_1029_3000004008000 : Winning 29 0x1029 0x3000004008000 :=
  nodePacked 37 1 false
    [(0xfff0ffdffbff6c06, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 1 2 (.force 21 53 (.force 63 42 (.force 46 29 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8880040000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8088040000000001,
     True.intro⟩

public theorem win_1029_3002000008000 : Winning 29 0x1029 0x3002000008000 :=
  nodePacked 26 1 false
    [(0x6, .force 6 9 (.fork 4 7 8)),
    (0xfff0ffdff9ff4d90, .force 9 6 (.fork 1 2 13)),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))))))]
    [6, 13, 25, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8800040000000041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8800040000000101,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8800040002000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8880040000000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8808040000000001,
     True.intro⟩

public theorem win_1029_400400000c000 : Winning 29 0x1029 0x400400000c000 :=
  nodePacked 26 1 false
    [(0xfffbffbffbff2c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209488_80004000000851),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_80004000000211,
     True.intro⟩

public theorem win_1029_b000000000100 : Winning 29 0x1029 0xb000000000100 :=
  nodePacked 50 1 false
    [(0x2006, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0xfff0ffffffffcc90, .force 1 2 (.fork 9 6 13)),
    (0x240, .force 2 1 (.force 18 34 (.force 15 10 (.force 11 7 (.force 14 13 (.force 26 38 (.force 22 30 (.fork 41 56 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_d000000000100 : Winning 29 0x1029 0xd000000000100 :=
  nodePacked 49 1 false
    [(0x2006, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0xfff0ffffffffcc90, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202610000_222000880000,
     True.intro⟩

public theorem win_1029_400000000008012 : Winning 29 0x1029 0x400000000008012 :=
  nodePacked 38 2 false
    [(0xebb7edb7edb76d84, .force 51 25 (.force 35 19 (.force 41 44 (.force 6 9 (.fork 22 54 60))))),
    (0x1040000000000240, .force 51 25 (.force 34 17 (.force 42 46 (.force 35 19 (.force 41 44 (.force 43 40 (.fork 63 21 23))))))),
    (0x8000800080000, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.force 21 23 (.fork 37 39 53))))))))),
    (0x400000, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 28 (.force 40 20 (.force 42 43 (.force 46 34 (.fork 63 21 29))))))))),
    (0x2000000, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.force 42 46 (.force 43 40 (.fork 63 21 23))))))))),
    (0x10000000, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 22 (.force 40 20 (.force 42 43 (.force 46 34 (.fork 63 21 29))))))))),
    (0x20000000000, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 21 23 (.force 29 17 (.fork 63 42 46))))))))),
    (0x100000000000, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 41 (.force 20 40 (.force 21 23 (.force 29 17 (.fork 63 42 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000000008014 : Winning 29 0x1029 0x400000000008014 :=
  nodePacked 51 1 false
    [(0xebb7edb7edb76d82, .force 35 19 (.force 6 9 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x800080240, .force 17 34 (.force 25 38 (.force 21 29 (.force 37 53 (.force 49 13 (.force 33 1 (.fork 48 18 50))))))),
    (0x1040124012400000, .force 19 35 (.force 17 34 (.force 18 16 (.force 9 6 (.force 1 13 (.fork 33 48 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000000008042 : Winning 29 0x1029 0x400000000008042 :=
  nodePacked 60 2 false
    [(0xebeeeeeeeeee6e84, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x100010000110, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 24 36 (.force 32 16 (.fork 42 47 63))))))))),
    (0x11011101110000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.force 62 2 (.fork 63 21 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000000008044 : Winning 29 0x1029 0x400000000008044 :=
  nodePacked 42 1 false
    [(0x7077bbbbdddf2a82, .force 63 21 (.force 8 4 (.force 46 29 (.force 25 59 (.fork 38 34 51))))),
    (0xb88000000000110, .force 63 21 (.force 43 23 (.force 41 40 (.force 46 29 (.force 38 34 (.force 44 35 (.fork 60 22 28))))))),
    (0x200000, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28))))))))),
    (0x404422000000, .force 4 8 (.force 63 21 (.force 43 23 (.force 40 41 (.force 20 60 (.force 36 52 (.force 48 24 (.fork 32 16 44)))))))),
    (0x8000000000000000, .force 8 4 (.force 25 59 (.force 51 38 (.force 17 34 (.force 21 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201409_20000000008070,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201409_200000000080d0,
     True.intro⟩

public theorem win_1029_400000000008050 : Winning 29 0x1029 0x400000000008050 :=
  nodePacked 51 1 false
    [(0x800080006, .force 17 34 (.force 25 38 (.force 21 29 (.force 37 53 (.force 49 13 (.force 48 50 (.force 18 33 (.force 32 16 (.fork 42 47 63))))))))),
    (0xfbf2fff0fff06f80, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x5000700070000, .force 19 35 (.force 1 2 (.force 25 38 (.force 22 28 (.force 9 13 (.fork 41 57 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000000008082 : Winning 29 0x1029 0x400000000008082 :=
  nodePacked 60 2 false
    [(0xebeeeeeeeeee6e44, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x11011101110110, .force 28 44 (.force 22 41 (.force 25 19 (.force 6 9 (.fork 38 51 54))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 40 20 (.force 42 43 (.fork 8 4 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000000008084 : Winning 29 0x1029 0x400000000008084 :=
  nodePacked 51 1 false
    [(0x7b77bbbbdddd6e42, .force 4 8 (.force 34 17 (.force 38 25 (.force 42 46 (.fork 21 55 63))))),
    (0x8080440420220110, .force 35 19 (.force 6 9 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x4002000000, .force 19 35 (.force 17 34 (.force 18 16 (.force 9 6 (.force 1 13 (.fork 33 48 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000000000080c0 : Winning 29 0x1029 0x4000000000080c0 :=
  nodePacked 51 1 false
    [(0x7b77bbbbdddd6e06, .force 4 8 (.force 34 17 (.force 38 25 (.force 42 46 (.fork 21 55 63))))),
    (0x8080444022200110, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x400020000, .force 19 35 (.force 1 2 (.force 25 38 (.force 22 28 (.force 9 13 (.fork 41 57 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000000008104 : Winning 29 0x1029 0x400000000008104 :=
  nodePacked 51 1 false
    [(0xe9f7edb7edb72892, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x800084640, .force 17 34 (.force 25 38 (.force 21 29 (.force 37 53 (.force 49 13 (.force 33 1 (.fork 48 18 50))))))),
    (0x1200124012400000, .force 19 35 (.force 9 6 (.force 17 34 (.force 18 16 (.force 1 13 (.fork 33 48 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000000008140 : Winning 29 0x1029 0x400000000008140 :=
  nodePacked 51 1 false
    [(0x800080006, .force 17 34 (.force 25 38 (.force 21 29 (.force 37 53 (.force 49 13 (.force 48 50 (.force 18 33 (.force 32 16 (.fork 42 47 63))))))))),
    (0xfbf2fff0fff06e90, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x5000700070000, .force 19 35 (.force 25 38 (.force 22 28 (.force 1 2 (.force 9 13 (.fork 41 57 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000000008280 : Winning 29 0x1029 0x400000000008280 :=
  nodePacked 60 1 false
    [(0xeafeeeeeeeee6c46, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x101101111010110, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0x10000100000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 2 1 (.fork 42 59 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40000000000a080 : Winning 29 0x1029 0x40000000000a080 :=
  nodePacked 42 1 false
    [(0xbab88efae0f0d50, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.fork 21 23 63))))),
    (0x7054731051d04206, .force 8 4 (.force 25 59 (.force 51 38 (.force 17 34 (.fork 21 29 63))))),
    (0x8000000000200000, .force 2 1 (.force 8 4 (.force 6 9 (.force 25 59 (.force 22 62 (.fork 38 51 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000004000012 : Winning 29 0x1029 0x400000004000012 :=
  nodePacked 42 2 false
    [(0xbaa808faa0f0980, .force 10 15 (.force 6 9 (.force 2 14 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))))),
    (0x7054311051d06004, .force 10 15 (.force 9 6 (.force 8 11 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))))),
    (0x1082000000040, .force 15 10 (.force 14 13 (.force 63 21 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44))))))),
    (0x400000000200, .force 15 10 (.force 11 7 (.force 63 21 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8400, .force 6 9 (.force 63 21 (.force 43 23 (.force 46 29 (.force 38 34 (.force 41 40 (.fork 22 54 60))))))),
    (0x200000, .force 10 15 (.force 9 6 (.force 8 11 (.force 25 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 57))))))))),
    (0x20000000000, .force 10 15 (.force 6 9 (.force 2 14 (.force 22 62 (.force 21 63 (.force 20 23 (.force 60 40 (.force 28 44 (.force 16 24 (.force 25 19 (.fork 38 51 54))))))))))),
    (0x4000000000, .force 10 15 (.force 9 6 (.force 8 11 (.force 25 59 (.force 21 63 (.force 17 29 (.force 51 34 (.force 19 35 (.force 16 18 (.force 22 28 (.fork 41 60 57))))))))))),
    (0x8000000000000000, .force 10 15 (.force 9 6 (.force 8 11 (.force 25 59 (.force 51 38 (.force 19 35 (.force 22 28 (.fork 41 57 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000004000042 : Winning 29 0x1029 0x400000004000042 :=
  nodePacked 42 2 false
    [(0x7077bbbbd9dfee84, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0xb88004400000110, .force 15 10 (.force 14 13 (.force 63 21 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44))))))),
    (0x200000, .force 8 4 (.force 10 15 (.force 9 11 (.force 25 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 57))))))))),
    (0x400022000000, .force 15 10 (.force 11 7 (.force 63 21 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8000000000000000, .force 8 4 (.force 10 15 (.force 9 11 (.force 25 59 (.force 51 38 (.force 19 35 (.force 22 28 (.fork 41 57 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000004000044 : Winning 29 0x1029 0x400000004000044 :=
  nodePacked 42 1 false
    [(0x70f7bbbb59deaa82, .force 8 4 (.force 25 59 (.force 38 51 (.force 63 21 (.fork 46 29 34))))),
    (0x900000000004110, .force 10 15 (.force 63 21 (.force 46 29 (.force 38 34 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28)))))))),
    (0x208404402010000, .force 8 4 (.force 10 15 (.force 9 11 (.force 1 13 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))))),
    (0x200000, .force 8 4 (.force 10 15 (.force 9 11 (.force 25 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 57))))))))),
    (0x80000000a0000000, .force 8 4 (.force 10 15 (.force 9 11 (.force 25 59 (.force 51 38 (.force 19 35 (.force 22 28 (.fork 41 57 60))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201409_20002000000070,
     True.intro⟩

public theorem win_1029_400000004000402 : Winning 29 0x1029 0x400000004000402 :=
  nodePacked 42 2 false
    [(0xfbfffbfffbffe004, .force 4 8 (.fork 6 7 9)),
    (0xbd0, .force 63 21 (.force 43 23 (.force 41 40 (.force 46 29 (.force 38 34 (.force 44 35 (.fork 60 22 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000004000404 : Winning 29 0x1029 0x400000004000404 :=
  nodePacked 42 1 false
    [(0xfbfffbfffbffe002, .force 6 9 (.fork 4 7 8)),
    (0xb90, .force 63 21 (.force 43 23 (.force 41 40 (.force 46 29 (.force 38 34 (.force 35 44 (.fork 51 19 25)))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201409_20002000000070,
     True.intro⟩

public theorem win_1029_400002000000012 : Winning 29 0x1029 0x400002000000012 :=
  nodePacked 51 2 false
    [(0xebb5ed97edb7cd84, .force 35 19 (.force 6 9 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x40000000000240, .force 38 25 (.force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63))))))),
    (0x1002124012402000, .force 6 9 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 2 50 (.fork 10 14 15))))))),
    (0x800080000, .force 6 9 (.force 38 25 (.force 22 54 (.force 34 17 (.force 10 15 (.force 2 14 (.fork 42 46 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400002000000042 : Winning 29 0x1029 0x400002000000042 :=
  nodePacked 48 2 false
    [(0xebeeeeceeeeeee84, .force 32 16 (.force 4 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x110, .force 16 32 (.force 15 10 (.force 11 7 (.force 18 33 (.force 17 19 (.force 34 51 (.force 50 2 (.force 14 13 (.force 26 38 (.force 41 56 (.fork 22 30 60))))))))))),
    (0x10010000, .force 24 36 (.force 8 4 (.force 56 40 (.force 10 15 (.force 11 9 (.force 41 26 (.fork 60 22 52))))))),
    (0x1010111001100000, .force 4 8 (.force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 50 2 (.force 15 10 (.force 14 13 (.force 38 26 (.force 42 46 (.fork 21 55 63))))))))))),
    (0x100000000, .force 4 8 (.force 36 24 (.force 52 20 (.force 15 10 (.force 14 13 (.force 56 60 (.force 11 7 (.force 26 41 (.force 38 50 (.force 21 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400002000000044 : Winning 29 0x1029 0x400002000000044 :=
  nodePacked 42 1 false
    [(0x70f7bb9bdddfaa82, .force 8 4 (.force 25 59 (.force 38 51 (.force 63 21 (.fork 46 29 34))))),
    (0x800004000000110, .force 15 10 (.force 14 13 (.force 63 21 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))),
    (0x308400420004000, .force 10 15 (.force 8 4 (.force 11 9 (.force 63 21 (.force 43 23 (.fork 59 25 27)))))),
    (0x200000, .force 8 4 (.force 15 10 (.force 14 13 (.force 11 7 (.force 25 59 (.force 38 51 (.force 26 50 (.force 24 27 (.fork 56 40 41))))))))),
    (0x2000000, .force 8 4 (.force 10 15 (.force 63 21 (.force 43 23 (.force 40 41 (.force 24 56 (.force 20 60 (.force 16 28 (.fork 48 32 36))))))))),
    (0x8000000000000000, .force 8 4 (.force 10 15 (.force 9 11 (.force 25 59 (.force 51 38 (.force 19 35 (.force 22 28 (.fork 41 57 60))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201409_20000004000070,
     True.intro⟩

public theorem win_1029_400002000000440 : Winning 29 0x1029 0x400002000000440 :=
  nodePacked 42 1 false
    [(0x70000b0000d00002, .force 8 4 (.force 25 59 (.force 38 51 (.force 63 21 (.fork 46 29 34))))),
    (0xbfff0dfff0feb90, .force 2 1 (.force 63 21 (.force 43 23 (.force 41 40 (.fork 22 60 62))))),
    (0x8000000000200000, .force 2 1 (.force 8 4 (.force 22 62 (.force 25 59 (.force 28 19 (.fork 60 41 44))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201409_20000004000070,
     True.intro⟩

public theorem win_1029_400002004000400 : Winning 29 0x1029 0x400002004000400 :=
  nodePacked 42 1 false
    [(0x88ee88cf88ef6006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6)),
    (0x200, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x40, .force 4 8 (.force 21 63 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_20002004008020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_21002004000020,
     True.intro⟩

public theorem win_1029_400042000000400 : Winning 29 0x1029 0x400042000000400 :=
  nodePacked 26 1 false
    [(0x88ef08ce88efe006, .force 6 9 (.fork 4 7 8)),
    (0x7310731073100990, .force 9 6 (.fork 1 13 2))]
    [6, 9, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_20042000000060,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_20042000000060,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_20842000000020,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_20042100000020,
     True.intro⟩

public theorem win_1029_401000000008040 : Winning 29 0x1029 0x401000000008040 :=
  nodePacked 63 1 false
    [(0x73f6bb9bd9dd6e86, .force 46 29 (.force 42 21 (.force 38 34 (.force 8 4 (.fork 25 51 59))))),
    (0x808404422020110, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x200000, .force 43 23 (.force 4 8 (.force 1 2 (.force 13 9 (.force 29 46 (.force 61 45 (.force 60 62 (.force 20 40 (.force 52 36 (.force 22 41 (.force 37 7 (.force 25 49 (.fork 28 19 44))))))))))))),
    (0x40000000000, .force 1 2 (.force 13 9 (.force 29 46 (.force 61 45 (.force 41 21 (.fork 60 22 62))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006410000_8000840000280000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006410000_840000280001,
     True.intro⟩

public theorem win_1029_401000004000400 : Winning 29 0x1029 0x401000004000400 :=
  nodePacked 42 1 false
    [(0x8ce88cf88ef6006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6)),
    (0x20000000000040, .force 63 21 (.force 2 1 (.force 43 23 (.force 41 40 (.fork 22 60 62))))),
    (0x200, .force 63 21 (.force 8 4 (.force 46 29 (.force 38 34 (.fork 25 51 59)))))]
    [15, 37, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_21002000008020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_21002004000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_8021002000000020,
     True.intro⟩

end TicTacToe.Qubic
