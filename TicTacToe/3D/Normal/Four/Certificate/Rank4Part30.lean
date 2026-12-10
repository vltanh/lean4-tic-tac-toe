module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_8004000081000 : Winning 29 0x200029 0x8004000081000 :=
  nodePacked 25 1 false
    [(0x2200020000002206, .force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xddf7fdbffdd7cdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8004000101000 : Winning 29 0x200029 0x8004000101000 :=
  nodePacked 25 1 false
    [(0x2200020000002206, .force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xddf7fdbffdcfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8004000400040 : Winning 29 0x200029 0x8004000400040 :=
  nodePacked 54 1 false
    [(0x73167b9e799e6b96, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0x8c81800184018000, .force 37 53 (.force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.fork 25 17 49)))))),
    (0x20002000000000, .force 1 2 (.force 9 13 (.force 41 61 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))),
    (0x40000000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 16 31 (.force 11 7 (.force 41 56 (.fork 1 2 61)))))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_4002001011,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_8000002001011,
     True.intro⟩

public theorem win_200029_8004000401000 : Winning 29 0x200029 0x8004000401000 :=
  nodePacked 25 1 false
    [(0x2200000000002206, .force 42 63 (.force 15 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x9db7f9bffd9fcd90, .force 1 2 (.force 41 61 (.fork 9 13 57))),
    (0x4000060000000000, .force 37 53 (.force 13 49 (.fork 1 2 9)))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1000020002000208,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1200020002000008,
     True.intro⟩

public theorem win_200029_8004000801000 : Winning 29 0x200029 0x8004000801000 :=
  nodePacked 25 1 false
    [(0x2200020000002206, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xddf7fdbffd5fcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8004002000400 : Winning 29 0x200029 0x8004002000400 :=
  nodePacked 12 1 false
    [(0xfdf7fdbffddfe006, .force 6 9 (.fork 4 7 8)),
    (0x200020000000bd0, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 20 23 (.force 32 47 (.force 48 16 (.force 18 33 (.fork 26 15 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8004010001000 : Winning 29 0x200029 0x8004010001000 :=
  nodePacked 25 1 false
    [(0x2200020000002206, .force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xcdf7edbfeddfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1000020800080008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1008020000080008,
     True.intro⟩

public theorem win_200029_8004040001000 : Winning 29 0x200029 0x8004040001000 :=
  nodePacked 25 1 false
    [(0x2200020000002206, .force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xddf7fdbfbddfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8004080001000 : Winning 29 0x200029 0x8004080001000 :=
  nodePacked 25 1 false
    [(0x2200020000002206, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xddf7fdbf7ddfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8004100001000 : Winning 29 0x200029 0x8004100001000 :=
  nodePacked 25 1 false
    [(0x2200020000002206, .force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xddf7fdbefddfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8004200001000 : Winning 29 0x200029 0x8004200001000 :=
  nodePacked 25 1 false
    [(0x2200020000002206, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xddf7fdbdfddfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8004400001000 : Winning 29 0x200029 0x8004400001000 :=
  nodePacked 25 1 false
    [(0x6000000042206, .force 15 10 (.force 42 63 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0xffd1bb9bfddbcdd0, .force 1 2 (.force 13 9 (.fork 37 49 53))),
    (0x20402000000000, .force 42 63 (.force 29 17 (.force 1 2 (.force 13 9 (.fork 61 41 45)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1000070000000008,
     True.intro⟩

public theorem win_200029_8004800001000 : Winning 29 0x200029 0x8004800001000 :=
  nodePacked 25 1 false
    [(0x2200000000002206, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xddf7edb7fddfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [41, 44] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1000124000000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1000120800000008,
     True.intro⟩

public theorem win_200029_8008000008010 : Winning 29 0x200029 0x8008000008010 :=
  nodePacked 27 1 false
    [(0x2000000000000006, .force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.force 48 32 (.fork 53 37 58)))))),
    (0xfe7f06ff78f7fc0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0100d1000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 63 42 (.force 37 53 (.force 25 49 (.force 26 24 (.force 31 16 (.fork 23 19 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8008000008040 : Winning 29 0x200029 0x8008000008040 :=
  nodePacked 27 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.force 48 32 (.fork 53 37 58)))))),
    (0x2777787f770f7f90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd880850080d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 63 42 (.force 37 53 (.force 25 49 (.force 26 24 (.force 31 16 (.fork 23 19 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8008000008080 : Winning 29 0x200029 0x8008000008080 :=
  nodePacked 27 1 false
    [(0x2000000000000006, .force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.force 48 32 (.fork 53 37 58)))))),
    (0xf777177f70f7f50, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0008c0800500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 42 63 (.force 59 25 (.fork 11 10 43)))))))]
    [23, 55] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_4004004040004,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_4004404040000,
     True.intro⟩

public theorem win_200029_8008000008100 : Winning 29 0x200029 0x8008000008100 :=
  nodePacked 27 1 false
    [(0x2000000000000006, .force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.force 48 32 (.fork 53 37 58)))))),
    (0xff7f07ff78f7ed0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 63 42 (.force 37 53 (.force 25 49 (.force 26 24 (.force 31 16 (.fork 23 19 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8008000008200 : Winning 29 0x200029 0x8008000008200 :=
  nodePacked 27 1 false
    [(0x7000000000500006, .force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.force 48 32 (.fork 53 37 58)))))),
    (0xff7f07ff78f7dd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000d0000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.force 31 26 (.force 23 19 (.fork 22 20 60))))))))),
    (0x20000000000, .force 1 2 (.force 53 37 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 25 29 (.force 26 24 (.fork 16 31 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8008000008800 : Winning 29 0x200029 0x8008000008800 :=
  nodePacked 27 1 false
    [(0x2000000000000006, .force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.force 48 32 (.fork 53 37 58)))))),
    (0xff7f07ff78f77d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 63 42 (.force 37 53 (.force 25 49 (.force 26 24 (.force 31 16 (.fork 23 19 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8008000018000 : Winning 29 0x200029 0x8008000018000 :=
  nodePacked 27 1 false
    [(0x3206, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 31 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 25 24 28))))))))),
    (0xdfd5dd1df5dc4dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))),
    (0x2022226202020000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8008000028000 : Winning 29 0x200029 0x8008000028000 :=
  nodePacked 27 1 false
    [(0x7bd6700673547bd6, .force 53 37 (.force 63 42 (.force 48 58 (.force 23 43 (.force 31 19 (.fork 16 26 32)))))),
    (0xc0000800400, .force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 6 4 12))))))),
    (0x421837984090000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 53 37 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8008000048000 : Winning 29 0x200029 0x8008000048000 :=
  nodePacked 27 1 false
    [(0x2006200422022206, .force 53 37 (.force 63 42 (.force 48 58 (.force 23 43 (.force 31 19 (.fork 16 26 32)))))),
    (0xdfd0dd5bd5d95dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x21022000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8008000808000 : Winning 29 0x200029 0x8008000808000 :=
  nodePacked 27 1 false
    [(0xf77f07ff70f7f50, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 42 63 (.force 59 25 (.fork 11 10 43)))))))]
    [1, 2, 7, 55] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_4004004100004,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_4004004800004,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_4004004040004,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_4004404000004,
     True.intro⟩

public theorem win_200029_8008001008000 : Winning 29 0x200029 0x8008001008000 :=
  nodePacked 27 1 false
    [(0x2002204202023206, .force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.force 48 32 (.fork 53 37 58)))))),
    (0xdfd5dd1df4dd4dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))),
    (0x20022000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8008020008000 : Winning 29 0x200029 0x8008020008000 :=
  nodePacked 27 1 false
    [(0x2002204202023206, .force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.force 48 32 (.fork 53 37 58)))))),
    (0xdfd5dd1dd5dd4dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))),
    (0x20022000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8008100008000 : Winning 29 0x200029 0x8008100008000 :=
  nodePacked 27 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 31 19 (.force 26 16 (.force 18 30 (.force 48 33 (.fork 53 37 58)))))))),
    (0xff7f07ef78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8008400008000 : Winning 29 0x200029 0x8008400008000 :=
  nodePacked 27 1 false
    [(0x2006200022062206, .force 53 37 (.force 63 42 (.force 48 58 (.force 23 43 (.force 31 19 (.fork 16 26 32)))))),
    (0xdfd0dd5bd5d95dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x21022000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8008800008000 : Winning 29 0x200029 0x8008800008000 :=
  nodePacked 27 1 false
    [(0xff77077f78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd000050000500000, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 42 63 (.force 59 25 (.fork 11 10 43)))))))]
    [1, 2, 43, 47] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_44004004100000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_44004004800000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_4044004004000000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_444004004000000,
     True.intro⟩

