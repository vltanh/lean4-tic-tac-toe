module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200041_20010000002 : Winning 30 0x200041 0x20010000002 :=
  nodePacked 38 2 false
    [(0x7777b9bbedddeeac, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 34 46 (.fork 50 18 26)))))),
    (0x8808440402021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20010000020 : Winning 30 0x200041 0x20010000020 :=
  nodePacked 38 1 false
    [(0x7f77b9bbcdddee8e, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x88000022021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x400400000000, .force 22 54 (.force 23 20 (.force 4 55 (.force 12 8 (.force 3 9 (.force 25 51 (.force 29 17 (.fork 63 42 43)))))))),
    (0x40000000000, .force 22 54 (.force 23 20 (.force 4 55 (.force 12 8 (.force 3 9 (.force 25 51 (.force 29 17 (.fork 63 43 46)))))))),
    (0x8000000000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.fork 3 1 9)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20010001000 : Winning 30 0x200041 0x20010001000 :=
  nodePacked 38 1 false
    [(0xef0fed8fef0fef0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000202200000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000022200000000,
     True.intro⟩

public theorem win_200041_20020000002 : Winning 30 0x200041 0x20020000002 :=
  nodePacked 38 2 false
    [(0x7777b9bbddddeeac, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x80000000000010, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8808440402021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20020000020 : Winning 30 0x200041 0x20020000020 :=
  nodePacked 38 1 false
    [(0x7777b9bbddddee8e, .force 4 55 (.force 12 8 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x888000002020110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x1000, .force 22 54 (.force 23 20 (.force 55 4 (.force 39 7 (.force 63 42 (.force 51 59 (.force 15 27 (.force 47 31 (.fork 43 3 35))))))))),
    (0x8000400400000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51))))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20020001000 : Winning 30 0x200041 0x20020001000 :=
  nodePacked 38 1 false
    [(0x7f0fbd8fdf0fef0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x80000000000090, .force 22 54 (.force 42 63 (.force 46 34 (.force 2 62 (.force 3 1 (.force 10 14 (.force 20 23 (.force 60 40 (.force 15 5 (.force 30 45 (.fork 26 18 58))))))))))),
    (0x400000800020, .force 63 42 (.force 55 4 (.force 54 22 (.force 53 52 (.force 48 58 (.force 16 32 (.force 51 59 (.force 49 50 (.fork 57 60 61))))))))),
    (0x70003000500000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000042100000000,
     True.intro⟩

public theorem win_200041_20040000002 : Winning 30 0x200041 0x20040000002 :=
  nodePacked 38 2 false
    [(0xff2ffd0fbf0fff0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x5000b000d000a0, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20040000020 : Winning 30 0x200041 0x20040000020 :=
  nodePacked 38 1 false
    [(0x7777b9bf9dddee8e, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888000022021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))),
    (0x8000400000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20040001000 : Winning 30 0x200041 0x20040001000 :=
  nodePacked 38 1 false
    [(0xff0ffd8fbf0fef0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20080000002 : Winning 30 0x200041 0x20080000002 :=
  nodePacked 38 2 false
    [(0x7f77b0bf5dddeeac, .force 63 42 (.force 4 55 (.force 12 8 (.force 25 51 (.fork 29 17 46))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x80084d0022021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20080000020 : Winning 30 0x200041 0x20080000020 :=
  nodePacked 38 1 false
    [(0x7777b9bf5dddee8e, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888000022021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x440000000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))),
    (0x8000000000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20080001000 : Winning 30 0x200041 0x20080001000 :=
  nodePacked 22 1 false
    [(0xff0ffd8f7707ef0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030089800b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 30 45 (.fork 26 18 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20100000002 : Winning 30 0x200041 0x20100000002 :=
  nodePacked 38 2 false
    [(0x7777b9bafdddeeac, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8808440402021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20100000020 : Winning 30 0x200041 0x20100000020 :=
  nodePacked 38 1 false
    [(0x7f77b9baddddee8e, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x88000022021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x440400000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))),
    (0x8000000000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.fork 3 1 9)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20100001000 : Winning 30 0x200041 0x20100001000 :=
  nodePacked 22 1 false
    [(0xff0ffd8eff0fef0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 30 45 (.fork 26 18 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20200000002 : Winning 30 0x200041 0x20200000002 :=
  nodePacked 17 2 false
    [(0x77f7c990ddddeeac, .force 25 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x100902000110, .force 34 51 (.force 42 63 (.force 38 46 (.force 22 54 (.force 2 62 (.force 14 10 (.fork 50 18 26))))))),
    (0x1000, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.force 23 20 (.force 25 29 (.force 19 28 (.fork 3 35 43))))))))),
    (0x20000000, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.force 23 20 (.force 25 12 (.force 19 28 (.fork 3 35 43))))))))),
    (0x4400000000, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 3 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))))),
    (0x800040000000000, .force 51 34 (.force 25 29 (.force 38 12 (.force 22 54 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))))),
    (0x8000000000000, .force 29 25 (.force 63 42 (.force 12 46 (.force 9 3 (.force 8 4 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))))),
    (0x8000000000000000, .force 51 34 (.force 25 29 (.force 12 38 (.force 4 8 (.force 5 7 (.force 37 53 (.force 3 9 (.force 13 49 (.fork 15 10 14)))))))))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_210081_1000000010101000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_210081_1000100010100000,
     True.intro⟩

public theorem win_200041_20200000020 : Winning 30 0x200041 0x20200000020 :=
  nodePacked 12 1 false
    [(0x77779999fdddee8e, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x880000000000110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 23 20 (.fork 3 9 43))))))),
    (0x8000400400020000, .force 4 8 (.force 38 55 (.force 22 54 (.force 20 23 (.force 60 40 (.force 28 44 (.fork 25 19 51))))))),
    (0x8004002000000, .force 8 4 (.force 9 3 (.force 10 11 (.force 14 2 (.force 15 13 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 22 54 (.force 20 23 (.force 28 19 (.fork 60 40 44)))))))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_7000000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_d000000020,
     True.intro⟩

public theorem win_200041_20200001000 : Winning 30 0x200041 0x20200001000 :=
  nodePacked 22 1 false
    [(0xff0fdd8dff0fef0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00010009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 3 1 (.force 10 14 (.force 15 5 (.force 7 11 (.force 37 52 (.fork 26 48 58))))))))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000002010001000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000102010000000,
     True.intro⟩

public theorem win_200041_20400000002 : Winning 30 0x200041 0x20400000002 :=
  nodePacked 38 2 false
    [(0xff2ffd0bff0fff0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x80000000000010, .force 22 54 (.force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 30 45 (.fork 26 18 58))))))))),
    (0x5000b000d000a0, .force 63 42 (.force 4 55 (.force 12 8 (.force 25 51 (.fork 29 17 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20400000020 : Winning 30 0x200041 0x20400000020 :=
  nodePacked 38 1 false
    [(0x7777b9bbddddee8e, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80000000000010, .force 22 54 (.force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 3 1 (.force 14 10 (.force 12 9 (.force 13 15 (.force 28 44 (.fork 25 19 51))))))))))),
    (0x100, .force 22 54 (.force 23 20 (.force 55 4 (.force 7 39 (.force 63 42 (.force 51 59 (.force 25 12 (.force 19 28 (.fork 3 35 43))))))))),
    (0x1000, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.force 60 40 (.force 48 56 (.force 32 16 (.force 42 63 (.fork 37 7 47))))))))),
    (0x440020020000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))),
    (0x8808000002000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20400001000 : Winning 30 0x200041 0x20400001000 :=
  nodePacked 22 1 false
    [(0xff0ffd8bff0fef0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x900070009000b0, .force 42 63 (.force 2 62 (.force 3 1 (.force 10 14 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))),
    (0x60000000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 30 45 (.fork 26 18 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20800000002 : Winning 30 0x200041 0x20800000002 :=
  nodePacked 38 2 false
    [(0x7777b9b3fdddeeac, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 2 62 (.force 34 46 (.force 14 10 (.fork 50 18 26)))))),
    (0x8808440402021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20800000020 : Winning 30 0x200041 0x20800000020 :=
  nodePacked 38 1 false
    [(0x7777b9b3fdddee8e, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x888000002021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8000400400000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51))))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 3 9 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20800001000 : Winning 30 0x200041 0x20800001000 :=
  nodePacked 38 1 false
    [(0xff0ffd87ff0fef0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_21000000002 : Winning 30 0x200041 0x21000000002 :=
  nodePacked 12 2 false
    [(0x7777b9abfdddeeac, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 3 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))),
    (0x8888444402020000, .force 8 4 (.force 9 3 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_21000000020 : Winning 30 0x200041 0x21000000020 :=
  nodePacked 38 1 false
    [(0x7f77b9abddddee8e, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x88000022021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x440400000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))),
    (0x8000000000000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.fork 3 1 9))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_21000001000 : Winning 30 0x200041 0x21000001000 :=
  nodePacked 38 1 false
    [(0xabab9abda9ba3ba, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x7144400420444804, .force 4 55 (.force 5 7 (.force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))))),
    (0x400000004000400, .force 22 54 (.force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.force 25 29 (.force 19 28 (.force 3 35 (.fork 23 20 43))))))))),
    (0x8000040000000000, .force 22 54 (.force 23 20 (.force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))))))))]
    [24, 48] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1002002000002000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000002002002000,
     True.intro⟩

