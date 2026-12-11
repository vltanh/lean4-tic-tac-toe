module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1089_8000400012 : Winning 29 0x1089 0x8000400012 :=
  nodePacked 48 2 false
    [(0xffe0dd0df0a90544, .force 18 33 (.force 15 11 (.force 14 13 (.force 24 36 (.force 26 37 (.force 38 50 (.fork 25 27 51))))))),
    (0x200000aa20, .force 36 24 (.force 33 18 (.force 32 16 (.force 35 34 (.force 44 40 (.force 38 41 (.fork 51 19 25))))))),
    (0x1e20520b124000, .force 6 9 (.force 32 16 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 63 (.fork 5 10 53))))))),
    (0x20004040000, .force 16 32 (.force 24 36 (.force 20 28 (.force 9 6 (.force 11 15 (.force 8 10 (.fork 40 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_8000400042 : Winning 29 0x1089 0x8000400042 :=
  nodePacked 38 2 false
    [(0x7777bb3bfd9dee24, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x8880440400220110, .force 15 11 (.force 14 13 (.force 26 50 (.force 25 51 (.force 48 37 (.fork 24 27 36)))))),
    (0x8000002000000, .force 15 11 (.force 14 13 (.force 4 8 (.force 21 55 (.force 26 50 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_20000400810 : Winning 29 0x1089 0x20000400810 :=
  nodePacked 51 1 false
    [(0xfef2fdf0e9b0e760, .force 34 17 (.force 35 19 (.force 33 32 (.force 18 48 (.fork 2 1 50))))),
    (0x1000000090000, .force 17 34 (.force 9 6 (.force 1 2 (.force 13 5 (.force 49 33 (.fork 25 37 38)))))),
    (0x300040000, .force 6 9 (.force 17 34 (.force 2 1 (.force 35 19 (.force 25 38 (.force 21 29 (.force 10 14 (.force 42 63 (.force 26 58 (.force 27 24 (.fork 15 5 39))))))))))),
    (0x4000012000000, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x800000000, .force 38 25 (.force 2 1 (.force 34 17 (.force 50 18 (.force 26 14 (.force 42 46 (.force 21 63 (.force 16 31 (.fork 48 32 49)))))))))]
    [1, 2, 17, 26, 34, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_1040000000100028,
     moveForcesPacked 25 38 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 35 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 17 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 21 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1004107009023_8043008212414)))))),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_1040000000010028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_1048000000000028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_1040000080000028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_1240000000000028,
     True.intro⟩

public theorem win_1089_20000400820 : Winning 29 0x1089 0x20000400820 :=
  nodePacked 33 1 false
    [(0x400a040c000a0006, .force 4 8 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))),
    (0xbef4f9f1fbb0e750, .force 1 2 (.force 17 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x1000000010000, .force 8 4 (.force 1 2 (.force 17 49 (.force 51 34 (.force 25 38 (.force 21 29 (.fork 42 59 63))))))),
    (0x40000, .force 1 2 (.force 4 8 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_28109_44000200210,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_28109_80040000200210,
     True.intro⟩

public theorem win_1089_20000400840 : Winning 29 0x1089 0x20000400840 :=
  nodePacked 38 1 false
    [(0x7677b9bfd99de026, .force 4 8 (.force 21 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8880440020200110, .force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x20600, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x2000000, .force 4 8 (.force 2 1 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 33 48 (.force 35 32 (.fork 51 17 19)))))))))]
    [26, 51, 56] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_22004000820,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_8000002004000820,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_100002004000820,
     True.intro⟩

public theorem win_1089_20000400a00 : Winning 29 0x1089 0x20000400a00 :=
  nodePacked 25 1 false
    [(0x7677b1bbd19fe466, .force 8 4 (.force 42 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x88804c0028200010, .force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.fork 2 1 50)))))),
    (0x400000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 35 38))))))))),
    (0x4000000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))))]
    [8, 26, 51, 56] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_20040000b0,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_20044000a0,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209811_80000020040001a0),
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_100020040000a0,
     True.intro⟩

