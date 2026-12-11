module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_11009_1000100200020 : Winning 29 0x11009 0x1000100200020 :=
  nodePacked 42 1 false
    [(0x2, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.force 41 40 (.fork 9 6 57)))))))),
    (0x10, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.force 63 23 (.force 46 29 (.force 38 34 (.fork 6 9 54)))))))),
    (0x800000000000100, .force 2 1 (.force 9 6 (.force 22 62 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38))))))),
    (0x4000000000000004, .force 8 4 (.force 6 9 (.force 25 59 (.force 38 51 (.force 22 54 (.force 28 19 (.fork 60 44 41))))))),
    (0x200, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.force 41 40 (.force 22 60 (.fork 2 1 62))))))))),
    (0x40, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.force 63 23 (.force 46 29 (.force 38 34 (.force 25 51 (.fork 8 4 59))))))))),
    (0x2000020000080080, .force 6 9 (.force 8 4 (.force 25 59 (.force 38 51 (.force 22 54 (.fork 2 1 62)))))),
    (0x80004010002000, .force 9 6 (.force 2 1 (.force 22 62 (.force 41 60 (.force 25 57 (.fork 8 4 59)))))),
    (0x844e888e8c868c00, .force 8 4 (.force 2 1 (.force 22 62 (.force 25 59 (.force 28 19 (.fork 60 41 44)))))),
    (0x1310711061104000, .force 2 1 (.force 8 4 (.force 25 59 (.force 22 62 (.force 19 28 (.fork 51 38 35)))))),
    (0x2000000, .force 2 1 (.force 8 4 (.force 22 62 (.force 41 60 (.force 40 43 (.force 56 24 (.force 26 11 (.force 10 58 (.fork 6 9 14))))))))),
    (0x400000, .force 8 4 (.force 2 1 (.force 25 59 (.force 38 51 (.force 34 46 (.force 50 18 (.force 26 14 (.force 10 58 (.fork 9 6 11)))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_1040004010400,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_401040000010400,
     True.intro⟩

public theorem win_11009_1000100200040 : Winning 29 0x11009 0x1000100200040 :=
  nodePacked 60 1 false
    [(0xeffeeeeeeeceefb6, .force 28 44 (.fork 20 24 40)),
    (0x1100000, .force 28 44 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35))))),
    (0x11000000000, .force 44 28 (.force 1 2 (.force 8 4 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.force 5 13 (.fork 10 11 15)))))))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_40004080000028,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_60004080000008,
     True.intro⟩