public theorem win_200041_22000000002 : Winning 30 0x200041 0x22000000002 :=
  nodePacked 17 2 false
    [(0x77775098ddddefac, .force 25 29 (.force 51 34 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0x890102000010, .force 34 51 (.force 42 63 (.force 38 46 (.force 22 54 (.force 2 62 (.force 50 18 (.fork 14 10 26))))))),
    (0x1000, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.force 23 20 (.force 25 29 (.force 19 28 (.fork 3 35 43))))))))),
    (0x20000000, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.force 23 20 (.force 25 12 (.force 19 28 (.fork 3 35 43))))))))),
    (0x4400000000, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 3 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))))),
    (0x880040000000000, .force 51 34 (.force 25 29 (.force 38 12 (.force 22 54 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))))),
    (0x8000000000000, .force 29 25 (.force 63 42 (.force 12 46 (.force 9 3 (.force 8 4 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))))),
    (0x8000000000000000, .force 51 34 (.force 25 29 (.force 12 38 (.force 9 3 (.force 8 4 (.force 10 11 (.force 15 5 (.fork 14 2 13))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_210081_1000000010101000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_210081_1000100000101000,
     True.intro⟩

public theorem win_200041_22000000020 : Winning 30 0x200041 0x22000000020 :=
  nodePacked 12 1 false
    [(0x7777999dddddee8e, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80000000000110, .force 3 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))),
    (0x400022020000, .force 42 63 (.force 4 8 (.force 38 55 (.force 22 54 (.force 2 62 (.fork 3 1 9)))))),
    (0x4000000000, .force 8 4 (.force 9 3 (.force 10 11 (.force 42 63 (.force 25 59 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 24 27 36))))))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 22 54 (.force 20 23 (.force 28 19 (.fork 60 40 44))))))),
    (0x808000000000000, .force 4 8 (.force 3 9 (.force 1 2 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))),
    (0x8000000000000000, .force 4 8 (.force 38 55 (.force 22 54 (.force 20 23 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_7000000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_e000000020,
     True.intro⟩

public theorem win_200041_22000001000 : Winning 30 0x200041 0x22000001000 :=
  nodePacked 22 1 false
    [(0xeba9999db9b23ba, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x5005400024044404, .force 23 20 (.force 38 54 (.force 55 4 (.force 39 7 (.force 63 42 (.force 51 59 (.force 15 27 (.force 47 31 (.fork 43 3 35))))))))),
    (0x2100004400000800, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 26 58 (.fork 30 18 45)))))))),
    (0x8000, .force 38 54 (.force 42 63 (.force 2 62 (.force 4 55 (.force 3 1 (.force 20 23 (.force 52 36 (.force 60 40 (.force 48 56 (.force 33 18 (.force 32 16 (.fork 34 35 46)))))))))))),
    (0x8000040000000000, .force 23 20 (.force 38 54 (.force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))))),
    (0x40000000000000, .force 23 20 (.force 42 63 (.force 2 62 (.force 3 1 (.force 10 14 (.force 15 5 (.force 7 11 (.force 39 55 (.force 51 27 (.force 17 34 (.force 19 35 (.fork 25 28 29))))))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000002010001000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000102000001000,
     True.intro⟩

public theorem win_200041_24000000002 : Winning 30 0x200041 0x24000000002 :=
  nodePacked 26 2 false
    [(0x7bfe69967bde7b9c, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x8020, .force 31 16 (.force 42 63 (.force 10 58 (.force 2 14 (.force 22 62 (.force 23 20 (.force 19 27 (.force 30 18 (.fork 28 25 29))))))))),
    (0x40000000400, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 4 7 (.force 12 8 (.force 24 36 (.force 28 20 (.force 25 27 (.force 17 29 (.fork 19 18 22))))))))))),
    (0x802180010000, .force 42 63 (.force 10 58 (.force 15 5 (.force 14 2 (.force 12 13 (.force 9 3 (.fork 8 4 11))))))),
    (0x401000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 2 (.force 12 13 (.force 9 3 (.fork 8 4 11)))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 2 (.force 12 13 (.force 9 3 (.fork 8 4 11))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_288001_1048000000100000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_288001_1208000000100000,
     True.intro⟩

public theorem win_200041_24000001000 : Winning 30 0x200041 0x24000001000 :=
  nodePacked 5 1 false
    [(0x7bd6698778de6b9e, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8400, .force 37 53 (.force 42 63 (.force 7 4 (.force 22 52 (.force 2 62 (.force 1 3 (.force 13 9 (.force 25 49 (.force 29 17 (.force 28 19 (.force 32 47 (.force 31 30 (.fork 16 26 48))))))))))))),
    (0x5010000, .force 7 4 (.force 10 15 (.force 37 53 (.force 22 52 (.force 42 63 (.fork 2 14 62)))))),
    (0x401801080000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 2 1 (.force 42 63 (.force 22 62 (.fork 37 52 53))))))),
    (0x20002000000000, .force 42 63 (.force 15 10 (.force 7 4 (.force 3 11 (.force 2 1 (.force 22 62 (.force 23 20 (.force 39 55 (.force 51 27 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))))))))))),
    (0x40000000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))),
    (0x8000000000000000, .force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 15 10 (.force 3 11 (.force 30 45 (.fork 26 18 48)))))))))]
    [25, 35, 44, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_24002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_24800001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_124000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_8024000001000,
     True.intro⟩

public theorem win_200041_28000000002 : Winning 30 0x200041 0x28000000002 :=
  nodePacked 38 2 false
    [(0x7777f03bddddefac, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 34 46 (.fork 50 18 26)))))),
    (0x88080d0422021000, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_28000000020 : Winning 30 0x200041 0x28000000020 :=
  nodePacked 38 1 false
    [(0x7777f03bddddef8e, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x888090022021010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40400000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))),
    (0x8000000000000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.fork 3 1 9))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_28000001000 : Winning 30 0x200041 0x28000001000 :=
  nodePacked 22 1 false
    [(0xff0ffd0fff0fef0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 30 45 (.fork 26 18 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_30000000002 : Winning 30 0x200041 0x30000000002 :=
  nodePacked 4 2 false
    [(0x7677b8bbfcddeeac, .force 42 63 (.force 12 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))),
    (0x8908400403021100, .force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))),
    (0x80004000000000, .force 42 63 (.force 5 7 (.force 15 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200051_70000000002,
     True.intro⟩

public theorem win_200041_30000000020 : Winning 30 0x200041 0x30000000020 :=
  nodePacked 38 1 false
    [(0x7f77b8bbddddee8e, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x88000022021110, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x400000000, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x400000000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 63 (.force 2 62 (.fork 3 1 9)))))))),
    (0x8000000000000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.fork 3 1 9))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_b000000000000010,
     True.intro⟩