public theorem win_1089_20000408010 : Winning 29 0x1089 0x20000408010 :=
  nodePacked 63 1 false
    [(0x2000000000000002, .force 46 29 (.force 6 9 (.force 23 43 (.force 55 39 (.force 51 59 (.force 34 17 (.fork 38 25 42))))))),
    (0x57773133dd1d6f64, .force 46 29 (.force 42 21 (.force 23 43 (.force 38 34 (.force 55 39 (.fork 51 25 59)))))),
    (0x400020000, .force 46 29 (.force 6 9 (.force 2 1 (.force 14 10 (.force 62 30 (.force 60 61 (.force 21 42 (.force 40 20 (.force 23 43 (.force 55 39 (.force 51 59 (.force 54 57 (.force 25 38 (.force 58 50 (.fork 53 48 52))))))))))))))),
    (0x4000200000, .force 46 29 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x80800800800000, .force 2 1 (.force 9 6 (.force 21 42 (.force 29 46 (.force 17 25 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))))))),
    (0x400022000000, .force 42 21 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x8000000000, .force 46 29 (.force 43 23 (.force 6 9 (.force 2 1 (.force 14 10 (.force 62 30 (.force 60 61 (.force 21 42 (.force 20 40 (.force 28 44 (.force 16 24 (.force 26 31 (.force 38 50 (.force 51 25 (.force 57 54 (.force 17 34 (.fork 19 18 35))))))))))))))))),
    (0x800080000000000, .force 46 29 (.force 42 21 (.force 38 34 (.force 1 2 (.force 9 6 (.force 13 5 (.force 25 51 (.force 37 49 (.force 32 47 (.force 48 16 (.fork 36 24 39))))))))))),
    (0x8000000000000, .force 46 29 (.force 42 21 (.force 38 34 (.force 1 2 (.force 9 6 (.force 13 5 (.force 23 43 (.force 39 55 (.force 37 36 (.force 32 47 (.force 48 16 (.force 58 53 (.force 25 49 (.force 8 59 (.fork 10 11 26)))))))))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8000000249000,
     True.intro⟩

public theorem win_1089_20000408020 : Winning 29 0x1089 0x20000408020 :=
  nodePacked 51 1 false
    [(0x30023040d0006, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0xfff4ed90fbb06f50, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x20000, .force 4 8 (.force 38 25 (.force 21 55 (.force 2 1 (.force 42 63 (.force 34 46 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))),
    (0x100c00000000, .force 4 8 (.force 38 25 (.force 55 21 (.force 23 39 (.fork 63 43 59))))),
    (0x4000000000, .force 17 34 (.force 1 2 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_20000408040 : Winning 29 0x1089 0x20000408040 :=
  nodePacked 38 1 false
    [(0x7777b93fd59d6e26, .force 4 8 (.force 21 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8880448028200110, .force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x20000, .force 4 8 (.force 2 1 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 33 48 (.force 35 32 (.fork 51 19 25))))))))),
    (0x2000000, .force 4 8 (.force 2 1 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 33 48 (.force 35 32 (.fork 51 17 19)))))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_8000002004000028,
     True.intro⟩

public theorem win_1089_20000408100 : Winning 29 0x1089 0x20000408100 :=
  nodePacked 48 1 false
    [(0x200e0026002e0006, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.force 4 52 (.fork 6 5 9)))))),
    (0xdff0ddd8ff906e70, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 6 9 (.force 4 5 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60)))))))))),
    (0x200100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 9 6 (.force 13 5 (.force 25 37 (.fork 51 38 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_20000408200 : Winning 29 0x1089 0x20000408200 :=
  nodePacked 25 1 false
    [(0x7777b93bd59f6c66, .force 8 4 (.force 42 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x8880448028200110, .force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.fork 2 1 50)))))),
    (0x400000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 35 38))))))))),
    (0x4000000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))),
    (0x8000000000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 63 21 (.force 23 43 (.force 46 29 (.force 38 34 (.force 39 55 (.force 37 36 (.force 32 47 (.force 48 16 (.force 49 13 (.fork 33 17 18)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_20004200002 : Winning 29 0x1089 0x20004200002 :=
  nodePacked 61 2 false
    [(0xdefffdff7bdee404, .force 4 8 (.fork 6 5 9)),
    (0x100000000000020, .force 11 15 (.force 9 6 (.fork 8 4 10))),
    (0x100, .force 6 9 (.force 5 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 5 6 (.fork 15 10 11)))]
    [4, 6, 11, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_206500000_8001000001040008,
     transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_206500000_8001000010040008,
     transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_206500000_8001000000840008,
     transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_206500000_8401000000040008,
     transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_206500000_8021000000040008,
     True.intro⟩

public theorem win_1089_20004200040 : Winning 29 0x1089 0x20004200040 :=
  nodePacked 63 1 false
    [(0x5276f11f71066224, .force 43 23 (.force 11 15 (.force 8 4 (.force 59 27 (.force 25 42 (.fork 51 38 55)))))),
    (0x400004002500510, .force 23 43 (.force 55 39 (.force 29 46 (.force 51 59 (.force 34 17 (.force 35 19 (.force 33 32 (.force 18 48 (.fork 2 1 50))))))))),
    (0x1000000008000, .force 23 43 (.force 55 39 (.force 51 59 (.force 25 38 (.force 1 2 (.force 17 34 (.force 49 33 (.force 37 13 (.force 4 8 (.force 22 52 (.fork 19 28 35))))))))))),
    (0x80000, .force 46 29 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 49 33 (.force 25 38 (.force 37 13 (.force 52 22 (.force 54 53 (.force 60 57 (.fork 48 50 56))))))))))))),
    (0x2000000008000000, .force 1 2 (.force 23 43 (.force 11 15 (.force 55 39 (.force 51 59 (.force 25 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 22 52 (.fork 19 28 35))))))))))),
    (0x48000000000, .force 43 23 (.force 46 29 (.force 1 2 (.force 11 15 (.force 59 27 (.force 51 55 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))))))),
    (0x100000000000000, .force 11 15 (.force 46 29 (.force 43 23 (.force 8 4 (.force 59 27 (.force 25 42 (.fork 51 38 55)))))))]
    [1, 11, 16, 23, 31, 37, 43, 51, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8001000001081000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8001000020081000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8401000000081000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8003000000081000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8021000000081000,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 29 46 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_200ed02000_9002000001288001))),
     moveForcesPacked 29 46 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006c02000_1012000000088001),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_2006740000_8001004050800008)),
     moveForcesPacked 11 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_2007d00000_8001001018200008)),
     moveForcesPacked 11 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006d00000_1000001000288001),
     True.intro⟩

