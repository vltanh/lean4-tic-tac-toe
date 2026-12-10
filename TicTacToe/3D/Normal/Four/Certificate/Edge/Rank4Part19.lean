module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_11009_1080000208000 : Winning 29 0x11009 0x1080000208000 :=
  nodePacked 42 1 false
    [(0x4000000000000006, .force 6 9 (.force 8 4 (.force 25 59 (.force 38 51 (.force 22 54 (.force 28 19 (.fork 60 41 44))))))),
    (0x9b10200000000110, .force 2 1 (.force 6 9 (.force 22 62 (.force 38 54 (.force 34 46 (.fork 51 17 25)))))),
    (0x4a6d1dfb99e6ca0, .force 2 1 (.force 9 6 (.force 22 62 (.force 41 60 (.force 25 57 (.fork 8 4 59)))))),
    (0x40000000000240, .force 2 1 (.force 8 4 (.force 25 59 (.force 38 51 (.force 22 62 (.force 28 19 (.fork 60 41 44))))))),
    (0x400000, .force 8 4 (.force 2 1 (.force 6 9 (.force 14 10 (.force 25 59 (.force 38 51 (.force 34 46 (.fork 50 18 26)))))))),
    (0x8000002000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 22 62 (.force 38 54 (.force 34 46 (.fork 50 18 26))))))),
    (0x2000020040000000, .force 6 9 (.force 8 4 (.force 25 59 (.force 38 51 (.force 22 54 (.fork 2 1 62))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_1042000808000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_1040004808000,
     True.intro⟩

public theorem win_11009_2000002402000 : Winning 29 0x11009 0x2000002402000 :=
  nodePacked 37 1 false
    [(0xeeecfeceeca6cee6, .force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x1110011001100110, .force 48 32 (.force 26 15 (.force 21 31 (.force 53 5 (.fork 63 42 58))))),
    (0x1000100000000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104001009_4024800004000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104001009_4124000004000,
     True.intro⟩

public theorem win_11009_2000002480000 : Winning 29 0x11009 0x2000002480000 :=
  nodePacked 28 1 false
    [(0xeffdeedfeca6cff6, .force 60 44 (.fork 20 24 40)),
    (0x1000110001100000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [13, 37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_91009_10000012400080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_91009_10002012400000,
     True.intro⟩

public theorem win_11009_2000012400000 : Winning 29 0x11009 0x2000012400000 :=
  nodePacked 19 1 false
    [(0xfffcffdcedb0cff6, .force 48 32 (.fork 18 17 33)),
    (0x1000300060000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91009_2000012402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91009_2002012400000,
     True.intro⟩

public theorem win_11009_2000100200002 : Winning 29 0x11009 0x2000100200002 :=
  nodePacked 41 2 false
    [(0xeffdececee8ceff4, .force 60 22 (.force 20 40 (.fork 28 24 44))),
    (0x1000111011100000, .force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 17 18 34))))),
    (0x400000, .force 8 4 (.force 9 6 (.force 11 10 (.force 25 57 (.force 42 59 (.force 56 26 (.fork 40 24 43)))))))]
    [17, 33] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100401009_4040400010004,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100401009_4040000050004,
     True.intro⟩

public theorem win_11009_2000100200004 : Winning 29 0x11009 0x2000100200004 :=
  nodePacked 60 1 false
    [(0xeffdeeeeeeceeff2, .force 28 44 (.fork 20 24 40)),
    (0x11001100000, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0x100010000000, .force 9 6 (.force 8 4 (.force 41 22 (.force 25 57 (.force 42 59 (.fork 40 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_2000100200010 : Winning 29 0x11009 0x2000100200010 :=
  nodePacked 38 1 false
    [(0xfff5ff90fdd0cfe6, .force 51 25 (.force 17 34 (.fork 19 18 35))),
    (0x8002e000e2000, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.fork 20 24 40))))),
    (0x2000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 22 54 (.force 42 62 (.force 50 26 (.fork 34 18 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_2000100200020 : Winning 29 0x11009 0x2000100200020 :=
  nodePacked 51 1 false
    [(0xffd5ffd0ffd0efd6, .force 19 35 (.fork 17 18 34)),
    (0x600060000, .force 25 38 (.force 9 6 (.force 41 57 (.force 22 60 (.fork 19 28 35))))),
    (0x800080000, .force 25 38 (.force 2 1 (.force 9 6 (.force 41 57 (.force 22 60 (.force 42 62 (.fork 8 4 59)))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_48008000080008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_40008800080008,
     True.intro⟩

public theorem win_11009_2000100200040 : Winning 29 0x11009 0x2000100200040 :=
  nodePacked 48 1 false
    [(0xc000e000e0006, .force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))),
    (0xfff0fff0ffd0efb0, .force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_2000100200100 : Winning 29 0x11009 0x2000100200100 :=
  nodePacked 51 1 false
    [(0xfff5fff0ffd0eef6, .force 19 35 (.fork 17 18 34)),
    (0x600060000, .force 25 38 (.force 9 6 (.force 41 57 (.force 22 60 (.fork 19 28 35))))),
    (0x800080000, .force 6 9 (.force 2 1 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_2000100200200 : Winning 29 0x11009 0x2000100200200 :=
  nodePacked 48 1 false
    [(0xeefceeeeeeceece6, .force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))),
    (0x1100111011100110, .force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_2000100200400 : Winning 29 0x11009 0x2000100200400 :=
  nodePacked 48 1 false
    [(0xc000e000e0006, .force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))),
    (0xfff0fff0ffd0ebf0, .force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_2000100208000 : Winning 29 0x11009 0x2000100208000 :=
  nodePacked 48 1 false
    [(0xee7ceeaeeece6ee6, .force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))),
    (0x1180115011100110, .force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_2002002100000 : Winning 29 0x11009 0x2002002100000 :=
  nodePacked 13 1 false
    [(0xfffdffdffdee0006, .force 15 14 (.force 7 11 (.force 5 10 (.fork 6 4 9)))),
    (0xcff0, .force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_2002002400000 : Winning 29 0x11009 0x2002002400000 :=
  nodePacked 13 1 false
    [(0xc666, .force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0xffedffdfedb60910, .force 15 14 (.force 5 10 (.fork 1 2 9)))]
    [7, 19, 28, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11089_10002002402000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11089_10002012400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11089_10002002480000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11089_12002002400000,
     True.intro⟩

public theorem win_11009_2002003000000 : Winning 29 0x11009 0x2002003000000 :=
  nodePacked 13 1 false
    [(0xfffdffdff0fe0006, .force 8 4 (.force 15 14 (.force 9 6 (.fork 10 5 11)))),
    (0xcff0, .force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [26, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11089_10002004440000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11089_10002040440000,
     True.intro⟩

public theorem win_11009_2002012000000 : Winning 29 0x11009 0x2002012000000 :=
  nodePacked 13 1 false
    [(0x6, .force 8 4 (.force 15 14 (.force 9 6 (.fork 10 5 11)))),
    (0xfffdffdfedb6cd90, .force 1 2 (.fork 9 5 6)),
    (0x20, .force 2 1 (.force 14 15 (.fork 6 9 10))),
    (0x40, .force 1 2 (.force 5 9 (.fork 15 10 14)))]
    [9, 19, 22] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11089_10002000480040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11089_10002010480000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11089_10002002480000,
     True.intro⟩

public theorem win_11009_2003002000000 : Winning 29 0x11009 0x2003002000000 :=
  nodePacked 13 1 false
    [(0xfffdff0ffdfe0006, .force 15 14 (.force 7 11 (.force 5 10 (.fork 6 4 9)))),
    (0xcff0, .force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [38, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11089_10022200400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11089_10202200400000,
     True.intro⟩

public theorem win_11009_2012002000000 : Winning 29 0x11009 0x2012002000000 :=
  nodePacked 13 1 false
    [(0xfffdfedffdfe0006, .force 8 4 (.force 15 14 (.force 9 6 (.fork 10 5 11)))),
    (0xcff0, .force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4000002480000 : Winning 29 0x11009 0x4000002480000 :=
  nodePacked 28 1 false
    [(0xeffbeeffeca6eff6, .force 60 44 (.fork 20 24 40)),
    (0x1000110001100000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4000012400000 : Winning 29 0x11009 0x4000012400000 :=
  nodePacked 19 1 false
    [(0xfffafffcedb0eff6, .force 48 32 (.fork 18 17 33)),
    (0x1000300060000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4000100200002 : Winning 29 0x11009 0x4000100200002 :=
  nodePacked 41 2 false
    [(0xeffbeceeee8eeff4, .force 60 22 (.force 20 40 (.fork 28 24 44))),
    (0x1000111011100000, .force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 17 18 34))))),
    (0x400000, .force 8 4 (.force 9 6 (.force 11 10 (.force 25 57 (.force 42 59 (.force 56 26 (.fork 40 24 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4000100200004 : Winning 29 0x11009 0x4000100200004 :=
  nodePacked 60 1 false
    [(0xeffbeeeaeecaeff2, .force 28 44 (.fork 20 24 40)),
    (0x11001100000, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0x100010000000, .force 9 6 (.force 8 4 (.force 41 22 (.force 25 57 (.force 42 59 (.fork 40 20 43))))))]
    [18, 34] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_40400040004008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4040400040000008,
     True.intro⟩

public theorem win_11009_4000100200010 : Winning 29 0x11009 0x4000100200010 :=
  nodePacked 38 1 false
    [(0xfff3ffb0ddd0efe6, .force 51 25 (.force 19 35 (.fork 17 18 34))),
    (0x8000e200e0000, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.fork 20 24 40))))),
    (0x2000000, .force 6 9 (.force 22 54 (.force 41 60 (.force 44 35 (.force 2 1 (.force 10 14 (.force 42 62 (.force 58 26 (.force 43 40 (.force 63 23 (.fork 46 29 34)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4000100200020 : Winning 29 0x11009 0x4000100200020 :=
  nodePacked 51 1 false
    [(0xffd3ffd0ffd0efd6, .force 19 35 (.fork 17 18 34)),
    (0xe000e0000, .force 25 38 (.force 2 1 (.force 9 6 (.force 41 57 (.force 22 60 (.force 42 62 (.fork 8 4 59)))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_48001000080008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_40001800080008,
     True.intro⟩

public theorem win_11009_4000100200040 : Winning 29 0x11009 0x4000100200040 :=
  nodePacked 60 1 false
    [(0xeeeafeeeeeceeea6, .force 4 8 (.force 20 40 (.force 36 52 (.fork 24 28 48)))),
    (0x111000001100110, .force 28 44 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35))))),
    (0x11000000000, .force 8 4 (.force 44 28 (.force 1 2 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.force 5 13 (.fork 10 11 15)))))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_40400080000028,
     True.intro⟩

public theorem win_11009_4000100200100 : Winning 29 0x11009 0x4000100200100 :=
  nodePacked 60 1 false
    [(0xeffbeeeeeeceeef6, .force 28 44 (.fork 20 24 40)),
    (0x11001100000, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0x100010000000, .force 9 6 (.force 1 2 (.force 13 5 (.force 41 22 (.force 25 57 (.force 37 49 (.force 45 33 (.fork 15 14 30))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4000100200200 : Winning 29 0x11009 0x4000100200200 :=
  nodePacked 17 1 false
    [(0x2000000000006, .force 18 19 (.force 48 33 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))),
    (0xfff8fffcffd0edf0, .force 1 2 (.force 18 19 (.fork 33 48 49))),
    (0x1000200040000, .force 2 1 (.force 4 8 (.force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 5 7 (.fork 10 14 15)))))))))),
    (0x80000, .force 1 2 (.force 33 49 (.force 34 51 (.force 48 18 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4000100200400 : Winning 29 0x11009 0x4000100200400 :=
  nodePacked 51 1 false
    [(0xfff3fff0ffd0ebf6, .force 19 35 (.fork 17 18 34)),
    (0xe000e0000, .force 25 38 (.force 2 1 (.force 9 6 (.force 41 57 (.force 22 60 (.force 42 62 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4000100208000 : Winning 29 0x11009 0x4000100208000 :=
  nodePacked 51 1 false
    [(0xfff3fff0ffd06ff6, .force 19 35 (.fork 17 18 34)),
    (0xe000e0000, .force 25 38 (.force 2 1 (.force 9 6 (.force 41 57 (.force 22 60 (.force 42 62 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4001000200002 : Winning 29 0x11009 0x4001000200002 :=
  nodePacked 41 2 false
    [(0xeffbeceeee8eeff4, .force 60 22 (.force 20 40 (.fork 28 24 44))),
    (0x1000110111100000, .force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 17 18 34))))),
    (0x400000, .force 9 6 (.force 25 57 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 51 34 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4001000200004 : Winning 29 0x11009 0x4001000200004 :=
  nodePacked 60 1 false
    [(0xeffbeeeaeecaeff2, .force 28 44 (.fork 20 24 40)),
    (0x10101100000, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0x10000000, .force 22 41 (.force 8 4 (.force 48 32 (.force 18 33 (.force 26 30 (.force 52 56 (.fork 37 7 15))))))),
    (0x100000000000, .force 20 40 (.force 32 48 (.force 28 24 (.force 22 41 (.force 25 19 (.force 6 9 (.fork 38 51 54)))))))]
    [18, 34] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_80400040004008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4080400040000008,
     True.intro⟩

public theorem win_11009_4001000200010 : Winning 29 0x11009 0x4001000200010 :=
  nodePacked 38 1 false
    [(0xffe3ffa3fdc0efe2, .force 51 25 (.force 17 34 (.fork 19 18 35))),
    (0x8000c000e0004, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.fork 20 24 40))))),
    (0x2000000, .force 6 9 (.force 32 48 (.force 22 54 (.force 41 60 (.force 35 44 (.force 34 33 (.fork 51 17 19)))))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100401009_10040400040004,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100401009_14040000040004,
     True.intro⟩

public theorem win_11009_4001000200020 : Winning 29 0x11009 0x4001000200020 :=
  nodePacked 38 1 false
    [(0xffd3ff83fdd0efd2, .force 51 25 (.force 17 34 (.fork 19 18 35))),
    (0x8000c000e0004, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.fork 20 24 40))))),
    (0x2000000, .force 6 9 (.force 32 48 (.force 22 54 (.force 41 60 (.force 35 44 (.force 34 33 (.fork 51 17 19)))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100401009_10040004040400,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100401009_410040000040400,
     True.intro⟩

public theorem win_11009_4001000200040 : Winning 29 0x11009 0x4001000200040 :=
  nodePacked 60 1 false
    [(0xeffbeeeeeeceefb6, .force 28 44 (.fork 20 24 40)),
    (0x10100000, .force 22 41 (.force 1 2 (.force 48 32 (.force 18 33 (.force 26 30 (.force 52 56 (.fork 37 7 15))))))),
    (0x101000000, .force 28 44 (.force 40 20 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))),
    (0x10000000000, .force 4 8 (.force 44 28 (.force 48 32 (.force 41 22 (.force 18 33 (.force 19 17 (.fork 35 38 51))))))),
    (0x100000000000, .force 20 40 (.force 32 48 (.force 28 24 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4001000200100 : Winning 29 0x11009 0x4001000200100 :=
  nodePacked 51 1 false
    [(0xfff3ffe3ffd0eef6, .force 19 35 (.fork 17 18 34)),
    (0x400060000, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x800080000, .force 25 38 (.force 1 2 (.force 9 6 (.force 13 5 (.force 48 32 (.force 37 49 (.fork 15 14 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4001000200200 : Winning 29 0x11009 0x4001000200200 :=
  nodePacked 60 1 false
    [(0xeffbeeeeeeceedf6, .force 28 44 (.fork 20 24 40)),
    (0x11100000, .force 22 41 (.force 1 2 (.force 48 32 (.force 18 33 (.force 26 30 (.force 52 56 (.fork 37 7 15))))))),
    (0x100000000, .force 8 4 (.force 41 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 42 59 (.fork 40 20 43))))))),
    (0x10000000000, .force 28 44 (.force 32 48 (.force 22 41 (.force 25 19 (.force 8 4 (.force 42 59 (.fork 2 1 62))))))),
    (0x100000000000, .force 22 41 (.force 48 32 (.force 40 20 (.force 18 33 (.force 19 17 (.force 25 28 (.fork 51 35 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4001000200400 : Winning 29 0x11009 0x4001000200400 :=
  nodePacked 51 1 false
    [(0xfff3ffe3ffd0ebf6, .force 19 35 (.fork 17 18 34)),
    (0xc000e0000, .force 25 38 (.force 2 1 (.force 9 6 (.force 41 57 (.force 22 60 (.force 42 62 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4001000208000 : Winning 29 0x11009 0x4001000208000 :=
  nodePacked 51 1 false
    [(0xfff3ffe3ffd06ff6, .force 19 35 (.fork 17 18 34)),
    (0xc000e0000, .force 25 38 (.force 2 1 (.force 9 6 (.force 41 57 (.force 22 60 (.force 42 62 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4002000400080 : Winning 29 0x11009 0x4002000400080 :=
  nodePacked 52 1 false
    [(0xffeaffcefe0eee66, .force 4 8 (.force 36 20 (.fork 48 24 32))),
    (0xa00110, .force 48 32 (.force 60 56 (.force 28 44 (.fork 20 24 40)))),
    (0x1001101100000, .force 1 2 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_4002000400100 : Winning 29 0x11009 0x4002000400100 :=
  nodePacked 51 1 false
    [(0xffe3ffd3ffb0ee76, .force 19 35 (.fork 17 18 34)),
    (0x400060000, .force 6 9 (.force 48 32 (.force 24 36 (.force 28 20 (.force 38 25 (.force 35 19 (.fork 44 41 60))))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 26 31 (.force 27 24 (.force 42 63 (.force 10 58 (.fork 15 5 39))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_8001040020001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_8001440000001,
     True.intro⟩

public theorem win_11009_5000080000002 : Winning 29 0x11009 0x5000080000002 :=
  nodePacked 51 2 false
    [(0xfff2fff37ff0eff4, .force 19 35 (.fork 17 18 34)),
    (0xc000e0000, .force 25 38 (.force 8 4 (.force 9 6 (.force 42 59 (.force 41 57 (.force 43 40 (.fork 63 21 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_5000080000004 : Winning 29 0x11009 0x5000080000004 :=
  nodePacked 51 1 false
    [(0xfff2fff37ff0eff2, .force 19 35 (.fork 17 18 34)),
    (0x20000, .force 19 35 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60))))),
    (0x8000c0000, .force 34 17 (.force 4 8 (.force 38 25 (.force 21 55 (.fork 42 46 63)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_10005000100200,
     True.intro⟩

public theorem win_11009_5000080000010 : Winning 29 0x11009 0x5000080000010 :=
  nodePacked 51 1 false
    [(0xfff2fff37ff0efe6, .force 19 35 (.fork 17 18 34)),
    (0xc000e0000, .force 25 38 (.force 2 1 (.force 9 6 (.force 41 57 (.force 22 60 (.force 42 62 (.force 8 59 (.force 43 40 (.fork 63 21 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_5000080000020 : Winning 29 0x11009 0x5000080000020 :=
  nodePacked 51 1 false
    [(0xfff2fff37ff0efd6, .force 19 35 (.fork 17 18 34)),
    (0xc000e0000, .force 6 9 (.force 4 8 (.force 38 25 (.force 22 54 (.force 21 55 (.force 23 20 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_5000080000040 : Winning 29 0x11009 0x5000080000040 :=
  nodePacked 51 1 false
    [(0xfff2fff37ff0efb6, .force 19 35 (.fork 17 18 34)),
    (0xc000e0000, .force 4 8 (.force 2 1 (.force 38 25 (.force 21 55 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_5000080000100 : Winning 29 0x11009 0x5000080000100 :=
  nodePacked 51 1 false
    [(0xfff2fff37ff0eef6, .force 19 35 (.fork 17 18 34)),
    (0xc000e0000, .force 25 38 (.force 2 1 (.force 9 6 (.force 41 57 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_5000080000200 : Winning 29 0x11009 0x5000080000200 :=
  nodePacked 51 1 false
    [(0xfff2fff37ff0edf6, .force 19 35 (.fork 17 18 34)),
    (0xc000e0000, .force 4 8 (.force 2 1 (.force 38 25 (.force 21 55 (.force 42 63 (.force 22 62 (.force 54 6 (.fork 60 41 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_5000080000400 : Winning 29 0x11009 0x5000080000400 :=
  nodePacked 51 1 false
    [(0xfff2fff37ff0ebf6, .force 19 35 (.fork 17 18 34)),
    (0xc000e0000, .force 25 38 (.force 2 1 (.force 8 4 (.force 9 6 (.force 42 59 (.force 22 62 (.fork 41 57 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_5000080008000 : Winning 29 0x11009 0x5000080008000 :=
  nodePacked 63 1 false
    [(0x7770bb9f59dc6ee6, .force 29 46 (.force 4 8 (.force 21 42 (.force 38 55 (.fork 25 17 51))))),
    (0x880404022020110, .force 23 43 (.force 1 2 (.force 21 42 (.force 41 61 (.fork 22 20 60))))),
    (0x200000, .force 23 43 (.force 29 46 (.force 6 9 (.force 4 8 (.force 7 5 (.force 55 39 (.force 51 59 (.force 17 34 (.fork 19 18 35))))))))),
    (0x40000000000, .force 23 43 (.force 6 9 (.force 4 8 (.force 7 5 (.force 55 39 (.force 38 21 (.fork 51 25 59)))))))]
    [26, 37, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_40400200021,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_8000040400200020,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2006400400_d0000200020,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_44400200020,
     True.intro⟩

public theorem win_11009_7000080000000 : Winning 29 0x11009 0x7000080000000 :=
  nodePacked 51 1 false
    [(0xfff0fff37ff0eff6, .force 19 35 (.fork 17 18 34)),
    (0xc000e0000, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_8000002400100 : Winning 29 0x11009 0x8000002400100 :=
  nodePacked 42 1 false
    [(0x73767bde69966ad6, .force 48 32 (.force 21 63 (.force 26 31 (.force 10 58 (.fork 15 5 37))))),
    (0x400000004000420, .force 2 1 (.force 9 6 (.force 48 32 (.force 18 33 (.force 34 50 (.force 63 21 (.fork 46 29 38))))))),
    (0x881802100008000, .force 2 1 (.force 6 9 (.force 10 14 (.force 26 58 (.fork 21 31 63))))),
    (0x8000000080200000, .force 2 1 (.force 6 9 (.force 10 14 (.force 26 58 (.force 48 32 (.fork 15 5 37))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_8024800000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_8124000000010,
     True.intro⟩

public theorem win_11009_8000002480000 : Winning 29 0x11009 0x8000002480000 :=
  nodePacked 28 1 false
    [(0xeff7eeffeca6eff6, .force 60 44 (.fork 20 24 40)),
    (0x1000110001100000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_8000012400000 : Winning 29 0x11009 0x8000012400000 :=
  nodePacked 19 1 false
    [(0xfff6fffcedb0eff6, .force 48 32 (.fork 18 17 33)),
    (0x1000300060000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_8000100200004 : Winning 29 0x11009 0x8000100200004 :=
  nodePacked 60 1 false
    [(0xeff7eeeeeeceeff2, .force 28 44 (.fork 20 24 40)),
    (0x100000, .force 28 44 (.force 22 41 (.force 25 19 (.force 4 8 (.force 6 9 (.force 7 5 (.force 37 52 (.force 13 49 (.fork 15 11 14))))))))),
    (0x101011000000, .force 9 6 (.force 8 4 (.force 10 11 (.force 41 22 (.force 25 57 (.force 42 59 (.fork 40 20 43))))))),
    (0x10000000000, .force 22 41 (.force 4 8 (.force 6 9 (.force 7 5 (.force 54 38 (.force 52 37 (.force 53 55 (.force 36 20 (.fork 48 24 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_8000100200100 : Winning 29 0x11009 0x8000100200100 :=
  nodePacked 60 1 false
    [(0xeff7eeeeeeceeef6, .force 28 44 (.fork 20 24 40)),
    (0x100000, .force 22 41 (.force 1 2 (.force 9 6 (.force 13 5 (.force 28 44 (.force 25 19 (.force 37 49 (.force 7 52 (.fork 15 11 14))))))))),
    (0x111011000000, .force 9 6 (.force 1 2 (.force 13 5 (.force 41 22 (.force 25 57 (.force 37 49 (.force 45 33 (.fork 15 14 30))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_8002000400080 : Winning 29 0x11009 0x8002000400080 :=
  nodePacked 52 1 false
    [(0xffe6ffcefe0eee66, .force 4 8 (.force 36 20 (.fork 48 24 32))),
    (0xa00110, .force 48 32 (.force 60 56 (.force 28 44 (.fork 20 24 40)))),
    (0x1001101100000, .force 1 2 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_8002000400100 : Winning 29 0x11009 0x8002000400100 :=
  nodePacked 42 1 false
    [(0x26, .force 9 6 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.force 43 41 (.fork 63 21 23))))))),
    (0x7be7fbdf7b9e8810, .force 2 1 (.force 6 9 (.force 10 14 (.force 26 58 (.fork 21 31 63))))),
    (0x400000084006640, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.force 63 21 (.fork 46 29 38)))))),
    (0x200000, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.force 7 4 (.force 48 32 (.force 18 33 (.force 58 26 (.force 63 53 (.force 46 29 (.fork 34 38 50))))))))))),
    (0x8000000000000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.force 26 58 (.force 31 21 (.force 48 32 (.force 18 33 (.force 24 36 (.force 27 25 (.fork 19 17 23)))))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_8020004000810,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_108020004000010,
     True.intro⟩

public theorem win_11009_8040000200100 : Winning 29 0x11009 0x8040000200100 :=
  nodePacked 25 1 false
    [(0xacb7e8bfec8eecb2, .force 9 6 (.force 41 57 (.force 60 22 (.force 20 40 (.fork 28 24 44))))),
    (0x5340024000000244, .force 48 32 (.force 24 36 (.force 18 33 (.force 19 17 (.fork 28 20 22))))),
    (0x110011100000, .force 1 2 (.force 9 6 (.force 13 5 (.force 37 49 (.force 48 32 (.fork 15 14 26)))))),
    (0x400000, .force 9 6 (.force 41 57 (.force 48 32 (.force 24 36 (.force 26 27 (.force 11 56 (.fork 15 7 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_9000002000004 : Winning 29 0x11009 0x9000002000004 :=
  nodePacked 60 1 false
    [(0xeff0eeffeceeeff2, .force 28 44 (.fork 20 24 40)),
    (0x10001100000, .force 8 4 (.force 41 22 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.force 21 61 (.force 26 31 (.fork 42 58 63))))))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 4 8 (.force 38 55 (.fork 6 9 54))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_44440000001,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_444040000001,
     True.intro⟩

public theorem win_11009_9000002000010 : Winning 29 0x11009 0x9000002000010 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 31 26 (.force 63 42 (.force 29 46 (.force 28 30 (.force 60 44 (.fork 20 24 40)))))),
    (0x8ff0e8ffec8eefe0, .force 1 2 (.force 41 61 (.force 60 22 (.force 28 44 (.fork 20 24 40))))),
    (0x5000150011500000, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.force 26 31 (.force 41 61 (.fork 11 8 56)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211009_b000002000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211009_d000002000010,
     True.intro⟩

public theorem win_11009_9000002000020 : Winning 29 0x11009 0x9000002000020 :=
  nodePacked 21 1 false
    [(0x3000000000000006, .force 63 42 (.force 31 26 (.force 29 46 (.force 28 30 (.force 23 43 (.fork 20 22 24)))))),
    (0x8ff0e8ffec8eefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 28 44 (.fork 20 24 40))))),
    (0x4000150011500000, .force 1 2 (.force 8 4 (.force 26 31 (.force 41 61 (.force 11 56 (.fork 9 6 10)))))),
    (0x20000000000, .force 63 42 (.force 31 26 (.force 29 46 (.force 28 30 (.force 60 44 (.fork 20 24 40))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211009_b000002000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211009_d000002000020,
     True.intro⟩

public theorem win_11009_9000002000040 : Winning 29 0x11009 0x9000002000040 :=
  nodePacked 21 1 false
    [(0x30a0000000000006, .force 31 26 (.force 63 42 (.force 23 43 (.force 29 46 (.force 28 30 (.fork 20 22 24)))))),
    (0x350f8fffd0eefb0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xcc00050000500000, .force 1 2 (.force 8 4 (.force 26 31 (.force 41 61 (.force 11 56 (.force 10 9 (.fork 15 5 7))))))),
    (0x20000800000, .force 31 26 (.force 63 42 (.force 29 46 (.force 28 30 (.force 60 44 (.fork 20 24 40))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211009_b000002000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211009_d000002000040,
     True.intro⟩

public theorem win_11009_9000002000100 : Winning 29 0x11009 0x9000002000100 :=
  nodePacked 42 1 false
    [(0x2, .force 6 9 (.force 63 21 (.force 43 23 (.force 41 40 (.force 22 60 (.force 2 62 (.force 10 14 (.force 26 58 (.force 18 30 (.force 46 29 (.force 17 19 (.fork 34 38 50)))))))))))),
    (0xff0f0ffdd1ceef0, .force 63 21 (.force 2 1 (.force 43 23 (.force 22 62 (.fork 41 40 60))))),
    (0x70000b0020c20000, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.force 26 58 (.fork 21 31 63)))))),
    (0x8000000000200000, .force 2 1 (.force 6 9 (.force 22 62 (.force 38 54 (.force 34 46 (.force 50 18 (.fork 14 10 26)))))))]
    [2, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_9004000000012,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_d004000000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_b004000000010,
     True.intro⟩

end TicTacToe.Qubic