public theorem win_200041_30000001000 : Winning 30 0x200041 0x30000001000 :=
  nodePacked 38 1 false
    [(0xff0ff08fff0fef0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00830009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_b000002000000000,
     True.intro⟩

public theorem win_200041_40002000002 : Winning 30 0x200041 0x40002000002 :=
  nodePacked 38 2 false
    [(0xf72ffb0ffd0ffe0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x80000000000010, .force 22 54 (.force 20 23 (.force 60 40 (.force 41 3 (.force 44 35 (.force 28 12 (.force 16 24 (.force 48 32 (.force 26 31 (.fork 56 11 52)))))))))),
    (0x1000b0000000a0, .force 22 54 (.force 20 23 (.force 60 40 (.force 41 3 (.force 44 35 (.force 12 28 (.fork 4 8 55))))))),
    (0x500000, .force 4 55 (.force 5 7 (.force 37 53 (.force 15 10 (.force 26 48 (.force 14 50 (.fork 12 8 13))))))),
    (0x800000, .force 22 54 (.force 4 55 (.force 7 5 (.force 52 37 (.force 20 36 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))))),
    (0x40000000000000, .force 4 55 (.force 5 7 (.force 8 12 (.force 10 15 (.force 14 2 (.force 26 50 (.force 16 31 (.force 32 48 (.force 11 9 (.force 41 56 (.force 44 35 (.force 36 40 (.fork 37 39 53)))))))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_8021000000100000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_8401000000100000,
     True.intro⟩

public theorem win_200041_40002000020 : Winning 30 0x200041 0x40002000020 :=
  nodePacked 22 1 false
    [(0x6737e0b7ed07ee86, .force 20 23 (.force 38 54 (.force 60 40 (.force 41 3 (.force 44 35 (.force 12 28 (.fork 4 8 55))))))),
    (0x80000000000010, .force 20 23 (.force 38 54 (.force 60 40 (.force 41 3 (.force 44 35 (.force 28 12 (.force 16 24 (.force 26 31 (.force 56 11 (.fork 48 32 52)))))))))),
    (0x8000010081000, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.force 60 40 (.force 48 56 (.force 32 16 (.force 41 3 (.force 35 44 (.force 33 34 (.fork 37 7 45))))))))))),
    (0x800000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.force 60 40 (.force 56 48 (.force 41 3 (.force 26 11 (.force 16 31 (.force 28 24 (.fork 12 8 44)))))))))))]
    [3, 8, 20, 23, 38, 40, 41, 43, 44, 54, 59, 60, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8001000000400010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8021000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8001000000000012,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8001000000000014,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8001000000008010,
     moveForcesPacked 38 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 4 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_104650001_10520c0020000))),
     moveForcesPacked 38 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208089_9001000000000810),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_c001000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8001200000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8001000000000810,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8401000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8001020000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8001040000000010,
     True.intro⟩