public theorem win_1089_20004200800 : Winning 29 0x1089 0x20004200800 :=
  nodePacked 56 1 false
    [(0xdefffdff7bdee004, .force 4 8 (.fork 6 5 9)),
    (0x2000000000000660, .force 1 2 (.force 8 4 (.force 24 40 (.force 48 36 (.force 33 18 (.force 52 60 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))))]
    [1, 4, 8, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_242600000_8001000000840008,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_242600000_8001000020040008,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_242600000_8001000000060008,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_242600000_8021000000040008,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_242600000_8401000000040008,
     True.intro⟩

public theorem win_1089_20004210000 : Winning 29 0x1089 0x20004210000 :=
  nodePacked 31 1 false
    [(0xdefffdff7bdee404, .force 4 8 (.fork 6 5 9)),
    (0x2000000000000110, .force 1 2 (.force 9 6 (.force 13 5 (.fork 15 11 14)))),
    (0x100000000000020, .force 11 15 (.force 9 6 (.fork 8 4 10))),
    (0x200, .force 4 8 (.force 5 6 (.fork 15 10 11)))]
    [1, 6, 11] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_20084200800,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_20084200040,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_20084200002,
     True.intro⟩

public theorem win_1089_20004400040 : Winning 29 0x1089 0x20004400040 :=
  nodePacked 38 1 false
    [(0x7677b9bf9999e626, .force 4 8 (.force 21 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8880440000000110, .force 2 1 (.force 51 25 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))),
    (0x20000, .force 4 8 (.force 2 1 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 33 48 (.force 35 32 (.fork 51 19 25))))))))),
    (0x100000020200000, .force 11 15 (.force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))))),
    (0x2000000, .force 4 8 (.force 2 1 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 33 48 (.force 35 32 (.fork 51 17 19)))))))))]
    [11, 18, 30, 51] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_22004000820,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_222004000020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_22204000020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_8000022004000020,
     True.intro⟩

public theorem win_1089_20004400800 : Winning 29 0x1089 0x20004400800 :=
  nodePacked 56 1 false
    [(0xfefffdffbbbbe006, .force 4 8 (.fork 6 5 9)),
    (0x660, .force 8 4 (.force 2 1 (.force 24 40 (.force 48 36 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))),
    (0x100, .force 2 1 (.force 6 9 (.force 10 14 (.fork 5 4 15))))]
    [4, 18, 30] (by decide +kernel)
    ⟨transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_242600000_1001000020040008,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_242600000_1011000000040008,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_242600000_1101000000040008,
     True.intro⟩

public theorem win_1089_20004440000 : Winning 29 0x1089 0x20004440000 :=
  nodePacked 30 1 false
    [(0xfefffdffbbbbe406, .force 4 8 (.fork 6 5 9)),
    (0x110, .force 2 1 (.force 6 9 (.force 10 14 (.fork 15 5 11)))),
    (0x100000000000020, .force 11 15 (.force 8 4 (.fork 9 6 10))),
    (0x200, .force 4 8 (.force 5 6 (.fork 15 10 11)))]
    [6, 11] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_4022200200,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_4022200010,
     True.intro⟩

public theorem win_1089_20044400000 : Winning 29 0x1089 0x20044400000 :=
  nodePacked 18 1 false
    [(0xfefffdffbbbbe406, .force 4 8 (.fork 6 5 9)),
    (0x100000000000370, .force 11 15 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.fork 48 32 33))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_40022200100,
     True.intro⟩

public theorem win_1089_20084200000 : Winning 29 0x1089 0x20084200000 :=
  nodePacked 16 1 false
    [(0x100000000000024, .force 11 15 (.force 9 6 (.fork 8 4 10))),
    (0x350, .force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0xfefffdff7bdee400, .force 1 2 (.force 4 8 (.fork 6 5 9)))]
    [1, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11089_20084200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11089_20084200800,
     True.intro⟩

public theorem win_1089_24000000012 : Winning 29 0x1089 0x24000000012 :=
  nodePacked 21 2 false
    [(0x7ade6996fbde6044, .force 15 11 (.force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26)))))),
    (0x220, .force 15 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0x421002100010500, .force 15 11 (.force 14 13 (.force 63 42 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44))))))),
    (0x8000840000000000, .force 15 11 (.force 13 14 (.force 5 10 (.force 37 53 (.force 22 52 (.force 20 23 (.force 25 49 (.force 28 19 (.fork 60 40 44)))))))))]
    [11, 15, 26, 35, 44, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_24000000812,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_24000008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_24004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_24800000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_124000000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_100024000000012,
     True.intro⟩

public theorem win_1089_24000000042 : Winning 29 0x1089 0x24000000042 :=
  nodePacked 21 2 false
    [(0x7a9ee9967b9e4114, .force 42 63 (.force 15 11 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0x2220, .force 15 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0x421002100010400, .force 15 11 (.force 14 13 (.force 63 42 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44))))))),
    (0x40080000000, .force 8 4 (.force 15 11 (.force 5 10 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))),
    (0x8000000000000000, .force 8 4 (.force 15 11 (.force 5 10 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48)))))))))]
    [11, 15, 22, 26, 35, 44, 54, 56] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200400900a_1000002400284),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_24000008042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_24000400042,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200400900a_1040002400280),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_24800000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_124000000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_40024000000042,
     moveForcesPacked 11 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201889_100024000008042),
     True.intro⟩