public theorem win_11009_1000100200400 : Winning 29 0x11009 0x1000100200400 :=
  nodePacked 51 1 false
    [(0xfff6fff0ffd0ebf6, .force 19 35 (.fork 17 18 34)),
    (0xe000e0000, .force 25 38 (.force 2 1 (.force 9 6 (.force 41 57 (.force 22 60 (.force 42 62 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000100208000 : Winning 29 0x11009 0x1000100208000 :=
  nodePacked 37 1 false
    [(0x8cee8cce8e8e4004, .force 4 8 (.force 6 9 (.force 7 5 (.force 52 22 (.force 20 36 (.force 28 24 (.fork 60 40 44))))))),
    (0x7310731071500900, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 25 (.force 17 33 (.force 19 18 (.fork 51 34 35))))))),
    (0x80, .force 1 2 (.force 9 6 (.force 4 8 (.force 13 5 (.force 25 49 (.force 51 38 (.force 19 35 (.fork 17 18 34)))))))),
    (0x2000, .force 4 8 (.force 6 9 (.force 1 2 (.force 7 5 (.force 22 52 (.force 60 41 (.force 28 44 (.fork 20 24 40))))))))]
    [1, 4, 5, 6, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104001009_1040000018004,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_104001009_1040000018004,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104001009_1040000018400,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_104001009_1040000018040,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104001009_1040000018040,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104001009_1040000018020,
     True.intro⟩

public theorem win_11009_1000200200002 : Winning 29 0x11009 0x1000200200002 :=
  nodePacked 41 2 false
    [(0xeffcecfdee8ceff4, .force 60 22 (.force 20 40 (.fork 28 24 44))),
    (0x1000110011100000, .force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 17 18 34))))),
    (0x400000, .force 8 4 (.force 9 6 (.force 11 10 (.force 25 57 (.force 42 59 (.force 40 43 (.fork 56 24 26)))))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100401009_1040400040004,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100401009_5040000040004,
     True.intro⟩

public theorem win_11009_1000200200004 : Winning 29 0x11009 0x1000200200004 :=
  nodePacked 60 1 false
    [(0xeffeeefdeeceeff2, .force 28 44 (.fork 20 24 40)),
    (0x10001100000, .force 22 41 (.force 28 44 (.force 25 19 (.force 6 9 (.fork 38 51 54))))),
    (0x100010000000, .force 9 6 (.force 8 4 (.force 41 22 (.force 25 57 (.force 42 59 (.fork 40 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000200200010 : Winning 29 0x11009 0x1000200200010 :=
  nodePacked 38 1 false
    [(0xfff6ffb0fdd0efe6, .force 51 25 (.force 17 34 (.fork 19 18 35))),
    (0x8000d000e0000, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.fork 20 24 40))))),
    (0x2000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 22 54 (.force 42 62 (.force 34 46 (.fork 50 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000200200040 : Winning 29 0x11009 0x1000200200040 :=
  nodePacked 60 1 false
    [(0xeffeeefdeeceefb6, .force 28 44 (.fork 20 24 40)),
    (0x10001100000, .force 28 44 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35))))),
    (0x100000000000, .force 20 40 (.force 28 24 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4004080000028,
     True.intro⟩

public theorem win_11009_1000200200100 : Winning 29 0x11009 0x1000200200100 :=
  nodePacked 51 1 false
    [(0xfff6fff0ffd0eef6, .force 19 35 (.fork 17 18 34)),
    (0x500060000, .force 25 38 (.force 9 6 (.force 41 57 (.force 22 60 (.fork 19 28 35))))),
    (0x800080000, .force 6 9 (.force 2 1 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000200200200 : Winning 29 0x11009 0x1000200200200 :=
  nodePacked 60 1 false
    [(0xeffeeefdeeceedf6, .force 28 44 (.fork 20 24 40)),
    (0x10001100000, .force 28 44 (.force 22 41 (.force 25 19 (.force 8 4 (.force 42 59 (.fork 2 1 62)))))),
    (0x100000000000, .force 20 40 (.force 28 24 (.force 22 41 (.force 25 19 (.force 8 4 (.force 42 59 (.fork 2 1 62)))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4004000010028,
     True.intro⟩

public theorem win_11009_1000200200400 : Winning 29 0x11009 0x1000200200400 :=
  nodePacked 60 1 false
    [(0xeffeeefdeeceebf6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 8 4 (.force 6 9 (.force 38 54 (.force 25 51 (.force 42 59 (.fork 2 1 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000200208000 : Winning 29 0x11009 0x1000200208000 :=
  nodePacked 41 1 false
    [(0xeffeecddea8e6ff6, .force 60 22 (.force 20 40 (.fork 28 24 44))),
    (0x1000110011100000, .force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 17 18 34))))),
    (0x400000, .force 8 4 (.force 9 6 (.force 11 10 (.force 25 57 (.force 42 59 (.force 40 43 (.fork 56 24 26)))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100401009_1042000048000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100401009_1040004048000,
     True.intro⟩

public theorem win_11009_1000200400002 : Winning 29 0x11009 0x1000200400002 :=
  nodePacked 21 2 false
    [(0xf774fbb0fd90eee4, .force 4 8 (.force 38 55 (.force 51 25 (.force 19 35 (.fork 17 18 34))))),
    (0x80004000000110, .force 31 26 (.force 63 42 (.force 23 43 (.force 19 27 (.force 51 35 (.fork 17 18 34)))))),
    (0x808040d020c0000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 26 31 (.force 38 55 (.fork 14 2 50)))))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211009_1000200420002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211009_3000200400002,
     True.intro⟩

public theorem win_11009_1000200400004 : Winning 29 0x11009 0x1000200400004 :=
  nodePacked 42 1 false
    [(0x7356fbb9dd9ceee2, .force 21 63 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x420000000000110, .force 9 6 (.force 63 21 (.force 46 29 (.force 38 34 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x888004422020000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 26 58 (.fork 21 31 63)))))),
    (0x8000000000200000, .force 9 6 (.force 8 4 (.force 25 59 (.force 41 57 (.force 40 43 (.force 56 24 (.fork 11 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000200400010 : Winning 29 0x11009 0x1000200400010 :=
  nodePacked 63 1 false
    [(0x37f6bbb19990eee2, .force 29 46 (.force 21 42 (.force 17 25 (.force 19 18 (.fork 51 34 35))))),
    (0x48000000440c0104, .force 9 6 (.force 42 21 (.force 46 29 (.force 38 34 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x404420020000, .force 23 43 (.force 21 42 (.force 31 26 (.force 27 19 (.force 15 47 (.force 7 11 (.fork 39 51 55))))))),
    (0x8040802200000, .force 29 46 (.force 2 1 (.force 6 9 (.force 14 10 (.force 13 15 (.force 61 45 (.force 60 62 (.force 20 40 (.fork 28 24 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000200400020 : Winning 29 0x11009 0x1000200400020 :=
  nodePacked 51 1 false
    [(0xfff6fff0ffb0efd6, .force 19 35 (.fork 17 18 34)),
    (0xd000e0000, .force 25 38 (.force 1 2 (.force 8 4 (.force 42 59 (.force 21 63 (.force 41 61 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000200400040 : Winning 29 0x11009 0x1000200400040 :=
  nodePacked 38 1 false
    [(0xfff6ffb0fdb0efb6, .force 51 25 (.force 19 35 (.fork 17 18 34))),
    (0x8000d020e0000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.fork 14 13 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000200400100 : Winning 29 0x11009 0x1000200400100 :=
  nodePacked 63 1 false
    [(0x20407040200062f2, .force 23 43 (.force 21 42 (.force 31 26 (.force 19 27 (.force 51 35 (.fork 17 18 34)))))),
    (0x4000802000000404, .force 9 6 (.force 42 21 (.force 46 29 (.force 38 34 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x1fbe099ddf9e8800, .force 29 46 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 45 (.fork 21 41 42)))))),
    (0x60000200000, .force 23 43 (.force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.force 7 4 (.force 55 39 (.force 51 59 (.force 25 38 (.force 17 34 (.force 46 29 (.fork 19 18 35))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000200400200 : Winning 29 0x11009 0x1000200400200 :=
  nodePacked 51 1 false
    [(0xfff6fff0ffb0edf6, .force 19 35 (.fork 17 18 34)),
    (0xd000e0000, .force 25 38 (.force 1 2 (.force 8 4 (.force 42 59 (.force 21 63 (.force 26 31 (.force 27 24 (.force 15 39 (.fork 10 5 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000200400400 : Winning 29 0x11009 0x1000200400400 :=
  nodePacked 51 1 false
    [(0xfff6fff0ffb0ebf6, .force 19 35 (.fork 17 18 34)),
    (0xd000e0000, .force 25 38 (.force 1 2 (.force 8 4 (.force 42 59 (.force 21 63 (.force 41 61 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000200408000 : Winning 29 0x11009 0x1000200408000 :=
  nodePacked 26 1 false
    [(0x2000000026006, .force 9 6 (.force 8 4 (.force 10 11 (.force 21 31 (.fork 42 58 63))))),
    (0x7bfc7bfd7b9c0990, .force 2 1 (.force 6 9 (.force 10 14 (.force 21 31 (.fork 42 58 63))))),
    (0x400800000000660, .force 2 1 (.force 21 31 (.force 63 42 (.force 29 46 (.force 17 25 (.force 19 18 (.fork 51 34 35))))))),
    (0x8000040080200000, .force 2 1 (.force 6 9 (.force 14 10 (.force 38 50 (.force 51 25 (.force 19 35 (.fork 17 18 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000280000002 : Winning 29 0x11009 0x1000280000002 :=
  nodePacked 63 2 false
    [(0x7774bbbd5ddceee4, .force 29 46 (.force 4 8 (.force 21 42 (.force 38 55 (.fork 25 17 51))))),
    (0x888404022000110, .force 23 43 (.force 21 42 (.force 20 22 (.force 28 24 (.fork 60 40 44))))),
    (0x40000200000, .force 23 43 (.force 8 4 (.force 9 6 (.force 11 10 (.force 7 15 (.force 55 39 (.force 51 59 (.force 17 34 (.fork 19 18 35)))))))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2006400400_800040008000820,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2006400400_8000c0008000020,
     True.intro⟩

public theorem win_11009_1000280000004 : Winning 29 0x11009 0x1000280000004 :=
  nodePacked 51 1 false
    [(0xfff6fff07ff0eff2, .force 19 35 (.fork 17 18 34)),
    (0xd000e0000, .force 25 38 (.force 8 4 (.force 9 6 (.force 42 59 (.force 41 57 (.force 43 40 (.fork 63 21 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000280000010 : Winning 29 0x11009 0x1000280000010 :=
  nodePacked 41 1 false
    [(0xeffeecfd6eaeefe6, .force 60 22 (.force 20 40 (.fork 28 24 44))),
    (0x1000110011500000, .force 1 2 (.force 9 6 (.force 25 57 (.force 21 61 (.force 29 17 (.fork 63 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000280000020 : Winning 29 0x11009 0x1000280000020 :=
  nodePacked 60 1 false
    [(0xeffeeefd6eeeefd6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 9 6 (.force 1 2 (.force 41 22 (.force 25 57 (.force 21 61 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000280000040 : Winning 29 0x11009 0x1000280000040 :=
  nodePacked 60 1 false
    [(0xeffeeefd6eeeefb6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 1 2 (.force 8 4 (.force 41 22 (.force 21 61 (.force 42 63 (.force 25 59 (.force 57 9 (.fork 51 38 54))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000280000100 : Winning 29 0x11009 0x1000280000100 :=
  nodePacked 60 1 false
    [(0xeffeeefd6eeeeef6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 2 1 (.force 6 9 (.force 42 62 (.force 38 54 (.force 46 34 (.fork 63 21 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000280000200 : Winning 29 0x11009 0x1000280000200 :=
  nodePacked 60 1 false
    [(0xeffeeefd6eeeedf6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 1 2 (.force 8 4 (.force 41 22 (.force 21 61 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000280000400 : Winning 29 0x11009 0x1000280000400 :=
  nodePacked 60 1 false
    [(0xeffeeefd6eeeebf6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 8 4 (.force 2 1 (.force 6 9 (.force 42 62 (.force 25 59 (.fork 38 51 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000280008000 : Winning 29 0x11009 0x1000280008000 :=
  nodePacked 63 1 false
    [(0x7776bb9d59dc6ee6, .force 29 46 (.force 4 8 (.force 21 42 (.force 38 55 (.fork 25 17 51))))),
    (0x888404022020110, .force 23 43 (.force 1 2 (.force 21 42 (.force 41 61 (.fork 22 20 60))))),
    (0x200000, .force 29 46 (.force 23 43 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 45 (.force 60 62 (.force 20 40 (.fork 28 24 44))))))))),
    (0x40000000000, .force 29 46 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 45 (.force 41 21 (.fork 60 22 62)))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2006400400_800040000200021,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2006400400_8800040000200020,
     True.intro⟩

public theorem win_11009_1000480000002 : Winning 29 0x11009 0x1000480000002 :=
  nodePacked 60 2 false
    [(0xeffeeefb6eeeeff4, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 9 6 (.force 4 8 (.force 41 22 (.force 25 57 (.force 38 51 (.force 21 55 (.force 29 17 (.fork 63 42 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000480000004 : Winning 29 0x11009 0x1000480000004 :=
  nodePacked 63 1 false
    [(0x3772bbbb5d98eee2, .force 29 46 (.force 4 8 (.force 21 42 (.force 38 55 (.fork 25 17 51))))),
    (0x880000000000110, .force 23 43 (.force 21 42 (.force 22 20 (.force 6 9 (.force 29 46 (.force 38 54 (.fork 25 17 51))))))),
    (0x4000440020420000, .force 23 43 (.force 6 9 (.force 4 8 (.force 7 5 (.force 55 39 (.force 38 21 (.fork 51 25 59))))))),
    (0x2200000, .force 23 43 (.force 29 46 (.force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 13 1 (.force 61 45 (.force 60 62 (.force 20 40 (.fork 28 24 44))))))))))),
    (0x8004000000000, .force 29 46 (.force 42 21 (.force 9 6 (.force 43 23 (.force 41 40 (.force 25 57 (.fork 8 4 59)))))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_4040000040024,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_4040400040020,
     True.intro⟩

public theorem win_11009_1000480000010 : Winning 29 0x11009 0x1000480000010 :=
  nodePacked 60 1 false
    [(0xeffeeefb6eeeefe6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 9 6 (.force 1 2 (.force 41 22 (.force 25 57 (.force 21 61 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000480000020 : Winning 29 0x11009 0x1000480000020 :=
  nodePacked 60 1 false
    [(0xeffeeefb6eeeefd6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 8 4 (.force 2 1 (.force 42 62 (.force 25 59 (.force 38 51 (.fork 6 9 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000480000040 : Winning 29 0x11009 0x1000480000040 :=
  nodePacked 60 1 false
    [(0xeffeeefb6eeeefb6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 1 2 (.force 8 4 (.force 41 22 (.force 21 61 (.force 42 63 (.force 25 59 (.force 29 17 (.force 57 9 (.fork 51 38 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000480000100 : Winning 29 0x11009 0x1000480000100 :=
  nodePacked 60 1 false
    [(0xeffeeefb6eeeeef6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 9 6 (.force 1 2 (.force 41 22 (.force 25 57 (.force 21 61 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000480000200 : Winning 29 0x11009 0x1000480000200 :=
  nodePacked 60 1 false
    [(0xeffeeefb6eeeedf6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 4 8 (.force 2 1 (.force 42 62 (.force 21 63 (.force 38 55 (.force 6 54 (.force 5 7 (.fork 10 14 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000480000400 : Winning 29 0x11009 0x1000480000400 :=
  nodePacked 60 1 false
    [(0xeffeeefb6eeeebf6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 8 4 (.force 2 1 (.force 6 9 (.force 42 62 (.force 25 59 (.fork 38 51 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000480008000 : Winning 29 0x11009 0x1000480008000 :=
  nodePacked 63 1 false
    [(0x7776bb9b59dc6ee6, .force 29 46 (.force 4 8 (.force 21 42 (.force 38 55 (.fork 25 17 51))))),
    (0x888404022020110, .force 2 1 (.force 42 21 (.force 22 62 (.force 43 23 (.fork 41 40 60))))),
    (0x200000, .force 23 43 (.force 29 46 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 45 (.force 60 62 (.force 20 40 (.fork 28 24 44))))))))),
    (0x40000000000, .force 23 43 (.force 6 9 (.force 4 8 (.force 7 5 (.force 55 39 (.force 38 21 (.fork 51 25 59)))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_4040000200021,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_8004040000200020,
     True.intro⟩

public theorem win_11009_1000800200002 : Winning 29 0x11009 0x1000800200002 :=
  nodePacked 41 2 false
    [(0xeffeecf7ee8eeff4, .force 60 22 (.force 20 40 (.fork 28 24 44))),
    (0x110001100000, .force 22 60 (.force 9 6 (.force 25 57 (.force 19 28 (.force 17 18 (.fork 51 34 38)))))),
    (0x1000000010400000, .force 8 4 (.force 9 6 (.force 11 10 (.force 25 57 (.force 59 42 (.force 27 43 (.fork 26 24 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000800200004 : Winning 29 0x11009 0x1000800200004 :=
  nodePacked 60 1 false
    [(0xeffeeef7eeceeff2, .force 20 40 (.fork 28 24 44)),
    (0x10001100000, .force 28 44 (.force 6 9 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x100010000000, .force 9 6 (.force 8 4 (.force 41 22 (.force 25 57 (.force 42 59 (.fork 40 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000800200020 : Winning 29 0x11009 0x1000800200020 :=
  nodePacked 60 1 false
    [(0xefdeeed7eeceefd6, .force 20 40 (.fork 28 24 44)),
    (0x110011100000, .force 8 4 (.force 6 9 (.force 22 41 (.force 38 54 (.force 25 51 (.force 42 59 (.fork 2 1 62)))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_408004000080008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_400004800080008,
     True.intro⟩

public theorem win_11009_1000800200040 : Winning 29 0x11009 0x1000800200040 :=
  nodePacked 60 1 false
    [(0xeffeeef7eeceefb6, .force 20 40 (.fork 28 24 44))]
    [20, 24, 28, 40, 44] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_400004080000088,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_400004080000018,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_400004080000028,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_410004080000008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_420004080000008,
     True.intro⟩

public theorem win_11009_1000800200100 : Winning 29 0x11009 0x1000800200100 :=
  nodePacked 60 1 false
    [(0xeefeeef7eeceeef6, .force 20 40 (.fork 28 24 44)),
    (0x100010001100000, .force 28 44 (.force 6 9 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x100010000000, .force 9 6 (.force 1 2 (.force 13 5 (.force 41 22 (.force 25 57 (.force 37 49 (.force 45 33 (.fork 15 14 30))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000800200200 : Winning 29 0x11009 0x1000800200200 :=
  nodePacked 60 1 false
    [(0xeffeeef7eeceedf6, .force 20 40 (.fork 28 24 44)),
    (0x10000000, .force 20 40 (.force 22 41 (.force 4 8 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))))]
    [20, 24, 40, 44] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_400004000010088,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_400004000010018,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_410004000010008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_420004000010008,
     True.intro⟩

public theorem win_11009_1000800200400 : Winning 29 0x11009 0x1000800200400 :=
  nodePacked 60 1 false
    [(0xeffeeef7eeceebf6, .force 20 40 (.fork 28 24 44)),
    (0x110011100000, .force 8 4 (.force 6 9 (.force 22 41 (.force 38 54 (.force 25 51 (.force 42 59 (.fork 2 1 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000800208000 : Winning 29 0x11009 0x1000800208000 :=
  nodePacked 42 1 false
    [(0x4048000000400006, .force 8 4 (.force 9 6 (.force 25 59 (.force 41 57 (.force 40 43 (.force 56 24 (.fork 11 10 26))))))),
    (0x9b10200000000110, .force 6 9 (.force 2 1 (.force 22 62 (.force 38 54 (.force 34 46 (.fork 51 17 25)))))),
    (0x4a6d9d7b99e6ca0, .force 9 6 (.force 2 1 (.force 22 62 (.force 41 60 (.force 25 57 (.fork 8 4 59)))))),
    (0x240, .force 2 1 (.force 22 62 (.force 8 4 (.force 25 59 (.force 19 28 (.force 17 18 (.fork 51 34 38))))))),
    (0x2000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 22 62 (.force 38 54 (.force 34 46 (.fork 50 18 26))))))),
    (0x2000020040000000, .force 6 9 (.force 8 4 (.force 25 59 (.force 38 51 (.force 22 54 (.fork 2 1 62))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_1042000088000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_1040004088000,
     True.intro⟩

public theorem win_11009_1004080000002 : Winning 29 0x11009 0x1004080000002 :=
  nodePacked 25 2 false
    [(0xeca6fdb30db0edb4, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.force 17 18 (.fork 51 34 35)))))),
    (0x340020000400240, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 19 18 (.fork 51 34 35)))))),
    (0x1018000c700e0000, .force 8 4 (.force 9 6 (.force 41 57 (.force 42 59 (.force 43 40 (.fork 63 21 23))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1004080000004 : Winning 29 0x11009 0x1004080000004 :=
  nodePacked 25 1 false
    [(0xeca6fdb30db0a9b2, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 17 18 34)))))),
    (0x1350020000404640, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 19 18 (.fork 51 34 35)))))),
    (0x8000c700e0000, .force 8 4 (.force 9 6 (.force 41 57 (.force 42 59 (.force 43 40 (.fork 63 21 23))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1004080000010 : Winning 29 0x11009 0x1004080000010 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46))))))),
    (0xffeb1bb7f0eefe0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xc0004c0000900000, .force 1 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.force 19 18 (.fork 22 28 60))))))),
    (0x400000000, .force 2 1 (.force 6 9 (.force 42 63 (.force 22 62 (.force 20 23 (.force 28 24 (.fork 60 40 41))))))),
    (0x20000000000, .force 2 1 (.force 6 9 (.force 42 63 (.force 22 62 (.force 20 23 (.force 28 24 (.fork 60 40 44))))))),
    (0x1000000000000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))))]
    [22] (by decide +kernel)
    ⟨moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211049_1004080400210),
     True.intro⟩

public theorem win_11009_1004080000020 : Winning 29 0x11009 0x1004080000020 :=
  nodePacked 60 1 false
    [(0xeffeeebf6eeeefd6, .force 20 40 (.fork 28 24 44)),
    (0x110011100000, .force 1 2 (.force 8 4 (.force 41 22 (.force 21 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1004080000040 : Winning 29 0x11009 0x1004080000040 :=
  nodePacked 22 1 false
    [(0xeffee0b76eaeefb6, .force 60 41 (.force 20 40 (.fork 28 24 44))),
    (0x10001b0801100000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.force 17 18 (.fork 21 29 63))))))),
    (0x40010000000, .force 1 2 (.force 4 8 (.force 41 60 (.force 21 61 (.force 20 23 (.force 52 36 (.force 37 7 (.force 5 53 (.force 13 9 (.fork 15 10 14))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1004080000100 : Winning 29 0x11009 0x1004080000100 :=
  nodePacked 60 1 false
    [(0xeefeeebf6eeeeef6, .force 20 40 (.fork 28 24 44)),
    (0x10000100000, .force 22 41 (.force 2 1 (.force 6 9 (.force 10 14 (.force 42 62 (.force 26 58 (.force 30 18 (.fork 15 5 45)))))))),
    (0x100100011000000, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1004080000200 : Winning 29 0x11009 0x1004080000200 :=
  nodePacked 60 1 false
    [(0xeffeeebf6eeeedf6, .force 20 40 (.fork 28 24 44)),
    (0x10000100000, .force 22 41 (.force 8 4 (.force 2 1 (.force 42 62 (.force 25 59 (.fork 28 19 44)))))),
    (0x100011000000, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1004080000400 : Winning 29 0x11009 0x1004080000400 :=
  nodePacked 60 1 false
    [(0xeffeeebf6eeeebf6, .force 20 40 (.fork 28 24 44)),
    (0x110011100000, .force 1 2 (.force 8 4 (.force 41 22 (.force 21 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1004080008000 : Winning 29 0x11009 0x1004080008000 :=
  nodePacked 63 1 false
    [(0x2080000008080012, .force 23 43 (.force 21 42 (.force 20 22 (.force 28 24 (.fork 60 40 44))))),
    (0x1000020000600004, .force 23 43 (.force 6 9 (.force 4 8 (.force 7 5 (.force 55 39 (.force 51 59 (.force 17 34 (.fork 19 18 35)))))))),
    (0xf7ef09f73166fe0, .force 2 1 (.force 42 21 (.force 22 62 (.force 43 23 (.fork 41 40 60))))),
    (0x4000090000800000, .force 29 46 (.force 4 8 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 45 (.fork 21 41 42)))))))]
    [26, 37, 42] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_8040000200021,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_8008040000200020,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_9040000200020,
     True.intro⟩

public theorem win_11009_1080000200002 : Winning 29 0x11009 0x1080000200002 :=
  nodePacked 41 2 false
    [(0xeffee4ffee8eeff4, .force 60 22 (.force 20 40 (.fork 28 24 44))),
    (0x1000110011100000, .force 9 6 (.force 25 57 (.force 51 38 (.force 17 34 (.fork 19 18 35))))),
    (0x400000, .force 8 4 (.force 9 6 (.force 11 10 (.force 26 56 (.force 25 57 (.force 38 51 (.force 44 35 (.force 24 27 (.fork 28 20 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1080000200004 : Winning 29 0x11009 0x1080000200004 :=
  nodePacked 25 1 false
    [(0xff72b3b3fdd0efe2, .force 51 38 (.force 17 34 (.fork 19 18 35))),
    (0x8c400c000e0010, .force 9 6 (.force 41 57 (.force 60 22 (.force 20 40 (.fork 28 24 44))))),
    (0x44000000000, .force 4 8 (.force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.force 17 18 (.fork 51 34 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1080000200010 : Winning 29 0x11009 0x1080000200010 :=
  nodePacked 38 1 false
    [(0xfff6f7b3fdd0efe6, .force 51 25 (.force 17 34 (.fork 19 18 35))),
    (0x8000c000e0000, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.fork 20 24 40))))),
    (0x2000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 22 54 (.force 42 62 (.force 34 46 (.fork 50 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1080000200020 : Winning 29 0x11009 0x1080000200020 :=
  nodePacked 60 1 false
    [(0xefdee6dfeeceefd6, .force 28 44 (.fork 20 24 40)),
    (0x100010100000, .force 22 41 (.force 8 4 (.force 6 9 (.force 38 54 (.force 25 51 (.force 42 59 (.fork 2 1 62))))))),
    (0x10001000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51)))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_108004000080008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_100004800080008,
     True.intro⟩

public theorem win_11009_1080000200040 : Winning 29 0x11009 0x1080000200040 :=
  nodePacked 51 1 false
    [(0xfff6f7f3ffd0efb6, .force 17 34 (.fork 19 18 35)),
    (0x400060000, .force 19 35 (.force 25 38 (.force 22 28 (.force 2 1 (.force 42 62 (.fork 8 4 59)))))),
    (0x80000, .force 17 34 (.force 25 38 (.force 1 2 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))),
    (0x800000000, .force 17 34 (.force 19 18 (.force 25 38 (.force 22 28 (.force 2 1 (.force 42 62 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1080000200100 : Winning 29 0x11009 0x1080000200100 :=
  nodePacked 51 1 false
    [(0xfff6f7f3ffd0eef6, .force 17 34 (.fork 19 18 35)),
    (0x400060000, .force 25 38 (.force 19 35 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x800080000, .force 6 9 (.force 2 1 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1080000200200 : Winning 29 0x11009 0x1080000200200 :=
  nodePacked 51 1 false
    [(0xfff6f7f3ffd0edf6, .force 17 34 (.fork 19 18 35)),
    (0x400060000, .force 19 35 (.force 25 38 (.force 28 22 (.force 20 24 (.fork 60 40 44))))),
    (0x800000000, .force 17 34 (.force 19 18 (.force 25 38 (.force 28 22 (.force 20 24 (.fork 60 40 44))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_2000004080000028,
     True.intro⟩

public theorem win_11009_1080000200400 : Winning 29 0x11009 0x1080000200400 :=
  nodePacked 51 1 false
    [(0xfff6f7f3ffd0ebf6, .force 17 34 (.fork 19 18 35)),
    (0xc000e0000, .force 25 38 (.force 2 1 (.force 9 6 (.force 41 57 (.force 22 60 (.force 42 62 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