public theorem win_200041_60000000002 : Winning 30 0x200041 0x60000000002 :=
  nodePacked 4 2 false
    [(0xff2f508cff0fdd0c, .force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0xa033000022a0, .force 12 8 (.force 38 55 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))),
    (0xd0000000d00000, .force 5 7 (.force 12 8 (.force 15 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.force 26 48 (.force 16 31 (.force 27 24 (.fork 51 34 38))))))))))),
    (0x4000000000, .force 5 7 (.force 12 8 (.force 15 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.force 26 48 (.force 16 31 (.force 27 24 (.fork 51 34 39)))))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200051_70000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200051_e0000000002,
     True.intro⟩

public theorem win_200041_60000000020 : Winning 30 0x200041 0x60000000020 :=
  nodePacked 38 1 false
    [(0x6507e0b7ed07ee86, .force 22 54 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))),
    (0x100800000008, .force 22 54 (.force 23 20 (.force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))))),
    (0x1270000010980000, .force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 3 9 (.force 1 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.fork 26 27 31)))))))))))]
    [4, 8, 12, 22, 25, 40, 43, 51, 55, 59, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000000000000030,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9020000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000002000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000000000000018,
     moveForcesPacked 22 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208089_9001000000000810),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_b000000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_d000000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000000004000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000000000000410,
     moveForcesPacked 22 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_20808b_9400000000000814)),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000040000000010,
     True.intro⟩