public theorem win_1089_24000200002 : Winning 29 0x1089 0x24000200002 :=
  nodePacked 61 2 false
    [(0xdfffedb7ffdfec04, .force 4 8 (.fork 6 5 9)),
    (0x60, .force 4 8 (.force 15 11 (.force 13 14 (.force 45 29 (.force 60 30 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))))))),
    (0x200, .force 4 8 (.force 5 6 (.fork 15 10 11)))]
    [4, 8, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_206500000_1000001041008,
     transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_206500000_1000008041008,
     transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_206500000_1000000041048,
     transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_206500000_1000000041208,
     True.intro⟩

public theorem win_1089_24004000040 : Winning 29 0x1089 0x24004000040 :=
  nodePacked 22 1 false
    [(0xa0ae997fb9f2310, .force 2 1 (.force 37 52 (.force 42 62 (.force 21 63 (.force 5 53 (.fork 15 10 11)))))),
    (0x5e0000000000420, .force 11 15 (.force 2 1 (.force 4 8 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 52 36 37))))))),
    (0x11002000008000, .force 2 1 (.force 8 4 (.force 42 62 (.force 21 63 (.force 20 23 (.force 25 59 (.force 28 19 (.fork 60 40 44)))))))),
    (0xf000040000200000, .force 1 2 (.force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))))]
    [1, 2, 11, 14, 35, 44, 50] (by decide +kernel)
    ⟨moveForcesPacked 11 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 52 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000401889_10024004008042)),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_42002000022,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_42002000120,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_42002002020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_42102000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_842002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_2042002000020,
     True.intro⟩

