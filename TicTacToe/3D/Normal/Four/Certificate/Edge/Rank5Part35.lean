module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_204008009_101044000000400 : Winning 28 0x204008009 0x101044000000400 :=
  nodePacked 51 1 false
    [(0xeee6fbb0fbf57bf6, .force 34 17 (.fork 35 19 32)),
    (0x20000, .force 35 19 (.force 39 27 (.force 43 47 (.force 7 11 (.fork 23 55 63))))),
    (0x900080000, .force 1 2 (.fork 17 34 49))]
    [34, 52, 60] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2002618000_8000004080488,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2002618000_408000004000488,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2002618000_8040004000488,
     True.intro⟩

public theorem win_204008009_1001044000000400 : Winning 28 0x204008009 0x1001044000000400 :=
  nodePacked 51 1 false
    [(0xeee6fbb0fbf57bf6, .force 34 17 (.fork 35 19 32)),
    (0x20000, .force 35 19 (.force 39 27 (.force 43 47 (.force 7 11 (.fork 23 55 63))))),
    (0x900080000, .force 1 2 (.fork 17 34 49))]
    [34, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2002618000_8040004080088,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2002618000_408040004000088,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2002618000_8040004000488,
     True.intro⟩

public theorem win_20400800a_22000002804 : Winning 28 0x20400800a 0x22000002804 :=
  nodePacked 51 0 false
    [(0xfff0fdddfbf957f1, .force 49 17 (.fork 48 18 50)),
    (0x20000, .force 27 39 (.force 25 24 (.force 38 12 (.force 50 14 (.fork 48 18 49))))),
    (0x5000000040000, .force 35 19 (.force 34 32 (.fork 17 0 49)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_502001009_144800010100,
     True.intro⟩

public theorem win_20400800a_22000010804 : Winning 28 0x20400800a 0x22000010804 :=
  nodePacked 51 0 false
    [(0xd000a2001, .force 27 39 (.force 25 24 (.force 38 12 (.force 50 14 (.fork 48 18 49))))),
    (0xfff5fdd0f9f457f0, .force 35 19 (.force 17 49 (.fork 34 0 32))),
    (0x2000002000000, .force 39 27 (.force 18 48 (.force 35 19 (.force 34 32 (.force 0 17 (.force 10 5 (.force 43 47 (.force 42 58 (.fork 63 21 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400800a_22000020804 : Winning 28 0x20400800a 0x22000020804 :=
  nodePacked 12 0 false
    [(0xfffffdddfbfd0191, .force 9 6 (.fork 13 5 14)),
    (0x660, .force 14 13 (.force 38 50 (.force 25 51 (.force 24 27 (.fork 48 18 36))))),
    (0x6000, .force 6 9 (.force 48 18 (.force 24 36 (.force 25 27 (.force 38 51 (.force 22 54 (.force 28 19 (.force 16 20 (.force 31 21 (.force 29 30 (.fork 63 46 47)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400800a_22000040804 : Winning 28 0x20400800a 0x22000040804 :=
  nodePacked 51 0 false
    [(0x840900090001, .force 27 39 (.force 25 24 (.force 38 12 (.force 50 14 (.fork 49 17 48))))),
    (0xfff179d0fbf077f0, .force 35 19 (.force 34 32 (.fork 17 0 49))),
    (0x2000000020000, .force 19 35 (.force 27 39 (.force 31 23 (.force 21 16 (.force 25 24 (.force 38 12 (.force 55 4 (.fork 63 47 59))))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_502001009_44000070100,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_502001009_440000b0100,
     True.intro⟩

public theorem win_20400800a_22000080804 : Winning 28 0x20400800a 0x22000080804 :=
  nodePacked 12 0 false
    [(0xfffffdddfbf70191, .force 9 6 (.fork 13 5 14)),
    (0x660, .force 49 17 (.force 14 13 (.force 50 38 (.fork 48 18 51)))),
    (0x6000, .force 18 48 (.force 30 22 (.force 60 45 (.force 28 44 (.force 29 31 (.force 17 49 (.force 25 21 (.force 27 24 (.fork 51 38 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400800a_22002000804 : Winning 28 0x20400800a 0x22002000804 :=
  nodePacked 9 0 false
    [(0xffdffdddf9df0591, .force 13 5 (.fork 12 6 14)),
    (0x20, .force 12 6 (.force 14 13 (.force 49 17 (.force 48 18 (.fork 50 38 51))))),
    (0x5040, .force 13 5 (.force 17 49 (.force 18 48 (.force 19 16 (.force 30 22 (.force 45 60 (.force 29 61 (.force 51 35 (.force 27 39 (.fork 31 23 28)))))))))),
    (0x2000, .force 49 17 (.force 6 12 (.force 48 18 (.force 50 51 (.force 38 14 (.force 54 22 (.force 58 62 (.force 42 10 (.force 63 53 (.force 31 47 (.fork 21 0 16))))))))))),
    (0x20000000200000, .force 12 6 (.fork 13 5 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400800a_22400040800 : Winning 28 0x20400800a 0x22400040800 :=
  nodePacked 50 0 false
    [(0x541800002725, .force 38 14 (.force 49 17 (.force 51 48 (.force 27 39 (.fork 25 12 24))))),
    (0xfffba901fbfb00d0, .force 14 38 (.force 0 2 (.force 5 10 (.fork 13 9 12)))),
    (0xc000005000, .force 0 2 (.force 10 5 (.force 42 58 (.force 21 63 (.force 49 17 (.force 16 31 (.fork 48 32 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400800a_1022000000804 : Winning 28 0x20400800a 0x1022000000804 :=
  nodePacked 51 0 false
    [(0x2000400020001, .force 19 35 (.force 27 39 (.force 31 23 (.force 25 24 (.force 28 22 (.force 30 29 (.force 60 45 (.fork 12 38 44)))))))),
    (0xfff479d0fbf477f0, .force 35 19 (.force 34 32 (.fork 17 0 49))),
    (0x840900090000, .force 27 39 (.force 17 49 (.force 25 24 (.force 0 34 (.force 5 10 (.force 9 13 (.fork 12 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400800a_1022400000800 : Winning 28 0x20400800a 0x1022400000800 :=
  nodePacked 12 0 false
    [(0xfffefdd9fbff0595, .force 9 6 (.fork 13 5 14)),
    (0x20, .force 6 9 (.force 14 13 (.fork 2 0 10))),
    (0x40, .force 13 14 (.force 5 9 (.fork 0 2 10))),
    (0x6200, .force 0 2 (.force 8 4 (.force 10 5 (.force 42 58 (.force 25 59 (.force 27 24 (.fork 51 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400800a_2022000000804 : Winning 28 0x20400800a 0x2022000000804 :=
  nodePacked 25 0 false
    [(0xf7f8f509f0fb0191, .force 24 27 (.force 48 18 (.force 12 36 (.force 9 6 (.fork 13 5 14))))),
    (0x805000000040020, .force 27 24 (.force 51 39 (.force 19 35 (.force 31 23 (.force 21 16 (.force 29 17 (.fork 28 22 30))))))),
    (0xd401007640, .force 18 48 (.force 22 30 (.force 19 28 (.force 16 17 (.force 31 21 (.force 23 27 (.fork 63 43 47))))))),
    (0x80008000000, .force 18 48 (.force 22 30 (.force 19 28 (.force 51 35 (.force 17 16 (.force 0 34 (.force 5 10 (.force 9 13 (.fork 12 6 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400800a_4022000000804 : Winning 28 0x20400800a 0x4022000000804 :=
  nodePacked 51 0 false
    [(0x2840500020001, .force 18 48 (.force 27 39 (.force 22 30 (.force 25 24 (.fork 19 28 35))))),
    (0xfff179d0fbf177f0, .force 35 19 (.force 34 32 (.fork 17 0 49))),
    (0x800080000, .force 18 48 (.force 27 39 (.force 25 24 (.force 30 22 (.force 45 60 (.force 17 49 (.force 29 21 (.force 13 61 (.fork 12 14 38)))))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_502001009_440000b0100,
     True.intro⟩

public theorem win_20400800a_8022000000804 : Winning 28 0x20400800a 0x8022000000804 :=
  nodePacked 12 0 false
    [(0xfff7fdddfbff0191, .force 9 6 (.fork 13 5 14)),
    (0x6660, .force 48 18 (.force 24 36 (.force 17 49 (.force 25 27 (.force 21 29 (.force 16 31 (.force 0 32 (.force 8 4 (.fork 42 59 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008404_4222000000001 : Winning 28 0x204008404 0x4222000000001 :=
  nodePacked 3 1 false
    [(0xfffbddddfbff2022, .force 6 14 (.force 9 12 (.fork 11 7 8))),
    (0x5bd0, .force 18 48 (.force 22 30 (.fork 42 58 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008408_d00020001 : Winning 28 0x204008408 0xd00020001 :=
  nodePacked 51 1 false
    [(0xfff6ffd0fbf97bf6, .fork 48 18 37),
    (0x2000040000, .force 27 39 (.force 11 7 (.force 43 59 (.force 42 58 (.fork 41 40 56)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_20c008009_b000400020002,
     True.intro⟩

public theorem win_204008408_88d00000000 : Winning 28 0x204008408 0x88d00000000 :=
  nodePacked 47 0 false
    [(0xfffe7750fbfb7bf7, .fork 48 18 37),
    (0x1002000040000, .force 63 31 (.force 42 58 (.fork 0 5 21)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008408_808d00000000 : Winning 28 0x204008408 0x808d00000000 :=
  nodePacked 43 0 false
    [(0xfffe7350fbfb7bf7, .fork 48 18 37),
    (0x1002000040000, .force 42 58 (.force 0 5 (.fork 63 21 23))),
    (0x40000000000, .force 37 48 (.force 11 7 (.fork 41 45 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008408_1000d00000001 : Winning 28 0x204008408 0x1000d00000001 :=
  nodePacked 16 1 false
    [(0xeee6ddd0bbbc7376, .force 11 7 (.force 41 56 (.force 60 22 (.fork 45 30 37)))),
    (0x880, .force 31 21 (.force 42 58 (.force 63 47 (.force 43 23 (.force 41 40 (.force 45 37 (.fork 60 22 30))))))),
    (0x1110222040400000, .force 7 11 (.force 31 21 (.force 42 58 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))))]
    [17, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204018408_1000d00020001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204018408_9000d00000001,
     True.intro⟩

public theorem win_204008408_8000d00000001 : Winning 28 0x204008408 0x8000d00000001 :=
  nodePacked 17 1 false
    [(0xfff6ffd0fbf97bf6, .fork 48 18 37),
    (0x2000040000, .force 1 49 (.force 11 7 (.force 9 8 (.force 12 6 (.fork 13 5 14)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204028408_9000d00000001,
     True.intro⟩

public theorem win_204008801_801000000040028 : Winning 28 0x204008801 0x801000000040028 :=
  nodePacked 21 1 false
    [(0x77fe7bfd7bd077d6, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 41 56 (.force 1 61 (.force 17 49 (.force 51 34 (.force 27 39 (.fork 25 24 29)))))),
    (0xa0000, .force 63 42 (.fork 31 16 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400c001_100000004002c : Winning 28 0x20400c001 0x100000004002c :=
  nodePacked 51 1 false
    [(0xfff6ff39f0f00fd2, .force 34 17 (.force 27 39 (.force 25 24 (.fork 12 13 38)))),
    (0x800b003000, .force 34 17 (.force 32 35 (.force 38 50 (.force 42 46 (.force 47 37 (.fork 63 21 31)))))),
    (0xb0000, .force 27 39 (.force 25 24 (.fork 12 13 38))),
    (0x400000000, .force 50 38 (.force 27 39 (.force 25 24 (.force 12 13 (.force 8 4 (.force 42 59 (.force 58 10 (.force 62 54 (.force 46 30 (.fork 63 21 29)))))))))),
    (0x4000000000, .force 27 39 (.force 25 24 (.force 12 13 (.force 8 4 (.force 42 59 (.force 21 63 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400c001_100000004040c : Winning 28 0x20400c001 0x100000004040c :=
  nodePacked 51 1 false
    [(0xfff6ff39f0f00bf2, .force 34 17 (.force 27 39 (.force 25 24 (.fork 12 13 38)))),
    (0x800b003000, .force 34 17 (.force 32 35 (.force 38 50 (.force 42 46 (.force 47 37 (.fork 63 21 31)))))),
    (0xb0000, .force 27 39 (.force 25 24 (.fork 12 13 38))),
    (0x400000000, .force 50 38 (.force 27 39 (.force 24 25 (.force 12 13 (.force 8 4 (.force 40 56 (.force 60 20 (.force 30 45 (.force 54 57 (.fork 62 46 58)))))))))),
    (0x4000000000, .force 27 39 (.force 25 24 (.force 12 13 (.force 8 4 (.force 42 59 (.force 21 63 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400c001_500000004000c : Winning 28 0x20400c001 0x500000004000c :=
  nodePacked 34 1 false
    [(0xfff2ff39f0f00ff2, .force 51 17 (.force 12 13 (.force 27 39 (.fork 25 24 38)))),
    (0xc00b0b3000, .force 10 5 (.force 42 58 (.force 63 21 (.force 47 31 (.fork 32 35 37)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_602003008_b000000020003,
     True.intro⟩

public theorem win_20400c001_2100000004000c : Winning 28 0x20400c001 0x2100000004000c :=
  nodePacked 51 1 false
    [(0x7bd2bbb9fbf03bd2, .force 34 17 (.force 38 50 (.force 42 46 (.fork 10 5 58)))),
    (0x4440000000420, .force 34 17 (.force 27 39 (.force 25 24 (.fork 12 13 38)))),
    (0x4000b0000, .force 50 38 (.force 27 39 (.force 25 24 (.force 12 13 (.force 8 4 (.force 42 59 (.fork 10 5 58))))))),
    (0x4000000000, .force 10 5 (.force 27 39 (.force 24 25 (.force 12 13 (.force 8 4 (.force 56 40 (.fork 11 9 41)))))))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5004281000_800000012500100,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5004281000_800040012500000,
     True.intro⟩

public theorem win_20400c001_40100000004000c : Winning 28 0x20400c001 0x40100000004000c :=
  nodePacked 51 1 false
    [(0x7bd2ffb9f9fb0ff2, .force 12 13 (.fork 38 25 50)),
    (0x2003000, .force 10 5 (.force 34 17 (.force 32 35 (.force 38 50 (.force 42 46 (.force 47 37 (.fork 63 21 31))))))),
    (0x400000000, .force 50 38 (.force 10 5 (.force 27 39 (.force 24 25 (.force 12 13 (.force 8 4 (.force 56 40 (.fork 11 9 41)))))))),
    (0x4004000000000, .force 34 17 (.force 10 5 (.force 27 39 (.force 24 25 (.force 12 13 (.force 8 4 (.force 56 40 (.fork 11 9 41))))))))]
    [53, 63] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5004281000_800000012500100,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5004281000_40012500100,
     True.intro⟩

public theorem win_20400c001_800100000004000c : Winning 28 0x20400c001 0x800100000004000c :=
  nodePacked 51 1 false
    [(0x7bd2b3b9fb703bd2, .force 10 5 (.force 34 17 (.force 38 50 (.fork 42 46 58)))),
    (0x4440000000420, .force 34 17 (.force 27 39 (.force 25 24 (.fork 12 13 38)))),
    (0x4000b0000, .force 50 38 (.force 27 39 (.force 25 24 (.force 12 13 (.force 8 4 (.force 42 59 (.fork 10 5 58))))))),
    (0x4000000000, .force 10 5 (.force 27 39 (.force 24 25 (.force 12 13 (.force 8 4 (.force 56 40 (.fork 11 9 41)))))))]
    [23, 43, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5004281000_4000040012500000,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5004281000_40012500004,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5004281000_800040012500000,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5004281000_40012500100,
     True.intro⟩

public theorem win_204200003_200040448000 : Winning 28 0x204200003 0x200040448000 :=
  nodePacked 60 2 false
    [(0xfffd9fdbb9b7ffc, .force 61 41 (.fork 63 42 62)),
    (0xe000060000000000, .force 17 49 (.force 34 51 (.force 32 35 (.fork 16 31 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204200003_1000000040448000 : Winning 28 0x204200003 0x1000000040448000 :=
  nodePacked 45 2 false
    [(0xcfffddddbb9b7ffc, .fork 41 37 61),
    (0x2000022000000000, .force 3 2 (.force 16 31 (.force 32 48 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20420a000_2002000024002 : Winning 28 0x20420a000 0x2002000024002 :=
  nodePacked 22 0 false
    [(0xaef0bdddbb991775, .force 18 30 (.force 3 48 (.force 11 7 (.fork 41 56 60)))),
    (0x510d420000000888, .force 30 18 (.force 23 20 (.force 31 16 (.force 19 27 (.fork 28 25 29))))),
    (0x40040000, .force 23 20 (.force 31 16 (.force 19 27 (.force 63 47 (.force 3 43 (.force 11 7 (.fork 41 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204220001_1001000000440008 : Winning 28 0x204220001 0x1001000000440008 :=
  nodePacked 41 1 false
    [(0x2000000000002, .force 42 63 (.force 37 45 (.force 32 47 (.fork 34 35 51)))),
    (0xceecfdfdfb99fff4, .fork 1 49 61),
    (0x2010000000000000, .force 56 11 (.force 49 1 (.force 25 29 (.fork 37 13 45))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2002408060_1000020010001208,
     True.intro⟩

public theorem win_204220001_1001020000040008 : Winning 28 0x204220001 0x1001020000040008 :=
  nodePacked 22 1 false
    [(0xeeeefdfd4000fff6, .force 31 16 (.force 23 20 (.force 19 27 (.fork 25 28 29)))),
    (0x99990000, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x22000000, .force 1 49 (.force 23 20 (.force 31 16 (.force 27 19 (.force 51 34 (.force 15 39 (.fork 63 42 47)))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204620001_1011020000040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204620001_1101020000040008,
     True.intro⟩

public theorem win_204220001_1011000000040008 : Winning 28 0x204220001 0x1011000000040008 :=
  nodePacked 56 1 false
    [(0x2002000000008882, .force 25 29 (.force 24 27 (.force 8 40 (.fork 42 59 63)))),
    (0xceecfdfdfbd97774, .force 41 11 (.fork 1 49 61))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2000488220_8000802001048,
     True.intro⟩

public theorem win_204220001_1101000000040008 : Winning 28 0x204220001 0x1101000000040008 :=
  nodePacked 52 1 false
    [(0x66e2b9b9d999eee2, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x880c444400001114, .force 16 31 (.force 25 29 (.force 24 27 (.force 28 20 (.force 49 1 (.force 37 13 (.fork 22 7 19))))))),
    (0x22000000, .force 1 49 (.force 41 61 (.force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.fork 37 45 53)))))))]
    [22, 41] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008c04008_800c00000b000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008c04008_800800200b000,
     True.intro⟩

public theorem win_204400009_4004000044004 : Winning 28 0x204400009 0x4004000044004 :=
  nodePacked 34 1 false
    [(0xfff3ffb0fbb1bbb2, .force 35 32 (.fork 51 17 19)),
    (0x80009000a0000, .force 41 60 (.force 11 56 (.force 15 7 (.fork 37 45 48))))]
    [6, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_602200009_2002000022022,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_602200009_2002000022202,
     True.intro⟩

public theorem win_20440000c_d00020001 : Winning 28 0x20440000c 0xd00020001 :=
  nodePacked 51 1 false
    [(0xfff6fff0bbb8fff2, .fork 18 30 48),
    (0x40040000, .force 41 60 (.force 11 56 (.force 15 7 (.fork 37 45 48))))]
    [16, 48] (by decide +kernel)
    ⟨moveForcesPacked 48 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2000208419_7264),
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204480009_b000400020002,
     True.intro⟩

public theorem win_20440000c_1000d00000001 : Winning 28 0x20440000c 0x1000d00000001 :=
  nodePacked 16 1 false
    [(0xfff6ffe02000eff2, .force 21 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30))))),
    (0x109b981000, .force 30 18 (.force 62 42 (.force 14 46 (.force 38 50 (.fork 6 10 54))))),
    (0x40240000, .force 41 60 (.force 56 11 (.force 42 62 (.force 40 43 (.force 8 24 (.force 59 25 (.fork 58 10 57)))))))]
    [17, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20441000c_1000d00020001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20441000c_9000d00000001,
     True.intro⟩

public theorem win_20440000c_8000d00000001 : Winning 28 0x20440000c 0x8000d00000001 :=
  nodePacked 17 1 false
    [(0xfff6fff0bbb8fff2, .fork 18 30 48),
    (0x40010000, .force 48 18 (.force 41 60 (.fork 37 15 45))),
    (0x40000, .force 41 60 (.force 11 56 (.force 15 7 (.fork 37 45 48))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20442000c_9000d00000001,
     True.intro⟩

public theorem win_204400048_26000040800 : Winning 28 0x204400048 0x26000040800 :=
  nodePacked 2 0 false
    [(0xbbffe905fbbbb3b3, .force 10 14 (.fork 42 58 62)),
    (0x4400, .force 0 1 (.force 42 62 (.force 21 63 (.force 16 31 (.force 20 23 (.force 28 24 (.force 60 40 (.fork 12 9 44)))))))),
    (0x4400040000000000, .force 0 1 (.force 10 14 (.force 5 15 (.force 4 7 (.fork 12 8 9)))))]
    [35, 36, 39, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20440004c_26800040800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20440004c_27000040800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20440004c_2e000040800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20440004c_126000040800,
     True.intro⟩

public theorem win_204400048_26040000800 : Winning 28 0x204400048 0x26040000800 :=
  nodePacked 35 0 false
    [(0xf7f6f50500b365b7, .force 19 51 (.force 25 28 (.force 48 18 (.force 24 27 (.fork 12 9 36))))),
    (0x8000800bb089200, .force 18 48 (.force 34 32 (.force 2 50 (.force 10 14 (.fork 42 58 62))))),
    (0x40000, .force 19 51 (.force 25 28 (.force 32 34 (.force 24 27 (.force 12 9 (.force 36 48 (.force 40 44 (.force 8 56 (.force 0 4 (.force 2 1 (.fork 42 59 62))))))))))),
    (0x1000000000000, .force 51 19 (.force 34 32 (.force 9 12 (.force 0 17 (.force 2 1 (.force 42 62 (.fork 10 14 58))))))),
    (0x8000000000000, .force 48 18 (.force 32 34 (.force 0 16 (.force 2 1 (.force 42 62 (.fork 10 14 58))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204c0000a_20022040200800,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204c0000a_22040200820,
     True.intro⟩

public theorem win_204400048_26800000800 : Winning 28 0x204400048 0x26800000800 :=
  nodePacked 44 0 false
    [(0xfffeed05bbbbf7b7, .fork 18 30 48),
    (0x40000, .force 12 9 (.force 28 60 (.force 25 19 (.force 24 27 (.force 16 20 (.force 31 21 (.force 29 30 (.force 36 48 (.force 63 46 (.force 15 47 (.force 14 13 (.force 10 2 (.force 40 32 (.force 42 58 (.fork 8 56 59))))))))))))))),
    (0x40000000, .force 12 9 (.force 28 60 (.force 25 19 (.force 48 18 (.fork 24 27 36))))),
    (0x1000000000000, .force 30 18 (.force 12 9 (.force 28 60 (.force 25 19 (.force 24 27 (.force 31 29 (.fork 16 20 21)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1806001200_126200004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1806001200_326000004000,
     True.intro⟩

public theorem win_204400048_27000000800 : Winning 28 0x204400048 0x27000000800 :=
  nodePacked 39 0 false
    [(0xfffeed05bbbbf7b7, .fork 18 30 48)]
    [18, 30, 35, 44, 48] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204c00028_20022000240800,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204c00028_20022040200800,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204c00028_20022000200802,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204c00028_2020022000200800,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204c00028_21022000200800,
     True.intro⟩

public theorem win_204400048_2e000000800 : Winning 28 0x204400048 0x2e000000800 :=
  nodePacked 36 0 false
    [(0xfffeed05bbbbf7b7, .fork 18 30 48),
    (0x40000, .force 12 9 (.force 24 48 (.force 25 27 (.force 28 19 (.force 16 20 (.force 31 21 (.force 29 30 (.force 44 60 (.force 63 46 (.force 15 47 (.force 14 13 (.force 10 2 (.force 40 32 (.force 42 58 (.fork 8 56 59))))))))))))))),
    (0x40000000, .force 48 18 (.fork 12 9 24))]
    [35, 44, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1204400048_2e800000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1204400048_12e000000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1204400048_102e000000800,
     True.intro⟩

public theorem win_204400048_126000000800 : Winning 28 0x204400048 0x126000000800 :=
  nodePacked 35 0 false
    [(0xfffeed05bbbbf7b7, .fork 18 30 48),
    (0x40000, .force 19 51 (.force 25 28 (.force 27 24 (.force 12 9 (.force 23 31 (.force 63 43 (.force 29 46 (.fork 21 17 20)))))))),
    (0x40000000, .force 51 19 (.force 34 32 (.force 0 17 (.force 2 1 (.fork 18 48 50))))),
    (0x1000000000000, .force 51 19 (.force 34 32 (.force 0 17 (.force 2 1 (.fork 18 30 50)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204c0000a_2020022000200800,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204c0000a_2000022000200820,
     True.intro⟩

public theorem win_204400048_1026000000800 : Winning 28 0x204400048 0x1026000000800 :=
  nodePacked 25 0 false
    [(0xf7fee5050002f7b7, .force 24 27 (.force 28 19 (.force 16 20 (.force 30 18 (.fork 31 21 29))))),
    (0x40000, .force 12 9 (.force 19 28 (.force 27 24 (.force 23 31 (.force 63 43 (.force 29 46 (.fork 21 17 20))))))),
    (0x800080000100000, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x8a00000, .force 9 12 (.force 18 30 (.force 19 28 (.force 17 16 (.force 1 49 (.force 0 2 (.fork 51 34 35))))))),
    (0x1000000, .force 12 9 (.force 28 19 (.force 30 18 (.force 29 31 (.force 63 46 (.force 23 43 (.fork 21 17 20))))))),
    (0x60000000, .force 12 9 (.force 19 28 (.force 27 24 (.force 31 23 (.force 16 21 (.force 17 18 (.force 1 49 (.force 0 2 (.fork 51 34 35)))))))))]
    [16, 19, 28, 31, 35, 36, 39, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206400048_1026000010800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206400048_1026000080800,
     moveForcesPacked 12 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206401048_1026010000a00),
     moveForcesPacked 28 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 12 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 27 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21e401048_1026081080a00))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206400048_1026800000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206400048_1027000000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206400048_102e000000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206400048_1126000000800,
     True.intro⟩

public theorem win_204400440_1000001041008 : Winning 28 0x204400440 0x1000001041008 :=
  nodePacked 36 0 false
    [(0xffbaffadfabbabb3, .force 38 54 (.fork 14 2 50)),
    (0x4004, .force 42 58 (.force 38 54 (.force 34 46 (.force 37 39 (.fork 32 35 47))))),
    (0x44004000000000, .force 2 14 (.fork 42 58 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_204400440_1001000041008 : Winning 28 0x204400440 0x1001000041008 :=
  nodePacked 24 0 false
    [(0xffbaffadfabbabb3, .force 38 54 (.fork 14 2 50)),
    (0x44004000004004, .force 25 27 (.force 42 58 (.force 8 59 (.force 11 9 (.fork 56 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_205200001_90000000c0008 : Winning 28 0x205200001 0x90000000c0008 :=
  nodePacked 35 1 false
    [(0x6cb0e0f500026076, .force 16 31 (.force 20 28 (.force 40 60 (.force 56 8 (.force 41 11 (.fork 42 43 63)))))),
    (0x13401b0050d01d80, .force 25 27 (.force 31 16 (.force 17 29 (.force 32 34 (.force 49 1 (.force 37 13 (.fork 42 47 63))))))),
    (0x8000040000008200, .force 16 31 (.force 20 28 (.force 40 60 (.force 56 8 (.force 32 34 (.force 44 36 (.fork 41 11 38))))))),
    (0x8a000000, .force 42 63 (.force 58 10 (.force 34 32 (.force 38 46 (.force 41 44 (.force 56 11 (.fork 40 8 43))))))),
    (0x20000000, .force 16 31 (.force 32 34 (.force 42 63 (.force 47 37 (.force 43 39 (.force 40 41 (.fork 20 28 60)))))))]
    [16, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50a400008_90000000b0001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50a400008_d000000030001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50a400008_b000000030001,
     True.intro⟩

public theorem win_205200001_9000800040008 : Winning 28 0x205200001 0x9000800040008 :=
  nodePacked 19 1 false
    [(0xfff0fff57052fff6, .force 31 16 (.fork 27 23 25)),
    (0x80010000, .force 25 27 (.force 22 28 (.force 20 23 (.force 40 60 (.force 56 8 (.force 41 11 (.fork 42 43 63))))))),
    (0xa800000, .force 16 31 (.force 20 28 (.force 40 60 (.force 56 8 (.force 41 11 (.fork 42 43 63))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_205280001_b000800040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_205280001_d000800040008,
     True.intro⟩

public theorem win_205200001_b000000040008 : Winning 28 0x205200001 0xb000000040008 :=
  nodePacked 50 1 false
    [(0x3770bbb590d1aee6, .force 63 42 (.force 38 14 (.force 4 55 (.force 12 8 (.force 29 46 (.fork 25 17 27)))))),
    (0x40406a021110, .force 42 63 (.force 16 31 (.force 58 10 (.force 62 54 (.force 22 2 (.fork 20 23 28)))))),
    (0xc880040000004000, .force 16 31 (.force 20 28 (.force 40 60 (.force 56 8 (.force 41 11 (.force 61 1 (.force 45 37 (.force 29 13 (.fork 25 17 27)))))))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2000c08204_105b,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2000c08204_114b,
     True.intro⟩

public theorem win_205200001_d000000040008 : Winning 28 0x205200001 0xd000000040008 :=
  nodePacked 49 1 false
    [(0xa020002, .force 16 31 (.force 42 63 (.force 20 28 (.force 40 60 (.force 56 8 (.fork 41 11 43)))))),
    (0xfff0fff1d0d1fff0, .force 17 1 (.fork 25 27 29)),
    (0x20000000, .force 1 17 (.force 25 27 (.force 41 61 (.fork 37 13 45))))]
    [2, 19, 34, 35] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2000c08202_504d,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2000c08202_105d,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2000c08202_144d,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2000c08202_114d,
     True.intro⟩

public theorem win_206200100_111000000040008 : Winning 28 0x206200100 0x111000000040008 :=
  nodePacked 60 0 false
    [(0x1, .force 17 29 (.force 1 49 (.force 41 61 (.force 27 24 (.force 59 42 (.force 11 43 (.fork 9 10 57))))))),
    (0x680e060000000002, .force 29 17 (.force 27 24 (.force 31 16 (.force 19 23 (.fork 28 22 30))))),
    (0x6e0f9fdd9d9fef4, .force 17 29 (.force 1 49 (.force 61 41 (.force 63 62 (.fork 42 0 59))))),
    (0x8000000020020000, .force 24 27 (.force 16 31 (.force 28 20 (.force 12 44 (.force 4 0 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200100_1101000000040008 : Winning 28 0x206200100 0x1101000000040008 :=
  nodePacked 52 0 false
    [(0x20080001, .force 27 24 (.force 59 42 (.force 11 43 (.force 9 10 (.force 41 57 (.force 37 45 (.force 5 53 (.fork 13 1 49)))))))),
    (0x6eeef5ec0000eef6, .force 29 17 (.force 27 24 (.force 31 16 (.force 19 23 (.fork 28 22 30))))),
    (0x10d9911000, .force 17 29 (.force 49 1 (.force 37 13 (.force 42 59 (.force 32 47 (.force 34 35 (.fork 0 51 63))))))),
    (0x8000080100020000, .force 24 27 (.force 16 31 (.force 20 28 (.force 4 36 (.force 38 55 (.fork 12 0 51))))))]
    [22, 41] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008604002_800c00000b000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008604002_800800200b000,
     True.intro⟩

public theorem win_206200200_222000010040 : Winning 28 0x206200200 0x222000010040 :=
  nodePacked 42 0 false
    [(0xf3ffd9ddf9def0bf, .force 10 58 (.fork 8 11 59)),
    (0xc00000000000d00, .force 17 29 (.force 49 1 (.force 0 63 (.force 51 34 (.force 48 50 (.force 24 27 (.fork 12 36 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200200_222000018000 : Winning 28 0x206200200 0x222000018000 :=
  nodePacked 12 0 false
    [(0xeff6dd4db0da6db7, .force 3 6 (.force 24 27 (.fork 48 18 36))),
    (0x1009009000048, .force 29 17 (.force 63 46 (.force 0 42 (.force 4 8 (.fork 38 51 55))))),
    (0x8000000040000, .force 3 6 (.force 17 29 (.force 1 49 (.force 0 2 (.force 8 4 (.fork 42 59 63))))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206201200_222040018000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206201200_1000222000018000,
     True.intro⟩

public theorem win_206200200_222000020040 : Winning 28 0x206200200 0x222000020040 :=
  nodePacked 42 0 false
    [(0xf3ffd9ddf9ddf0bf, .force 10 58 (.fork 8 11 59)),
    (0xc00000000000d00, .force 16 31 (.force 0 63 (.force 48 32 (.force 18 3 (.force 24 27 (.force 22 30 (.fork 20 23 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200200_222000028000 : Winning 28 0x206200200 0x222000028000 :=
  nodePacked 42 0 false
    [(0xe3ffd9ddb9dd70ff, .force 10 58 (.fork 8 11 59)),
    (0x100, .force 16 31 (.force 63 0 (.force 24 27 (.force 20 28 (.force 23 22 (.force 3 43 (.force 48 18 (.fork 12 6 36)))))))),
    (0x400000000000c00, .force 0 63 (.force 27 24 (.force 8 59 (.force 12 4 (.force 3 6 (.force 48 18 (.fork 16 31 32))))))),
    (0x800000000000000, .force 0 63 (.force 10 58 (.force 8 11 (.force 12 4 (.force 3 6 (.force 48 18 (.fork 16 31 32)))))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2006a00040_248004000400020,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2006a00040_1048004000400020,
     True.intro⟩

public theorem win_206200200_222000080040 : Winning 28 0x206200200 0x222000080040 :=
  nodePacked 42 0 false
    [(0xf3ffd9ddf9d7f0bf, .force 10 58 (.fork 8 11 59)),
    (0xc00000000000d00, .force 17 29 (.force 49 1 (.force 16 31 (.force 0 63 (.force 51 34 (.fork 48 32 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200200_222000088000 : Winning 28 0x206200200 0x222000088000 :=
  nodePacked 42 0 false
    [(0xe3ffd9ddb9d770ff, .force 10 58 (.fork 8 11 59)),
    (0xc00000000000d00, .force 0 63 (.force 17 29 (.force 51 34 (.force 1 49 (.force 3 2 (.fork 12 6 38))))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2006a00040_248004000400002,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2006a00040_1048004000400002,
     True.intro⟩

public theorem win_206200200_222008000040 : Winning 28 0x206200200 0x222008000040 :=
  nodePacked 42 0 false
    [(0xf3ffd9ddf1dff0bf, .force 10 58 (.fork 8 11 59)),
    (0xc00000000000d00, .force 17 29 (.force 16 31 (.force 0 63 (.force 48 32 (.fork 18 3 19)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200200_222010000040 : Winning 28 0x206200200 0x222010000040 :=
  nodePacked 42 0 false
    [(0xf3ffd9dde9dff0bf, .force 10 58 (.fork 8 11 59)),
    (0xc00000000000d00, .force 16 31 (.force 0 63 (.force 48 32 (.force 18 3 (.fork 17 19 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200200_222010008000 : Winning 28 0x206200200 0x222010008000 :=
  nodePacked 12 0 false
    [(0xeffeddcda0db6db7, .force 3 6 (.force 48 18 (.fork 24 27 36))),
    (0x1001009040048, .force 29 17 (.force 63 46 (.force 42 0 (.force 10 58 (.fork 8 11 59)))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206201200_222050008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206201200_1000222010008000,
     True.intro⟩

public theorem win_206200200_222040008000 : Winning 28 0x206200200 0x222040008000 :=
  nodePacked 60 0 false
    [(0xefa70d9520066d37, .force 31 16 (.force 27 24 (.force 19 23 (.force 28 22 (.force 12 44 (.force 3 6 (.fork 51 35 38))))))),
    (0x505048004010c8, .force 24 27 (.force 16 31 (.force 20 28 (.force 29 17 (.force 40 0 (.force 8 56 (.force 42 59 (.fork 10 11 58)))))))),
    (0x8800000000000, .force 17 29 (.force 1 49 (.force 31 16 (.force 27 24 (.force 23 19 (.force 20 22 (.force 0 40 (.force 3 2 (.fork 63 42 43)))))))))]
    [16, 19, 20, 23, 24, 27, 28, 31] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008621000_1001007000080,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008621000_81001007000000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008621000_1001007000040,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008621000_41001007000000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008621000_1001007000020,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008621000_21001007000000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008621000_1001007000010,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008621000_11001007000000,
     True.intro⟩

public theorem win_206200200_222080000040 : Winning 28 0x206200200 0x222080000040 :=
  nodePacked 42 0 false
    [(0xf3ffd9dd79dff0bf, .force 10 58 (.fork 8 11 59)),
    (0xc00000000000d00, .force 17 29 (.force 49 1 (.force 0 63 (.force 51 34 (.force 48 50 (.force 18 3 (.fork 16 19 32)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