public theorem win_200041_60000001000 : Winning 30 0x200041 0x60000001000 :=
  nodePacked 38 1 false
    [(0xff2f508cff0fef0e, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x800300500000, .force 4 55 (.force 5 7 (.force 37 53 (.force 39 36 (.force 15 10 (.force 51 27 (.force 17 34 (.force 25 29 (.force 49 13 (.fork 48 26 50)))))))))),
    (0x203000000000, .force 22 54 (.force 23 20 (.force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))))),
    (0x10000000000000, .force 4 55 (.force 5 7 (.force 54 22 (.force 37 53 (.force 39 36 (.force 15 10 (.force 51 27 (.force 17 34 (.force 25 29 (.force 49 13 (.fork 48 26 50)))))))))))]
    [4, 5, 7, 23, 40, 43, 54, 55] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000002000000020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000002000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000002000000040,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000002000000004,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_b000002000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_d000002000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000002000000800,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000002000000400,
     True.intro⟩

public theorem win_200041_80002000002 : Winning 30 0x200041 0x80002000002 :=
  nodePacked 22 2 false
    [(0xff0df78ffd0fdd0c, .force 38 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36))))),
    (0xb20030001022b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x800000, .force 38 54 (.force 4 55 (.force 7 5 (.force 52 37 (.force 20 36 (.force 12 8 (.force 60 40 (.fork 3 9 41)))))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_80002000020 : Winning 30 0x200041 0x80002000020 :=
  nodePacked 12 1 false
    [(0x4208000000000206, .force 4 8 (.force 38 55 (.force 22 54 (.force 20 23 (.force 60 40 (.force 44 28 (.fork 41 3 35))))))),
    (0x20000000008, .force 4 8 (.force 38 55 (.force 22 54 (.force 23 20 (.force 42 63 (.force 2 62 (.force 14 10 (.force 34 46 (.fork 50 18 26))))))))),
    (0x110, .force 3 9 (.force 1 2 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))))),
    (0xd37f5bffd9fec80, .force 3 9 (.force 1 2 (.force 41 61 (.force 22 60 (.force 38 54 (.fork 4 8 55)))))),
    (0x400000, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 3 9 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))))),
    (0x80c0004000000000, .force 4 8 (.force 3 9 (.force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))),
    (0x3000000000000000, .force 4 8 (.force 42 63 (.force 3 9 (.force 38 55 (.force 22 54 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_a0000000002 : Winning 30 0x200041 0xa0000000002 :=
  nodePacked 4 2 false
    [(0x7777b1bbfd5deea4, .force 42 63 (.force 12 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))),
    (0x8808400402021108, .force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x80004000800000, .force 5 7 (.force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200051_e0000000002,
     True.intro⟩

public theorem win_200041_a0000000020 : Winning 30 0x200041 0xa0000000020 :=
  nodePacked 38 1 false
    [(0x7777b0bfddddee8e, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888010022021110, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x400000000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 63 (.force 2 62 (.fork 3 1 9)))))))),
    (0x8000000000000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.fork 3 1 9))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_d000000000000010,
     True.intro⟩

public theorem win_200041_a0000001000 : Winning 30 0x200041 0xa0000001000 :=
  nodePacked 5 1 false
    [(0x7bde70cf7ade6b9e, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400, .force 7 4 (.force 37 53 (.force 22 52 (.force 42 63 (.force 2 62 (.force 3 1 (.force 15 11 (.force 32 47 (.fork 48 16 26))))))))),
    (0x8000, .force 4 7 (.force 38 55 (.force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))))),
    (0x21802000010000, .force 4 7 (.force 10 15 (.force 14 2 (.force 38 55 (.force 26 50 (.fork 42 58 63)))))),
    (0x400011081000000, .force 42 63 (.force 15 10 (.force 37 53 (.force 48 26 (.fork 32 16 47))))),
    (0x4000000, .force 7 4 (.force 10 15 (.force 37 53 (.force 22 52 (.force 42 63 (.fork 2 14 62)))))),
    (0x8000000000000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 2 1 (.force 37 53 (.force 22 52 (.force 42 62 (.force 32 47 (.fork 48 16 26)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_e0000001000,
     True.intro⟩

public theorem win_200041_100002000002 : Winning 30 0x200041 0x100002000002 :=
  nodePacked 22 2 false
    [(0xff0fef8ffd0fdd0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009022b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_100002000020 : Winning 30 0x200041 0x100002000020 :=
  nodePacked 3 1 false
    [(0x7000000000000006, .force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))),
    (0xfffe0fffd8fff90, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000090000100000, .force 1 2 (.force 12 9 (.force 4 8 (.force 41 61 (.force 38 55 (.fork 22 54 60)))))),
    (0x20000400000, .force 2 1 (.force 9 12 (.force 10 14 (.force 11 8 (.force 15 7 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))))))),
    (0x40000000000, .force 1 2 (.force 12 9 (.force 41 61 (.force 22 60 (.force 20 23 (.force 38 54 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_120000000002 : Winning 30 0x200041 0x120000000002 :=
  nodePacked 38 2 false
    [(0x7d77a9bbfdddecac, .force 4 55 (.force 12 8 (.force 51 25 (.force 42 63 (.fork 34 17 46))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8208440402021300, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_120000000020 : Winning 30 0x200041 0x120000000020 :=
  nodePacked 38 1 false
    [(0x7777a9bfddddee8e, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888000022021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x440000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.force 24 16 (.fork 36 48 52)))))))),
    (0x8000000000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.fork 3 1 9)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_120000001000 : Winning 30 0x200041 0x120000001000 :=
  nodePacked 38 1 false
    [(0xef0fed8fef0fef0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [28, 60] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000202200000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000222000000000,
     True.intro⟩

public theorem win_200041_200002000002 : Winning 30 0x200041 0x200002000002 :=
  nodePacked 22 2 false
    [(0xff2fdf0ffd0fff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_200002000020 : Winning 30 0x200041 0x200002000020 :=
  nodePacked 22 1 false
    [(0x4000040000000006, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000020000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x2fffd0fffd0fff90, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x1000090000900000, .force 42 63 (.force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_220000000002 : Winning 30 0x200041 0x220000000002 :=
  nodePacked 17 2 false
    [(0x57f7c991ddddceac, .force 25 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x802002110, .force 34 51 (.force 42 63 (.force 38 46 (.force 22 54 (.force 2 62 (.force 50 18 (.fork 14 10 26))))))),
    (0x1000, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.force 23 20 (.force 25 29 (.force 19 28 (.fork 3 35 43))))))))),
    (0x20000000, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.force 23 20 (.force 25 12 (.force 19 28 (.fork 3 35 43))))))))),
    (0x104400000000, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 3 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))))),
    (0x800040000000000, .force 51 34 (.force 25 29 (.force 38 12 (.force 22 54 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))))),
    (0x2008000000000000, .force 29 25 (.force 63 42 (.force 12 46 (.force 9 3 (.force 8 4 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))))),
    (0x8000000000000000, .force 51 34 (.force 25 29 (.force 12 38 (.force 4 8 (.force 5 7 (.force 37 53 (.force 3 9 (.force 13 49 (.fork 15 10 14)))))))))]
    [33, 37] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_210081_1000100010100000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_210081_1000100000101000,
     True.intro⟩

public theorem win_200041_220000000020 : Winning 30 0x200041 0x220000000020 :=
  nodePacked 12 1 false
    [(0x7777999dddddee8e, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x880000000000110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 23 20 (.fork 3 9 43))))))),
    (0x440020020000, .force 4 8 (.force 38 55 (.force 25 51 (.force 22 54 (.force 20 23 (.force 28 19 (.fork 60 40 44))))))),
    (0x8004002000000, .force 8 4 (.force 9 3 (.force 10 11 (.force 14 2 (.force 15 13 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))))))),
    (0x8000000000000000, .force 4 8 (.force 38 55 (.force 22 54 (.force 20 23 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))]
    [33, 37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_d000000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_e000000020,
     True.intro⟩

public theorem win_200041_220000001000 : Winning 30 0x200041 0x220000001000 :=
  nodePacked 22 1 false
    [(0xff0fdd8dff0fef0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00010009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 3 1 (.force 10 14 (.force 15 5 (.force 7 11 (.force 37 52 (.fork 26 48 58))))))))]
    [33, 37] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000102010000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000102000001000,
     True.intro⟩