public theorem win_1089_24004000800 : Winning 29 0x1089 0x24004000800 :=
  nodePacked 56 1 false
    [(0xfefbedb7fbffa006, .force 4 8 (.fork 6 5 9)),
    (0x660, .force 8 4 (.force 1 2 (.force 24 40 (.force 48 36 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))]
    [4, 8, 14, 35, 44, 50] (by decide +kernel)
    ⟨transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_242600000_1000020041008,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_242600000_1000000061008,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_242600000_1000001041008,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_242600000_1000000041048,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_242600000_1000000041208,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_242600000_1001000041008,
     True.intro⟩

public theorem win_1089_24004004000 : Winning 29 0x1089 0x24004004000 :=
  nodePacked 50 1 false
    [(0xfefbedb7fbffa406, .force 4 8 (.fork 6 5 9)),
    (0x10, .force 2 1 (.force 18 34 (.force 11 15 (.force 9 6 (.force 8 10 (.force 48 33 (.force 24 36 (.force 49 51 (.force 40 56 (.force 20 60 (.fork 16 28 32))))))))))),
    (0x100000000000020, .force 11 15 (.force 8 4 (.fork 9 6 10))),
    (0x240, .force 2 1 (.force 18 34 (.force 11 15 (.force 4 8 (.force 48 33 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))))))),
    (0x100, .force 6 9 (.force 5 4 (.fork 15 10 11)))]
    [11, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206300000_8001000000840008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206300000_8021000000040008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206300000_8401000000040008,
     True.intro⟩

public theorem win_1089_24800000002 : Winning 29 0x1089 0x24800000002 :=
  nodePacked 44 2 false
    [(0xdfffedb7ffdfec04, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 60 28 (.force 15 11 (.force 45 30 (.force 46 47 (.force 29 63 (.fork 13 14 61))))))]
    [21, 61] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_19081_4084204000,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_19081_4000084204000,
     True.intro⟩

public theorem win_1089_24804000000 : Winning 29 0x1089 0x24804000000 :=
  nodePacked 44 1 false
    [(0xfffaed97fbff2406, .force 11 15 (.force 4 8 (.fork 6 5 9))),
    (0x1002000000110, .force 1 2 (.force 9 6 (.force 13 5 (.fork 15 11 14)))),
    (0x8260, .force 8 4 (.force 60 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))]
    [11, 14, 50] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_19081_20084200800,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_19081_20084200002,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_19081_2000020084200000,
     True.intro⟩

public theorem win_1089_44000000810 : Winning 29 0x1089 0x44000000810 :=
  nodePacked 22 1 false
    [(0x8060000220a6766, .force 37 52 (.force 41 60 (.force 33 45 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.force 21 23 (.fork 26 15 31))))))))),
    (0x11003204158000, .force 1 2 (.force 9 6 (.force 5 13 (.force 41 60 (.force 21 61 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 17 29 34))))))))),
    (0xf768bb89d9800000, .force 1 2 (.force 9 6 (.force 13 5 (.force 37 52 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 15 14 26))))))))]
    [21, 34, 46, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_22000400180,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_22200000180,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_222000000180,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_10022000000180,
     True.intro⟩

public theorem win_1089_44000000820 : Winning 29 0x1089 0x44000000820 :=
  nodePacked 22 1 false
    [(0xee6ea883ea8ee646, .force 8 4 (.force 60 41 (.force 40 20 (.force 56 24 (.fork 52 37 48))))),
    (0x80111815310110, .force 1 2 (.force 9 6 (.force 37 52 (.force 41 60 (.force 25 57 (.force 49 13 (.fork 33 17 45))))))),
    (0x111002000000000, .force 1 2 (.force 4 8 (.force 9 6 (.force 41 60 (.force 21 61 (.force 23 20 (.force 25 57 (.force 29 17 (.fork 63 43 46))))))))),
    (0x1000020000000000, .force 1 2 (.force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_22200000140,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_222000000140,
     True.intro⟩

public theorem win_1089_44000000840 : Winning 29 0x1089 0x44000000840 :=
  nodePacked 22 1 false
    [(0xe6ef0000f9afe026, .force 4 8 (.force 52 37 (.force 60 41 (.fork 20 36 40)))),
    (0x1000100110, .force 1 2 (.force 37 52 (.force 41 60 (.force 21 61 (.force 5 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))))),
    (0x810000002000600, .force 2 1 (.force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56))))))),
    (0x100b98b04000000, .force 1 2 (.force 4 8 (.force 41 60 (.force 21 61 (.force 20 23 (.fork 52 36 37)))))),
    (0x2000000000, .force 1 2 (.force 4 8 (.force 41 60 (.force 21 61 (.force 20 23 (.force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))))),
    (0x1000020000000000, .force 1 2 (.force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_22200000120,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_222000000120,
     True.intro⟩

public theorem win_1089_44000000a00 : Winning 29 0x1089 0x44000000a00 :=
  nodePacked 10 1 false
    [(0xffffbbbbffff6006, .force 5 15 (.fork 4 6 8)),
    (0x110, .force 2 1 (.force 14 6 (.fork 15 5 13))),
    (0x8000, .force 2 1 (.force 6 14 (.fork 4 5 8)))]
    [5, 6, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1489_44000000a20,
     moveForcesPacked 15 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_902d_6000000642),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1489_44400000a00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1489_444000000a00,
     True.intro⟩

public theorem win_1089_44000000c00 : Winning 29 0x1089 0x44000000c00 :=
  nodePacked 26 1 false
    []
    [1, 2, 4, 5, 6, 8, 9, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 39, 40, 41, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6000000822,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_60000000a2,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6000004022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6000000422,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6000000062,
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209148_220000002b0),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209188_22000000870),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6000000122,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6000000032,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6000000023,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6080000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6008000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6000800022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6000080022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6040000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6004000022,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20908c_6000400822),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6000040022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6020000022,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209188_22000400830),
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20928c_6000020862)),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6010000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6001000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6000100022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6000010022,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209188_822000000830),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_86000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_e000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6800000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_406000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_46000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_6400000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_206000000022,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209188_26000000830),
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20928c_6200000862)),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_106000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_16000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_7000000022,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20908c_6100000822),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_8000006000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_800006000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_80006000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_8006000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_4000006000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_400006000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_40006000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_4006000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_2000006000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_200006000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_20006000000022,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209188_10022000000830),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_1000006000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_100006000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_10006000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_1006000000022,
     True.intro⟩

public theorem win_1089_44000008010 : Winning 29 0x1089 0x44000008010 :=
  nodePacked 33 1 false
    [(0xff72bb90fbd12f60, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))),
    (0x2004084000, .force 48 18 (.force 1 2 (.force 32 16 (.force 17 49 (.fork 34 35 51))))),
    (0xd000900040000, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 17 (.force 37 25 (.force 41 45 (.fork 22 52 60)))))))]
    [1, 2, 17, 21, 34, 46, 55] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_28109_4401802,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_28109_4401804,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_28109_204401800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_28109_20004401800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_28109_4441800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_28109_44401800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_28109_100000004401800,
     True.intro⟩

