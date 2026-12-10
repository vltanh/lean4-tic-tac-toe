module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200208_80c00000 : Winning 30 0x200208 0x80c00000 :=
  nodePacked 41 0 false
    [(0xddedfddd5515dd55, .force 1 61 (.force 13 5 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x20000000000020a2, .force 25 57 (.force 29 17 (.force 12 6 (.force 63 46 (.force 0 42 (.force 4 8 (.fork 38 51 55))))))),
    (0x212002222020000, .force 12 6 (.force 1 61 (.force 0 2 (.force 8 4 (.force 10 11 (.fork 5 13 15))))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8000000088800000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8000000088080000,
     True.intro⟩

public theorem win_200208_100c00000 : Winning 30 0x200208 0x100c00000 :=
  nodePacked 0 1 false
    [(0x26, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0xfffffffeff1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0xddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_200c00000 : Winning 30 0x200208 0x200c00000 :=
  nodePacked 25 0 false
    [(0x1, .force 41 57 (.force 61 1 (.force 12 6 (.force 38 51 (.force 55 4 (.force 44 35 (.force 60 28 (.force 63 62 (.fork 29 17 46))))))))),
    (0x42000000000002, .force 12 6 (.force 38 51 (.force 4 55 (.force 0 8 (.force 63 42 (.fork 29 17 46)))))),
    (0x7735bbb9dd1decb4, .force 29 17 (.force 12 6 (.force 63 46 (.force 42 0 (.force 59 8 (.fork 51 38 55)))))),
    (0x4000001040, .force 41 57 (.force 1 61 (.force 5 13 (.force 0 2 (.force 42 63 (.force 8 59 (.fork 10 11 15))))))),
    (0x888000400000100, .force 29 17 (.force 41 57 (.force 1 61 (.force 12 6 (.force 63 46 (.fork 0 2 42)))))),
    (0x8000400020020000, .force 41 57 (.force 1 61 (.force 0 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x40000000000, .force 41 57 (.force 12 6 (.force 38 51 (.force 1 61 (.force 4 55 (.fork 0 2 8))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_400c00000 : Winning 30 0x200208 0x400c00000 :=
  nodePacked 25 0 false
    [(0xddddfdd9dd1dddd5, .force 41 57 (.force 1 61 (.force 17 29 (.force 13 5 (.fork 49 33 37))))),
    (0x2222022200002022, .force 29 17 (.force 12 6 (.force 63 46 (.force 0 42 (.force 38 51 (.fork 4 8 55)))))),
    (0x20020000, .force 41 57 (.force 1 61 (.force 0 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_800c00000 : Winning 30 0x200208 0x800c00000 :=
  nodePacked 0 1 false
    [(0x26, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0xfffffff7ff1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0xddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_1000c00000 : Winning 30 0x200208 0x1000c00000 :=
  nodePacked 0 1 false
    [(0x26, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))),
    (0xfffeffeffe1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x100000100ddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_2000c00000 : Winning 30 0x200208 0x2000c00000 :=
  nodePacked 41 0 false
    [(0x101, .force 25 57 (.force 61 1 (.force 29 17 (.force 45 13 (.force 12 6 (.force 63 46 (.force 60 62 (.force 44 28 (.fork 38 35 51))))))))),
    (0x2000000000000006, .force 25 57 (.force 29 17 (.force 12 6 (.force 63 46 (.force 42 0 (.force 59 8 (.fork 51 38 55))))))),
    (0x40004000001050, .force 25 57 (.force 1 61 (.force 5 13 (.force 0 2 (.force 42 63 (.force 8 59 (.fork 10 11 15))))))),
    (0x4527fd1ffd1fec20, .force 12 6 (.force 25 57 (.force 38 51 (.force 4 55 (.force 0 8 (.fork 1 2 61)))))),
    (0x9a88008002000000, .force 1 61 (.force 0 2 (.force 12 6 (.force 8 4 (.force 10 11 (.fork 5 13 15))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_80000000a0001000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8000400080001000,
     True.intro⟩

public theorem win_200208_4000c00000 : Winning 30 0x200208 0x4000c00000 :=
  nodePacked 1 0 false
    [(0xdd9dfd9ddd1ddd95, .force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))),
    (0x2020, .force 0 2 (.force 42 63 (.force 41 61 (.force 25 57 (.force 8 59 (.fork 12 4 6)))))),
    (0x2222022222020000, .force 0 2 (.force 5 13 (.force 15 10 (.force 7 11 (.fork 6 4 12))))),
    (0x40000000000000, .force 6 12 (.force 5 13 (.force 7 4 (.force 15 11 (.fork 0 2 10)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20020a_4000c00040,
     True.intro⟩

public theorem win_200208_8000c00000 : Winning 30 0x200208 0x8000c00000 :=
  nodePacked 25 0 false
    [(0xdd5dfd5ddd1ddd55, .force 41 57 (.force 1 61 (.force 17 29 (.force 13 5 (.fork 49 33 37))))),
    (0x2222022200002022, .force 12 6 (.force 29 17 (.force 63 46 (.force 42 0 (.force 59 8 (.fork 51 38 55)))))),
    (0x20020000, .force 41 57 (.force 1 61 (.force 0 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [7, 55] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_20800a_80000000b0000000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_20800a_80000000d0000000,
     True.intro⟩

public theorem win_200208_10000c00000 : Winning 30 0x200208 0x10000c00000 :=
  nodePacked 0 1 false
    [(0x26, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0xfffffeffff1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0xddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_20000c00000 : Winning 30 0x200208 0x20000c00000 :=
  nodePacked 0 1 false
    [(0xcc26, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0xfffffdffff1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x11c0, .force 1 2 (.force 42 63 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_40000c00000 : Winning 30 0x200208 0x40000c00000 :=
  nodePacked 41 0 false
    [(0x9dddf9dddd1dddd1, .force 25 57 (.force 1 61 (.force 17 29 (.force 13 5 (.fork 49 33 37))))),
    (0x2000000000000002, .force 25 57 (.force 12 6 (.force 38 51 (.force 4 55 (.force 8 0 (.force 11 10 (.force 26 56 (.force 14 50 (.fork 15 7 13))))))))),
    (0x22002220022020, .force 12 6 (.force 25 57 (.force 38 51 (.force 4 55 (.force 0 8 (.fork 1 2 61)))))),
    (0x200000002000000, .force 6 12 (.force 1 61 (.force 5 13 (.force 7 4 (.force 15 11 (.fork 0 2 10))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8021000080000000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8401000080000000,
     True.intro⟩

public theorem win_200208_80000c00000 : Winning 30 0x200208 0x80000c00000 :=
  nodePacked 0 1 false
    [(0x26, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0xfffff7ffff1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0xddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_100000c00000 : Winning 30 0x200208 0x100000c00000 :=
  nodePacked 0 1 false
    [(0x26, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0xefffefffef1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x100000001000ddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_200000c00000 : Winning 30 0x200208 0x200000c00000 :=
  nodePacked 0 1 false
    [(0x26, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0xffffdfffff1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0xddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_400000c00000 : Winning 30 0x200208 0x400000c00000 :=
  nodePacked 41 0 false
    [(0xddedbddddd1ddd55, .force 1 61 (.force 13 5 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2000000020002022, .force 25 57 (.force 12 6 (.force 38 51 (.force 44 35 (.force 60 28 (.force 4 55 (.force 0 8 (.force 40 20 (.fork 42 43 63))))))))),
    (0x212002202020080, .force 1 61 (.force 0 2 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 12 4 6))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_800000c00000 : Winning 30 0x200208 0x800000c00000 :=
  nodePacked 0 1 false
    [(0x26, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0xffff7fffff1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0xddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_1000000c00000 : Winning 30 0x200208 0x1000000c00000 :=
  nodePacked 0 1 false
    [(0x26, .force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))),
    (0xfffeffeffe1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x100100ddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_2000000c00000 : Winning 30 0x200208 0x2000000c00000 :=
  nodePacked 0 1 false
    [(0x20000cc26, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))),
    (0xfffdfffdff1d2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x211c0, .force 42 63 (.force 1 2 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_4000000c00000 : Winning 30 0x200208 0x4000000c00000 :=
  nodePacked 0 1 false
    [(0x26, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))),
    (0xfffbffbffb1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x400400ddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_8000000c00000 : Winning 30 0x200208 0x8000000c00000 :=
  nodePacked 0 1 false
    [(0x2000006, .force 12 6 (.force 8 4 (.force 10 11 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))))),
    (0xfff7ffbffd1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x20, .force 12 6 (.force 4 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61))))))),
    (0x400000ddc0, .force 1 2 (.force 41 61 (.force 25 57 (.force 17 29 (.force 49 33 (.fork 13 5 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_10000000c00000 : Winning 30 0x200208 0x10000000c00000 :=
  nodePacked 5 0 false
    [(0x40000000401, .force 37 53 (.force 12 6 (.force 13 1 (.force 25 49 (.force 17 29 (.force 38 51 (.force 36 39 (.force 48 24 (.fork 15 14 26))))))))),
    (0x2006, .force 6 12 (.force 7 4 (.force 15 11 (.force 0 10 (.force 42 63 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))))),
    (0x40000000000018d0, .force 37 53 (.force 1 13 (.force 0 2 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))),
    (0xbfeffbdfff1f4100, .force 1 13 (.force 0 2 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x8000, .force 12 6 (.force 1 13 (.force 0 2 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 41 57 61)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200228_10002000c00000,
     True.intro⟩

public theorem win_200208_20000000c00000 : Winning 30 0x200208 0x20000000c00000 :=
  nodePacked 1 0 false
    [(0xddcdfddddd1ddd55, .force 41 61 (.force 13 5 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2020, .force 12 6 (.force 41 61 (.force 0 2 (.force 4 8 (.force 38 55 (.fork 25 51 57)))))),
    (0x2212022222020080, .force 0 2 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 12 4 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_40000000c00000 : Winning 30 0x200208 0x40000000c00000 :=
  nodePacked 41 0 false
    [(0xcd95fd9ddd1ddd95, .force 25 57 (.force 1 61 (.force 17 29 (.force 13 5 (.fork 49 33 37))))),
    (0x20002020, .force 1 61 (.force 0 2 (.force 42 63 (.force 25 57 (.force 8 59 (.fork 12 4 6)))))),
    (0x122a006202020000, .force 6 12 (.force 1 61 (.force 0 2 (.force 5 13 (.force 15 10 (.fork 7 4 11))))))]
    [1, 6, 61] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_c000000080000020,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_e000000080000000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_c000000080000400,
     True.intro⟩

public theorem win_200208_80000000c00000 : Winning 30 0x200208 0x80000000c00000 :=
  nodePacked 25 0 false
    [(0xdd5dfd5ddd1ddd55, .force 41 57 (.force 1 61 (.force 17 29 (.force 13 5 (.fork 49 33 37))))),
    (0x22, .force 57 41 (.force 12 6 (.force 51 38 (.force 54 60 (.force 17 29 (.force 0 34 (.force 42 63 (.fork 8 4 59)))))))),
    (0x2220022000, .force 12 6 (.force 41 57 (.force 1 61 (.force 0 2 (.force 8 4 (.fork 42 59 63)))))),
    (0x2222020000000000, .force 29 17 (.force 12 6 (.force 63 46 (.force 0 42 (.force 8 4 (.force 10 11 (.force 5 15 (.fork 1 2 13))))))))]
    [7, 39] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_20800a_80000000e0000000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_20800a_80000000d0000000,
     True.intro⟩

public theorem win_200208_100000000c00000 : Winning 30 0x200208 0x100000000c00000 :=
  nodePacked 0 1 false
    [(0x26, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))),
    (0xfeffffffff1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0xddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_200000000c00000 : Winning 30 0x200208 0x200000000c00000 :=
  nodePacked 0 1 false
    [(0xcc26, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))),
    (0xfdffffffff1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x11c0, .force 42 63 (.force 1 2 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_400000000c00000 : Winning 30 0x200208 0x400000000c00000 :=
  nodePacked 0 1 false
    [(0x26, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0xfbffffffff1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0xddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_800000000c00000 : Winning 30 0x200208 0x800000000c00000 :=
  nodePacked 0 1 false
    [(0x26, .force 12 6 (.force 4 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46)))))),
    (0xf7ffffffff1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0xddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_1000000000c00000 : Winning 30 0x200208 0x1000000000c00000 :=
  nodePacked 0 1 false
    [(0x26, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0xefffefffef1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x10001000ddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_2000000000c00000 : Winning 30 0x200208 0x2000000000c00000 :=
  nodePacked 0 1 false
    [(0xcc26, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0xdfffffffff1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x11c0, .force 1 2 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_4000000000c00000 : Winning 30 0x200208 0x4000000000c00000 :=
  nodePacked 0 1 false
    [(0x4000cc26, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.fork 34 17 46)))))),
    (0xbfffbfffbf1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x4000000011c0, .force 1 2 (.force 42 63 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_8000000000c00000 : Winning 30 0x200208 0x8000000000c00000 :=
  nodePacked 1 0 false
    [(0xdedfddddd1ddd55, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x200020a0, .force 12 6 (.force 41 61 (.force 0 2 (.force 4 8 (.force 25 57 (.fork 38 51 55)))))),
    (0x7212022202020000, .force 5 13 (.force 6 12 (.force 7 4 (.force 15 11 (.fork 0 2 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_508000 : Winning 30 0x200401 0x508000 :=
  nodePacked 2 1 false
    [(0x3b123bbb598d2aaa, .force 42 63 (.force 26 58 (.force 14 6 (.force 38 50 (.force 34 46 (.force 4 55 (.force 51 17 (.fork 12 8 25)))))))),
    (0xc4404420025050, .force 1 3 (.force 41 61 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x2000100, .force 1 3 (.force 14 6 (.force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 38 50 (.force 34 46 (.force 17 51 (.force 35 44 (.fork 33 32 49))))))))))),
    (0x4421800084000000, .force 3 1 (.force 6 14 (.force 12 9 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))),
    (0x8000000000000, .force 1 3 (.force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 8 9 (.force 43 40 (.fork 59 25 27)))))))),
    (0x8000000000000000, .force 3 1 (.force 6 14 (.force 12 9 (.force 4 8 (.force 5 7 (.force 38 55 (.force 51 25 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200405_40000508000,
     True.intro⟩

public theorem win_200401_510000 : Winning 30 0x200401 0x510000 :=
  nodePacked 25 1 false
    [(0x77f7bbbbcc8ceaee, .force 17 29 (.force 42 63 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8808444400001110, .force 5 15 (.force 37 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))))),
    (0x20020000, .force 5 15 (.force 37 53 (.force 13 49 (.force 42 63 (.force 8 59 (.fork 9 1 11))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_600208_40e0000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_600208_40d0000,
     True.intro⟩

public theorem win_200401_c00008 : Winning 30 0x200401 0xc00008 :=
  nodePacked 41 1 false
    [(0x7beef0de7b1e7b56, .force 15 5 (.force 42 63 (.force 43 40 (.force 26 58 (.force 48 37 (.fork 16 31 32)))))),
    (0x20000080a0, .force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))),
    (0x411050184010000, .force 5 15 (.force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x80000000000, .force 63 42 (.force 5 15 (.force 1 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_202400008_1048004000000000,
     True.intro⟩

public theorem win_200401_c08000 : Winning 30 0x200401 0xc08000 :=
  nodePacked 12 1 false
    [(0x3f77bbbbdd1d6aea, .force 63 42 (.force 29 46 (.force 4 8 (.force 25 17 (.fork 38 51 55))))),
    (0x4088404420020004, .force 8 4 (.force 11 9 (.force 42 63 (.force 26 58 (.force 41 56 (.force 43 40 (.fork 59 25 27))))))),
    (0x2000000, .force 8 4 (.force 9 11 (.force 3 6 (.force 1 2 (.force 61 41 (.force 63 42 (.force 62 60 (.force 29 46 (.fork 13 5 45))))))))),
    (0x8000000000000000, .force 8 4 (.force 9 11 (.force 3 6 (.force 1 2 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38))))))))]
    [4, 8, 42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200409_22008002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200409_22008004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200409_40022008000,
     True.intro⟩

public theorem win_200401_c10000 : Winning 30 0x200401 0xc10000 :=
  nodePacked 12 1 false
    [(0xaae6, .force 42 63 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x118, .force 15 5 (.force 13 14 (.force 63 42 (.force 29 46 (.force 31 47 (.force 45 61 (.fork 30 28 60))))))),
    (0xffffffffff1e4000, .force 8 4 (.force 5 15 (.force 9 11 (.force 1 13 (.fork 3 2 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_4010004 : Winning 30 0x200401 0x4010004 :=
  nodePacked 25 1 false
    [(0x7777fbbbd9dceaea, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8888044400001110, .force 29 17 (.force 5 15 (.force 37 53 (.force 13 49 (.force 1 9 (.fork 61 41 45)))))),
    (0x20020000, .force 5 15 (.force 37 53 (.force 13 49 (.force 42 63 (.force 8 59 (.fork 9 1 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_4010040 : Winning 30 0x200401 0x4010040 :=
  nodePacked 25 1 false
    [(0x7777bbbbd9dcebae, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x8888444400001010, .force 29 17 (.force 5 15 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 9 41)))))),
    (0x20020000, .force 5 15 (.force 37 53 (.force 13 49 (.force 42 63 (.force 8 59 (.fork 9 1 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_4500000 : Winning 30 0x200401 0x4500000 :=
  nodePacked 12 1 false
    [(0x7777bbbf9989eaee, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 15 5 (.force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))),
    (0x8888444022020000, .force 4 8 (.force 5 15 (.force 6 7 (.force 3 9 (.fork 2 1 14)))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200409_7020000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200409_e020000,
     True.intro⟩

public theorem win_200401_4810000 : Winning 30 0x200401 0x4810000 :=
  nodePacked 12 1 false
    [(0xea6e, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 15 5 (.force 13 14 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))),
    (0xfffffffffb5e0080, .force 15 5 (.force 14 13 (.force 6 2 (.force 8 4 (.fork 9 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_4c00000 : Winning 30 0x200401 0x4c00000 :=
  nodePacked 12 1 false
    [(0xfefffdffbb1b0002, .force 15 5 (.force 8 4 (.force 9 11 (.force 14 13 (.fork 6 2 3))))),
    (0x10002000000eae4, .force 42 63 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x118, .force 15 5 (.force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62)))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200409_27000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200409_2e000000,
     True.intro⟩

public theorem win_200401_80c00000 : Winning 30 0x200401 0x80c00000 :=
  nodePacked 25 1 false
    [(0x3f77bbbf5515eaea, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x4088444000001114, .force 5 15 (.force 29 17 (.force 37 53 (.force 13 49 (.force 1 9 (.fork 61 41 45)))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 11 9 (.force 26 58 (.force 56 41 (.fork 24 27 40)))))),
    (0x8000000000000000, .force 15 5 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 9 11 (.force 14 13 (.fork 6 2 3))))))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_600208_d4000000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_600208_74000000,
     True.intro⟩

public theorem win_200401_84010000 : Winning 30 0x200401 0x84010000 :=
  nodePacked 3 1 false
    [(0x6, .force 63 42 (.force 5 15 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0x4ffff1ff7b0efbf0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xb0000e0000d00000, .force 15 5 (.force 11 7 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_100500000 : Winning 30 0x200401 0x100500000 :=
  nodePacked 12 1 false
    [(0x7777bbbedd8deaee, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 15 5 (.force 14 13 (.force 42 63 (.force 26 58 (.force 38 50 (.force 34 46 (.fork 51 17 25))))))),
    (0x8888444022020000, .force 4 8 (.force 5 15 (.force 6 7 (.force 3 9 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_100c00000 : Winning 30 0x200401 0x100c00000 :=
  nodePacked 12 1 false
    [(0xaae6, .force 42 63 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x118, .force 15 5 (.force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))),
    (0xfffffffeff1f4000, .force 8 4 (.force 5 15 (.force 9 11 (.force 1 13 (.fork 3 2 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_104010000 : Winning 30 0x200401 0x104010000 :=
  nodePacked 3 1 false
    [(0x6, .force 63 42 (.force 43 23 (.force 15 5 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xdbf0, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xfffffffefbde2000, .force 15 5 (.force 11 7 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_204010000 : Winning 30 0x200401 0x204010000 :=
  nodePacked 3 1 false
    [(0x6, .force 63 42 (.force 43 23 (.force 15 5 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x4ffff1fdfb0efbf0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xb0000e0000d00000, .force 15 5 (.force 11 7 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_404010000 : Winning 30 0x200401 0x404010000 :=
  nodePacked 25 1 false
    [(0x7f77bbbbd9d0eaee, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x80884440000c1110, .force 5 15 (.force 37 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))))),
    (0x20020000, .force 42 63 (.force 5 15 (.force 37 53 (.force 13 49 (.force 8 59 (.fork 9 1 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_804010000 : Winning 30 0x200401 0x804010000 :=
  nodePacked 22 1 false
    [(0xf0000f000000000a, .force 23 20 (.force 5 15 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0xffff0f7fb0efbf4, .force 63 42 (.force 20 23 (.force 60 40 (.force 61 62 (.fork 41 1 3))))),
    (0x900000, .force 42 63 (.force 5 15 (.force 37 53 (.force 7 52 (.force 2 62 (.fork 6 4 14))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_2000500000 : Winning 30 0x200401 0x2000500000 :=
  nodePacked 12 1 false
    [(0x7767bb9bfd8dea6e, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 63 42 (.force 15 5 (.force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))))),
    (0x8888444402020000, .force 15 5 (.force 8 4 (.force 9 11 (.force 6 3 (.fork 14 2 13)))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200409_2002022000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200409_2002002020000,
     True.intro⟩

public theorem win_200401_2000c00000 : Winning 30 0x200401 0x2000c00000 :=
  nodePacked 4 1 false
    [(0x7767bb1fdd1dea6e, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x400022021100, .force 5 15 (.force 38 55 (.force 42 63 (.force 26 58 (.force 14 50 (.fork 6 2 7)))))),
    (0x8800c000000000, .force 8 12 (.force 11 9 (.force 42 63 (.force 26 58 (.force 41 56 (.force 43 40 (.fork 59 25 27))))))),
    (0x40000000000, .force 12 8 (.force 15 5 (.force 14 13 (.force 38 55 (.force 25 51 (.force 29 17 (.force 26 50 (.force 31 16 (.fork 63 46 47))))))))),
    (0x8800000000000000, .force 12 8 (.force 15 5 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.force 24 36 (.fork 25 27 51)))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200403_2022002000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200403_2002022000000,
     True.intro⟩

public theorem win_200401_4004010000 : Winning 30 0x200401 0x4004010000 :=
  nodePacked 14 1 false
    [(0xffffffbffbde0082, .force 6 2 (.force 15 5 (.force 12 13 (.force 9 3 (.fork 8 4 11))))),
    (0x4c, .force 15 5 (.force 12 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))),
    (0xbb30, .force 42 63 (.force 2 6 (.force 22 62 (.force 3 1 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_8004010000 : Winning 30 0x200401 0x8004010000 :=
  nodePacked 8 1 false
    [(0x7777fb3bd9dceaee, .force 12 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x1010, .force 42 63 (.force 25 59 (.force 5 15 (.force 37 53 (.force 13 49 (.fork 9 1 11)))))),
    (0x8888044422020000, .force 15 5 (.force 12 4 (.force 14 13 (.force 6 2 (.fork 9 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_40000500000 : Winning 30 0x200401 0x40000500000 :=
  nodePacked 2 1 false
    [(0x8, .force 15 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))))),
    (0x5150, .force 1 3 (.force 5 15 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x200, .force 1 3 (.force 15 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37))))))))),
    (0xfffffbffff8f2800, .force 3 1 (.force 5 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 5, 7, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200405_40000500002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200405_40000500020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200405_40000500080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200405_40000508000,
     True.intro⟩

public theorem win_200401_40000c00000 : Winning 30 0x200401 0x40000c00000 :=
  nodePacked 2 1 false
    [(0x2, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 55 38 (.force 53 37 (.force 52 54 (.force 36 20 (.force 48 24 (.force 18 33 (.force 63 58 (.force 46 29 (.force 50 34 (.fork 51 49 59))))))))))))))),
    (0x808, .force 14 6 (.force 15 5 (.force 12 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))))),
    (0xfffffbffff1f2010, .force 6 14 (.force 3 1 (.force 9 12 (.force 15 5 (.fork 11 7 8))))),
    (0x5140, .force 1 3 (.force 5 15 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x80, .force 3 1 (.force 6 14 (.force 12 9 (.force 4 8 (.force 5 15 (.force 55 38 (.force 53 37 (.force 52 54 (.force 36 20 (.force 48 24 (.force 18 33 (.force 63 58 (.force 46 29 (.force 50 34 (.fork 51 49 59))))))))))))))),
    (0x200, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 1 (.force 55 38 (.force 53 37 (.force 52 54 (.force 36 20 (.force 48 24 (.force 18 33 (.force 63 58 (.force 46 29 (.force 50 34 (.fork 51 49 59))))))))))))))),
    (0x8000, .force 3 1 (.force 6 14 (.force 12 9 (.force 4 8 (.force 5 7 (.force 55 38 (.force 53 37 (.force 52 54 (.force 36 20 (.force 48 24 (.force 18 33 (.force 63 58 (.force 46 29 (.force 50 34 (.fork 51 49 59)))))))))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200405_40000c00020,
     True.intro⟩

public theorem win_200401_40004010000 : Winning 30 0x200401 0x40004010000 :=
  nodePacked 6 1 false
    [(0xbffffbfffb9e0082, .force 14 2 (.force 15 5 (.force 12 13 (.force 9 3 (.fork 8 4 11))))),
    (0x6004, .force 5 15 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))),
    (0x8, .force 14 2 (.force 15 5 (.force 12 13 (.force 4 8 (.force 38 55 (.force 22 54 (.force 20 23 (.force 25 51 (.force 60 40 (.fork 28 19 44)))))))))),
    (0x401010, .force 2 14 (.force 1 3 (.force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))),
    (0x4000000000000b00, .force 5 15 (.force 37 53 (.force 2 14 (.force 3 1 (.force 7 4 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))),
    (0x8000, .force 2 14 (.force 3 1 (.force 12 9 (.force 4 8 (.force 5 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200441_40004010020,
     True.intro⟩

public theorem win_200401_80000c00000 : Winning 30 0x200401 0x80000c00000 :=
  nodePacked 3 1 false
    [(0x5bc6, .force 15 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0xfffff7ffff1f2010, .force 2 1 (.force 6 14 (.force 9 12 (.force 15 5 (.fork 11 7 8))))),
    (0x8020, .force 42 63 (.force 26 58 (.force 2 1 (.force 14 6 (.force 38 50 (.force 34 46 (.force 51 17 (.force 12 25 (.fork 4 8 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_80004010000 : Winning 30 0x200401 0x80004010000 :=
  nodePacked 12 1 false
    [(0xea6e, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 15 5 (.force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))),
    (0xfffff7fffbde0080, .force 15 5 (.force 14 13 (.force 6 2 (.force 8 4 (.fork 9 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_800004010000 : Winning 30 0x200401 0x800004010000 :=
  nodePacked 3 1 false
    [(0x6, .force 63 42 (.force 5 15 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0xdbf0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xffff7ffffbde2000, .force 15 5 (.force 11 7 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_1000000500000 : Winning 30 0x200401 0x1000000500000 :=
  nodePacked 12 1 false
    [(0x7770bbbfdd8deaee, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 15 5 (.force 13 14 (.force 63 42 (.force 31 47 (.force 29 46 (.force 45 61 (.fork 30 28 60))))))),
    (0x888e444022020000, .force 15 5 (.force 8 4 (.force 9 11 (.force 14 13 (.fork 6 2 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_1000000c00000 : Winning 30 0x200401 0x1000000c00000 :=
  nodePacked 12 1 false
    [(0xfffeffffff1f0002, .force 15 5 (.force 8 4 (.force 9 11 (.force 14 13 (.fork 6 2 3))))),
    (0xea6c, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x190, .force 63 42 (.force 46 29 (.force 15 5 (.force 47 31 (.force 45 44 (.force 14 13 (.fork 30 60 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_2000004010000 : Winning 30 0x200401 0x2000004010000 :=
  nodePacked 12 1 false
    [(0x7775bbbbf9dceaee, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 63 42 (.force 46 29 (.force 15 5 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62))))))),
    (0x8888444402020000, .force 4 8 (.force 5 15 (.force 6 7 (.force 3 9 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