public theorem win_200041_400002000002 : Winning 30 0x200041 0x400002000002 :=
  nodePacked 38 2 false
    [(0xff2fbf0ffd0fff0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x800000000000b0, .force 22 54 (.force 20 23 (.force 60 40 (.force 63 42 (.force 41 3 (.force 44 35 (.force 28 12 (.force 16 24 (.force 48 32 (.force 26 31 (.fork 56 11 52))))))))))),
    (0x50003000500000, .force 4 55 (.force 42 63 (.force 5 7 (.force 10 15 (.force 14 2 (.fork 26 50 58)))))),
    (0x800000, .force 22 54 (.force 4 55 (.force 7 5 (.force 52 37 (.force 20 36 (.force 12 8 (.force 60 40 (.fork 3 9 41)))))))),
    (0x8000000000, .force 22 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_400002000020 : Winning 30 0x200041 0x400002000020 :=
  nodePacked 22 1 false
    [(0x4000040000002202, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0xfffb0fffd0fdd94, .force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.fork 63 42 62))))),
    (0x8000020000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x3000090000900000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 42 63 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_420000000002 : Winning 30 0x200041 0x420000000002 :=
  nodePacked 38 2 false
    [(0xff2fbd0fff0fff0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.force 34 18 (.force 51 17 (.force 12 25 (.force 15 13 (.force 27 39 (.force 19 31 (.fork 3 9 35))))))))))))),
    (0x5000b000d000a0, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_420000000020 : Winning 30 0x200041 0x420000000020 :=
  nodePacked 38 1 false
    [(0x7777b0bbddddef8e, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 3 1 (.force 50 26 (.force 34 18 (.force 51 17 (.fork 12 9 25))))))))),
    (0x1000, .force 22 54 (.force 23 20 (.force 55 4 (.force 39 7 (.force 63 42 (.force 51 59 (.force 15 27 (.force 47 31 (.fork 43 3 35))))))))),
    (0x808010420020000, .force 22 54 (.force 23 20 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 63 42 43)))))),
    (0x2000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 42 63 (.force 2 62 (.fork 3 1 9))))))),
    (0xc0000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))),
    (0x8000000000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_420000001000 : Winning 30 0x200041 0x420000001000 :=
  nodePacked 38 1 false
    [(0x7f0fbd8fdf0fef0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x208000a0, .force 63 42 (.force 55 4 (.force 54 22 (.force 51 59 (.force 60 57 (.force 62 61 (.force 58 50 (.fork 53 48 52)))))))),
    (0x70003000500000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [4, 55, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000802000000020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000802000000400,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000842000000000,
     True.intro⟩

public theorem win_200041_800002000002 : Winning 30 0x200041 0x800002000002 :=
  nodePacked 38 2 false
    [(0xff2f7f0ffd0fff0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