public theorem win_1089_44000008020 : Winning 29 0x1089 0x44000008020 :=
  nodePacked 22 1 false
    [(0xe7ce0000f98f6e46, .force 4 8 (.force 52 37 (.force 60 41 (.fork 20 36 40)))),
    (0x820999904300110, .force 1 2 (.force 9 6 (.force 37 52 (.force 41 60 (.force 25 57 (.force 49 13 (.fork 33 17 45))))))),
    (0x10200202000000, .force 2 1 (.force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))))),
    (0x2000000000, .force 2 1 (.force 8 4 (.force 60 41 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48))))))),
    (0x1000020000000000, .force 1 2 (.force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))))))),
    (0x1000000000000, .force 1 2 (.force 6 9 (.force 4 8 (.force 41 60 (.force 21 61 (.force 20 23 (.fork 52 36 37)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_22200001040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_222000001040,
     True.intro⟩

public theorem win_1089_44000008040 : Winning 29 0x1089 0x44000008040 :=
  nodePacked 22 1 false
    [(0xeeee0008eaae6736, .force 52 37 (.force 60 41 (.force 44 28 (.force 48 56 (.force 32 16 (.fork 36 24 40)))))),
    (0x101998315010800, .force 1 2 (.force 4 8 (.force 41 60 (.force 21 61 (.force 20 23 (.fork 52 36 37)))))),
    (0x1000100000, .force 1 2 (.force 4 8 (.force 37 52 (.force 41 60 (.force 45 33 (.force 61 21 (.force 13 29 (.force 9 5 (.fork 25 49 57))))))))),
    (0x2000000000, .force 2 1 (.force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))))),
    (0x1000020000000000, .force 1 2 (.force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))))))),
    (0x10200000000000, .force 2 1 (.force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_22200001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_222000001020,
     True.intro⟩

public theorem win_1089_44000008100 : Winning 29 0x1089 0x44000008100 :=
  nodePacked 22 1 false
    [(0x202000000006666, .force 52 37 (.force 60 41 (.force 40 20 (.force 44 28 (.force 48 56 (.fork 32 16 36)))))),
    (0xe5edb99bfdbf0810, .force 1 2 (.force 9 6 (.force 13 5 (.force 37 52 (.force 25 49 (.fork 41 57 60)))))),
    (0x10002000000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 41 60 (.force 21 61 (.force 23 20 (.force 25 57 (.force 29 17 (.fork 63 43 46))))))))),
    (0x1000020000000000, .force 1 2 (.force 6 9 (.force 4 5 (.force 52 37 (.force 36 20 (.force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))))))))]
    [25, 34, 46, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_22004001800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_22200001800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_222000001800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_100022000001800,
     True.intro⟩

public theorem win_1089_44000008200 : Winning 29 0x1089 0x44000008200 :=
  nodePacked 22 1 false
    [(0xe70fb89bfd0f6006, .force 4 8 (.force 5 6 (.force 37 52 (.force 21 53 (.force 20 23 (.fork 60 40 41)))))),
    (0x8e0000000a00570, .force 52 37 (.force 60 41 (.force 44 28 (.force 48 56 (.force 32 16 (.fork 36 24 40)))))),
    (0x10002100800, .force 1 2 (.force 37 52 (.force 41 60 (.force 21 61 (.force 5 53 (.fork 4 6 8)))))),
    (0x2000000000, .force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48)))))),
    (0x1000020000000000, .force 1 2 (.force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))))))),
    (0x10000000000000, .force 2 1 (.force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_22200001400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_222000001400,
     True.intro⟩

public theorem win_1089_44400000800 : Winning 29 0x1089 0x44400000800 :=
  nodePacked 46 1 false
    [(0xffffbbbbffffe006, .force 6 9 (.fork 4 5 8)),
    (0x110, .force 9 6 (.force 1 2 (.force 13 5 (.force 29 63 (.force 45 61 (.force 44 47 (.force 60 28 (.fork 15 14 30))))))))]
    [5, 6, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_29081_22200840,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_29081_22200820,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_29081_22200c00,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_29081_22200a00,
     True.intro⟩

public theorem win_1089_44400008000 : Winning 29 0x1089 0x44400008000 :=
  nodePacked 46 1 false
    [(0xffffbbbbffff6c06, .force 6 9 (.fork 4 5 8)),
    (0x10, .force 6 9 (.force 2 1 (.force 14 10 (.force 62 30 (.force 63 29 (.force 23 43 (.force 60 61 (.force 40 20 (.force 55 39 (.force 51 59 (.force 54 57 (.force 58 50 (.fork 53 48 52))))))))))))),
    (0x100, .force 9 6 (.force 1 2 (.force 13 5 (.force 29 63 (.force 61 45 (.force 41 21 (.force 25 57 (.force 37 49 (.fork 22 52 60)))))))))]
    [5, 6, 9] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_29081_22200048,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_29081_22200028,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_29081_22200408,
     True.intro⟩

public theorem win_1089_80000400012 : Winning 29 0x1089 0x80000400012 :=
  nodePacked 63 2 false
    [(0x27ff07ff07bf0764, .force 46 29 (.force 15 11 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0x800000000008800, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.force 47 45 (.force 32 37 (.force 36 40 (.fork 48 16 24))))))))))),
    (0x5000700070006000, .force 42 21 (.force 15 11 (.force 47 31 (.force 37 32 (.force 26 48 (.fork 10 5 58)))))),
    (0x800088000000, .force 42 21 (.force 9 6 (.force 46 29 (.force 38 34 (.force 25 51 (.force 8 59 (.fork 11 10 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_80000400042 : Winning 29 0x1089 0x80000400042 :=
  nodePacked 38 2 false
    [(0x7f77b3bbed95ee24, .force 4 8 (.force 21 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x80804404102a0110, .force 15 11 (.force 14 13 (.force 26 50 (.force 48 37 (.force 25 51 (.fork 24 27 36)))))),
    (0x8000002000000, .force 15 11 (.force 14 13 (.force 4 8 (.force 21 55 (.force 26 50 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_80000400810 : Winning 29 0x1089 0x80000400810 :=
  nodePacked 17 1 false
    [(0x2, .force 51 34 (.force 19 35 (.force 16 18 (.force 32 48 (.force 25 38 (.force 21 29 (.force 26 31 (.force 27 24 (.force 39 15 (.force 55 23 (.fork 63 42 59))))))))))),
    (0x4, .force 51 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 21 29 (.force 33 48 (.force 1 49 (.force 41 61 (.fork 9 6 57))))))))),
    (0xf7f2f7f8f7b0e760, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0xd0005000d0000, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61))))))),
    (0x200000000, .force 1 2 (.force 51 34 (.force 25 38 (.force 21 29 (.force 35 19 (.force 41 61 (.fork 9 6 57)))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21089_80008400810,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21089_800080000400810,
     True.intro⟩

public theorem win_1089_80000400820 : Winning 29 0x1089 0x80000400820 :=
  nodePacked 51 1 false
    [(0x77b7b3bbd59de606, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0x8040444022200150, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_4044000000000018,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_4440000000000018,
     True.intro⟩

public theorem win_1089_80000400840 : Winning 29 0x1089 0x80000400840 :=
  nodePacked 48 1 false
    [(0xe0006000e0006, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0xf7b0f7b8f7b0e730, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))]
    [27, 38, 54, 59] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_4044000000000088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_4040000000008088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_4040000000000888,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_4440000000000088,
     True.intro⟩

public theorem win_1089_80000400c00 : Winning 29 0x1089 0x80000400c00 :=
  nodePacked 51 1 false
    [(0x77b7b3bbd59de226, .force 8 4 (.force 17 34 (.force 25 38 (.force 21 29 (.fork 42 59 63))))),
    (0x8040444022200050, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x100, .force 9 6 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x20000, .force 4 8 (.force 9 6 (.force 38 25 (.force 21 55 (.force 2 1 (.force 42 63 (.force 34 46 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))))]
    [27, 34, 59] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_40c4000000000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_40c0000080000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_44c0000000000008,
     True.intro⟩

public theorem win_1089_80000408010 : Winning 29 0x1089 0x80000408010 :=
  nodePacked 17 1 false
    [(0x2, .force 51 34 (.force 25 38 (.force 21 29 (.force 19 35 (.force 16 18 (.force 26 31 (.force 24 27 (.fork 48 32 36)))))))),
    (0x4, .force 51 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 21 29 (.force 33 48 (.force 1 49 (.force 41 61 (.fork 9 6 57))))))))),
    (0xfff2f778f7b06f60, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0xc0085080d0000, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61))))))),
    (0x1000200000000, .force 1 2 (.force 51 34 (.force 25 38 (.force 21 29 (.force 35 19 (.force 41 61 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_80000408020 : Winning 29 0x1089 0x80000408020 :=
  nodePacked 51 1 false
    [(0x77b7b3bbdd9d6e06, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0x8840444022200150, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_80000408040 : Winning 29 0x1089 0x80000408040 :=
  nodePacked 38 1 false
    [(0x7777b33fd59d6e26, .force 4 8 (.force 21 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8880440028200110, .force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x20000, .force 4 8 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 34 46 (.force 35 44 (.fork 51 19 25)))))))),
    (0x8002000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 34 46 (.force 35 44 (.fork 51 17 19))))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_8000002008000028,
     True.intro⟩

public theorem win_1089_80000408100 : Winning 29 0x1089 0x80000408100 :=
  nodePacked 51 1 false
    [(0x7002b04040006, .force 38 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 4 55 (.fork 6 5 9)))))),
    (0xfff0f7d0fbb16e70, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x400020000, .force 6 9 (.force 4 5 (.force 1 2 (.force 38 25 (.force 21 55 (.force 41 61 (.fork 35 19 44))))))),
    (0x80000, .force 17 34 (.force 1 2 (.force 49 33 (.force 50 48 (.force 9 6 (.force 13 5 (.fork 25 37 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_80000408200 : Winning 29 0x1089 0x80000408200 :=
  nodePacked 51 1 false
    [(0x77b7b3bbdd9d6c26, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0x8840444022200150, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_80008400040 : Winning 29 0x1089 0x80008400040 :=
  nodePacked 38 1 false
    [(0x7777b3bbf59de626, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x8880440000200110, .force 11 15 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49))))))),
    (0x20000, .force 4 8 (.force 2 1 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 33 48 (.force 35 32 (.fork 51 19 25))))))))),
    (0x2000000, .force 4 8 (.force 2 1 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 33 48 (.force 35 32 (.fork 51 17 19))))))))),
    (0x8000400000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.force 32 36 (.force 16 48 (.force 26 31 (.fork 11 15 56)))))))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_82008000820,
     True.intro⟩