public theorem win_200029_8009000008000 : Winning 29 0x200029 0x8009000008000 :=
  nodePacked 27 1 false
    [(0x2006200022022206, .force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.force 48 32 (.fork 53 37 58)))))),
    (0xdfd0dd4fd5dd5dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x21020000000000, .force 63 42 (.force 43 23 (.force 11 59 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 10)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_7004004000000,
     True.intro⟩

public theorem win_200029_8010002001000 : Winning 29 0x200029 0x8010002001000 :=
  nodePacked 38 1 false
    [(0xff77febffddf6006, .force 15 10 (.force 7 11 (.fork 4 6 55))),
    (0x80000000008fd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8014000001000 : Winning 29 0x200029 0x8014000001000 :=
  nodePacked 25 1 false
    [(0x2200020000002206, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xddf7fcbffddfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8020002000200 : Winning 29 0x200029 0x8020002000200 :=
  nodePacked 57 1 false
    [(0x7156799e79de69d6, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x880800184008400, .force 1 2 (.force 53 37 (.force 49 61 (.force 33 17 (.force 48 18 (.fork 63 42 58)))))),
    (0x421002000010000, .force 10 15 (.force 2 1 (.force 6 14 (.force 4 7 (.force 42 63 (.force 22 62 (.fork 38 54 55))))))),
    (0x8000000000000000, .force 15 10 (.force 2 1 (.force 37 53 (.force 48 26 (.force 18 33 (.force 32 16 (.force 42 47 (.force 22 62 (.fork 7 11 52)))))))))]
    [12, 38, 42] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104480008_1040000210001,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104480008_8001040000010001,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104480008_1001040000010001,
     True.intro⟩

public theorem win_200029_8020002001000 : Winning 29 0x200029 0x8020002001000 :=
  nodePacked 38 1 false
    [(0xfc77fdbff9df6006, .force 15 10 (.force 7 11 (.fork 4 6 55))),
    (0x80000000000090, .force 2 1 (.force 10 15 (.force 14 6 (.force 26 50 (.fork 42 58 63))))),
    (0x100000004008d40, .force 55 4 (.force 37 53 (.force 39 36 (.force 23 7 (.fork 63 42 43)))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_8088004002000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_8808004002000000,
     True.intro⟩

public theorem win_200029_8024000001000 : Winning 29 0x200029 0x8024000001000 :=
  nodePacked 25 1 false
    [(0x22002000002206, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 26 24 (.fork 31 16 47))))))),
    (0xffd5ed97fddfcdd0, .force 1 2 (.force 13 9 (.fork 37 49 53)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1000124000000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1000024800000008,
     True.intro⟩

public theorem win_200029_8080002001000 : Winning 29 0x200029 0x8080002001000 :=
  nodePacked 38 1 false
    [(0x7777f7bffddf6306, .force 4 55 (.force 7 6 (.fork 15 10 11))),
    (0x8880000000008cd0, .force 37 53 (.force 1 2 (.force 41 61 (.force 35 44 (.force 33 45 (.force 48 18 (.fork 32 16 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8080008000800 : Winning 29 0x200029 0x8080008000800 :=
  nodePacked 59 1 false
    [(0x73d6735673de73d6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x421802984010400, .force 1 2 (.force 41 61 (.force 42 63 (.force 25 8 (.fork 9 13 57))))),
    (0x8000048000000000, .force 15 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_10c008008_8000e00000001,
     True.intro⟩

public theorem win_200029_8084000001000 : Winning 29 0x200029 0x8084000001000 :=
  nodePacked 25 1 false
    [(0x2200020000002206, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xddf7f5bffddfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8100002001000 : Winning 29 0x200029 0x8100002001000 :=
  nodePacked 38 1 false
    [(0xef77efbfeddf6006, .force 15 10 (.force 7 11 (.fork 4 6 55))),
    (0x80000000008fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [28, 60] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_8404402000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_8444002000000,
     True.intro⟩

public theorem win_200029_8100008008000 : Winning 29 0x200029 0x8100008008000 :=
  nodePacked 39 1 false
    [(0x70000e0000500006, .force 37 53 (.force 38 36 (.force 4 55 (.force 6 7 (.fork 12 8 9))))),
    (0xff7e07ff78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000010000000000, .force 37 53 (.force 1 2 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8100010001000 : Winning 29 0x200029 0x8100010001000 :=
  nodePacked 60 1 false
    [(0x2000020000400006, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xcff7edbfed9fefd0, .force 1 2 (.fork 41 22 61))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200003_400b001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200003_800400b000000,
     True.intro⟩

public theorem win_200029_8104000001000 : Winning 29 0x200029 0x8104000001000 :=
  nodePacked 25 1 false
    [(0x2200000000002206, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xcdf7edb7eddfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [28, 35, 41, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1000020800080008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1000120800000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1000024800000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1008020800000008,
     True.intro⟩

public theorem win_200029_8108000008000 : Winning 29 0x200029 0x8108000008000 :=
  nodePacked 27 1 false
    [(0x2002204202023206, .force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.force 48 32 (.fork 53 37 58)))))),
    (0xdfd5cd1df5dd4dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))),
    (0x20022000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8200002001000 : Winning 29 0x200029 0x8200002001000 :=
  nodePacked 38 1 false
    [(0xff77dfbffddf6006, .force 15 10 (.force 7 11 (.fork 4 6 55))),
    (0x80000000008cd0, .force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x300, .force 4 55 (.force 7 6 (.fork 15 10 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8204000001000 : Winning 29 0x200029 0x8204000001000 :=
  nodePacked 25 1 false
    [(0x2200020020002206, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xddf7ddbfdddfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8400008008000 : Winning 29 0x200029 0x8400008008000 :=
  nodePacked 39 1 false
    [(0x70000f0000500006, .force 37 53 (.force 38 36 (.force 4 55 (.force 6 7 (.fork 12 8 9))))),
    (0xff7b07ff78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000000000000000, .force 37 53 (.force 38 36 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8408000008000 : Winning 29 0x200029 0x8408000008000 :=
  nodePacked 27 1 false
    [(0x2006200022022206, .force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.force 48 32 (.fork 53 37 58)))))),
    (0xdfd09d5fd5dd5dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x21022000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8800002001000 : Winning 29 0x200029 0x8800002001000 :=
  nodePacked 38 1 false
    [(0xff777fbffddf6006, .force 15 10 (.force 7 11 (.fork 4 6 55))),
    (0x80000000008fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8804000001000 : Winning 29 0x200029 0x8804000001000 :=
  nodePacked 25 1 false
    [(0x2200020000002206, .force 15 10 (.force 11 7 (.force 17 29 (.force 37 53 (.force 48 26 (.force 16 32 (.fork 18 19 33))))))),
    (0xddf77dbffddfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_a000000020002 : Winning 29 0x200029 0xa000000020002 :=
  nodePacked 33 2 false
    [(0x7bd4fbddffd0ffd4, .force 48 18 (.force 63 42 (.fork 53 37 58))),
    (0x8400040000090000, .force 37 53 (.force 15 10 (.fork 48 18 26))),
    (0x20002000040000, .force 63 42 (.force 23 43 (.force 15 10 (.force 7 11 (.force 4 6 (.fork 55 38 39))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_b022,
     True.intro⟩

public theorem win_200029_a000200000002 : Winning 29 0x200029 0xa000200000002 :=
  nodePacked 17 2 false
    [(0x7bd07bdc7bdc7bd4, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x420800184018400, .force 29 25 (.force 63 42 (.force 12 46 (.force 6 9 (.fork 4 7 8))))),
    (0x2000000000, .force 25 29 (.force 15 10 (.force 7 11 (.force 4 6 (.force 8 12 (.fork 42 59 63)))))),
    (0x8000040000000000, .force 15 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220029_b202,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220029_e202,
     True.intro⟩

public theorem win_200029_b000000000002 : Winning 29 0x200029 0xb000000000002 :=
  nodePacked 50 2 false
    [(0xc0000000400ff04, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x800040000000d0, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 15 10 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 60 41 45))))))))),
    (0x7270f9bdfbdd0000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 14 26 (.fork 12 8 13)))))),
    (0x8100060000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [17, 33] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224009_b022,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224009_b202,
     True.intro⟩

public theorem win_200029_b000000000004 : Winning 29 0x200029 0xb000000000004 :=
  nodePacked 50 1 false
    [(0xc00f0cfff0f7342, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x40000c0000000010, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x80, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))))),
    (0x400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x8800, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x3370003000100000, .force 15 10 (.force 63 42 (.force 23 43 (.force 7 11 (.force 55 39 (.fork 4 6 38)))))),
    (0x400000, .force 42 63 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 40 43 (.force 60 20 (.force 45 30 (.fork 37 33 53))))))))))),
    (0x8080000000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53))))))))),
    (0x30000000000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b000000000010 : Winning 29 0x200029 0xb000000000010 :=
  nodePacked 50 1 false
    [(0x40000000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xdd0f1ffff0fffc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x72200a0000900000, .force 2 1 (.force 10 15 (.force 14 6 (.force 26 38 (.fork 42 58 63))))),
    (0x8000000000400000, .force 1 2 (.force 41 61 (.force 13 9 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 14 12 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b000000000040 : Winning 29 0x200029 0xb000000000040 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x4ca0f0ffff0fff90, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x33100b0000900000, .force 2 1 (.force 10 15 (.force 42 63 (.force 62 22 (.fork 58 26 54))))),
    (0x8040040000400000, .force 1 2 (.force 41 61 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.fork 26 38 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b000000000200 : Winning 29 0x200029 0xb000000000200 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0xff0f0ffff0ffdd0, .force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x70000b0000d00000, .force 2 1 (.force 10 15 (.force 42 63 (.force 14 6 (.fork 26 38 58))))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 15 10 (.force 11 7 (.force 63 43 (.force 31 47 (.fork 26 16 56))))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 15 10 (.force 11 7 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b000000000400 : Winning 29 0x200029 0xb000000000400 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x4bf0f0fffb0fbb90, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))),
    (0x2000080004004040, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x30000900000, .force 2 1 (.force 34 18 (.force 42 63 (.force 22 62 (.force 38 46 (.force 6 54 (.fork 4 7 55))))))),
    (0x400000, .force 1 2 (.force 53 37 (.force 41 61 (.force 9 13 (.force 25 57 (.force 6 12 (.force 7 4 (.force 42 63 (.force 43 40 (.force 59 8 (.fork 11 15 27))))))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 9 13 (.force 6 12 (.force 7 4 (.force 22 52 (.fork 41 60 61))))))),
    (0x8400000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 41 61 (.force 15 11 (.force 60 22 (.force 45 30 (.fork 37 33 53))))))))),
    (0x1000000000000000, .force 1 2 (.force 37 53 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 63 42 (.force 23 43 (.fork 22 20 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b000000020000 : Winning 29 0x200029 0xb000000020000 :=
  nodePacked 50 1 false
    [(0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 15 10 (.fork 7 11 52)))))),
    (0x20000bfd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0xfff0fffdffdd4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224009_b022,
     True.intro⟩

public theorem win_200029_b000000040000 : Winning 29 0x200029 0xb000000040000 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 15 10 (.fork 7 11 52)))))),
    (0xbfd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xfff0ffffffdb4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_c000000040004 : Winning 29 0x200029 0xc000000040004 :=
  nodePacked 34 1 false
    [(0x73507bdafbda3b92, .force 37 53 (.force 42 63 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x4440, .force 37 53 (.force 42 63 (.force 38 46 (.force 32 47 (.force 35 33 (.force 36 39 (.fork 44 40 41))))))),
    (0xa0002000008000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x8c00840104010000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [48, 49] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220409_d044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220409_e044,
     True.intro⟩

public theorem win_200029_c000008008000 : Winning 29 0x200029 0xc000008008000 :=
  nodePacked 39 1 false
    [(0x7f40f30ff74f7f46, .force 37 53 (.force 38 36 (.force 55 4 (.force 23 7 (.fork 63 42 43))))),
    (0xb0007000800090, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000c0000100000, .force 1 2 (.force 37 53 (.force 13 9 (.force 61 41 (.force 29 45 (.fork 25 17 49))))))]
    [48, 49] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_2002007000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_200200b000000,
     True.intro⟩

public theorem win_200029_c000400000004 : Winning 29 0x200029 0xc000400000004 :=
  nodePacked 18 1 false
    [(0x7bd2d9d0ffdbffd2, .force 48 33 (.force 53 37 (.fork 63 42 58))),
    (0x8400260b00000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 26 30 48))))),
    (0x20002000000000, .force 48 33 (.force 10 15 (.force 42 63 (.force 26 58 (.fork 16 31 32)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220049_d404,
     True.intro⟩

public theorem win_200029_c008000008000 : Winning 29 0x200029 0xc008000008000 :=
  nodePacked 27 1 false
    [(0x2000200602063206, .force 53 37 (.force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.fork 48 32 58)))))),
    (0xdfd0dd19f5d94dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))),
    (0x20026000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59)))))))]
    [48, 49] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_400e004000000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_400d004000000,
     True.intro⟩

public theorem win_200029_d000000000002 : Winning 29 0x200029 0xd000000000002 :=
  nodePacked 49 2 false
    [(0xdd070defb0f7fd4, .force 63 42 (.force 23 43 (.force 22 20 (.force 53 37 (.force 61 57 (.fork 60 41 62)))))),
    (0x8b0004808000, .force 37 53 (.force 25 13 (.force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 6 7 9))))))),
    (0x7220002100500000, .force 63 42 (.force 23 43 (.force 15 10 (.force 7 11 (.force 55 39 (.fork 4 6 38)))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d000000000004 : Winning 29 0x200029 0xd000000000004 :=
  nodePacked 49 1 false
    [(0x20002000000002, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0xc80f0dbff0bffd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 61 1 (.fork 53 37 57)))))),
    (0xf3500f0000d00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 13 1 (.fork 37 25 53))))))]
    [18, 34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_d044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_d404,
     True.intro⟩

end TicTacToe.Qubic