public theorem win_1089_80008400800 : Winning 29 0x1089 0x80008400800 :=
  nodePacked 59 1 false
    [(0xf7fff7fff7bfe006, .force 4 8 (.fork 6 5 9)),
    (0x620, .force 2 1 (.force 8 4 (.force 25 42 (.force 51 38 (.force 34 17 (.force 35 19 (.force 18 50 (.fork 33 32 48)))))))),
    (0x100, .force 2 1 (.force 6 9 (.force 10 14 (.fork 5 4 15))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_224600000_8002000040020002,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_224600000_8002000080020002,
     True.intro⟩

public theorem win_1089_100000408010 : Winning 29 0x1089 0x100000408010 :=
  nodePacked 63 1 false
    [(0x6000a00000000006, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x1dbf09bbdd9d6d20, .force 9 6 (.force 29 46 (.force 21 42 (.force 25 17 (.force 41 57 (.fork 1 2 61)))))),
    (0x240024002200240, .force 46 29 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x400420020000, .force 42 21 (.force 6 9 (.force 2 1 (.force 10 14 (.force 23 43 (.force 55 39 (.force 51 59 (.force 25 38 (.force 26 58 (.force 27 24 (.fork 19 31 35))))))))))),
    (0x40000000000, .force 46 29 (.force 2 1 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_100000408020 : Winning 29 0x1089 0x100000408020 :=
  nodePacked 51 1 false
    [(0x7777abbbed956e46, .force 4 8 (.force 38 25 (.force 21 55 (.force 34 17 (.fork 42 46 63))))),
    (0x8880444012200110, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x4000a0000, .force 1 2 (.force 25 38 (.force 8 4 (.force 42 59 (.force 21 63 (.force 41 61 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_100000408040 : Winning 29 0x1089 0x100000408040 :=
  nodePacked 38 1 false
    [(0x77776737f51f6e26, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x8880888008a00110, .force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x802000000, .force 4 8 (.force 2 1 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 48 33 (.force 16 32 (.fork 17 19 51)))))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_8000002000010028,
     True.intro⟩

public theorem win_1089_100000408100 : Winning 29 0x1089 0x100000408100 :=
  nodePacked 63 1 false
    [(0x80000000002c32, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x7f776337f71f4004, .force 6 9 (.force 4 5 (.force 23 43 (.force 55 39 (.fork 21 38 42))))),
    (0x4000200240, .force 46 29 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x88000800000, .force 6 9 (.force 4 5 (.force 21 42 (.force 38 55 (.force 29 46 (.fork 25 17 51)))))),
    (0x8800808000000, .force 6 9 (.force 4 5 (.force 21 42 (.force 23 43 (.fork 55 38 39))))),
    (0x40000000000, .force 46 29 (.force 6 9 (.force 4 5 (.force 23 43 (.force 55 39 (.force 38 21 (.fork 51 25 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_100000408200 : Winning 29 0x1089 0x100000408200 :=
  nodePacked 51 1 false
    [(0x70023040c2026, .force 8 4 (.force 17 34 (.force 25 38 (.force 21 29 (.fork 42 59 63))))),
    (0xfff0efd0fbb14d50, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0xc00020000, .force 4 8 (.force 5 6 (.force 38 25 (.force 21 55 (.force 37 53 (.force 36 39 (.force 48 24 (.force 32 16 (.fork 42 47 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_124000000002 : Winning 29 0x1089 0x124000000002 :=
  nodePacked 35 2 false
    [(0xdfffedb7ffdfec04, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 15 11 (.force 51 19 (.force 39 27 (.force 43 47 (.fork 23 55 63)))))]
    [21, 61] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_18109_20084200002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_18109_2000000084200002,
     True.intro⟩

public theorem win_1089_124004000000 : Winning 29 0x1089 0x124004000000 :=
  nodePacked 35 1 false
    [(0xfefbedb7fbffa406, .force 4 8 (.fork 6 5 9)),
    (0x100000000000370, .force 11 15 (.force 2 1 (.force 51 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))))]
    [11, 14, 50] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_18109_4084200010,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_18109_4084204000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_18109_4004084200000,
     True.intro⟩

public theorem win_1089_200000408020 : Winning 29 0x1089 0x200000408020 :=
  nodePacked 21 1 false
    [(0x6f37d30fb71f6e06, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x80088000800110, .force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61)))))),
    (0x48003008000040, .force 4 8 (.force 63 42 (.force 23 43 (.fork 55 38 39)))),
    (0x4000000000, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 17 29 (.force 41 57 (.fork 1 2 61))))))),
    (0x8000000000000000, .force 1 2 (.force 4 8 (.force 6 9 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_200040408020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_1000200000408020,
     True.intro⟩

public theorem win_1089_200000408040 : Winning 29 0x1089 0x200000408040 :=
  nodePacked 38 1 false
    [(0x67779bbbad956e26, .force 51 25 (.force 4 8 (.force 34 17 (.force 21 55 (.fork 42 46 63))))),
    (0x8880440010200110, .force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x4020a0000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 44 28 35)))))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_2200040028,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_1002000040028,
     True.intro⟩

public theorem win_1089_200000408100 : Winning 29 0x1089 0x200000408100 :=
  nodePacked 38 1 false
    [(0x800000002, .force 51 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 4 55 (.fork 6 5 9)))))),
    (0x40030407000f0004, .force 6 9 (.force 4 5 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59)))))),
    (0xa7f4dbb0bdb06e70, .force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))),
    (0x2000000, .force 6 9 (.force 4 5 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28))))))))),
    (0x808000000000000, .force 6 9 (.force 4 5 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_2200040108,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_1002000040108,
     True.intro⟩

public theorem win_1089_200000408200 : Winning 29 0x1089 0x200000408200 :=
  nodePacked 51 1 false
    [(0x3002b040d0006, .force 25 38 (.force 8 4 (.force 42 59 (.force 17 34 (.fork 21 29 63))))),
    (0xeff4dfd0bbb06d70, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_10104800000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_10124000000008,
     True.intro⟩

end TicTacToe.Qubic
