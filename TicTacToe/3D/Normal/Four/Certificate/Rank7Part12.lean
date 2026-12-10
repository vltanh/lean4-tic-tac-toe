module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_216208080_10222000410008 : Winning 26 0x216208080 0x10222000410008 :=
  nodePacked 60 0 false
    [(0xefe7cd0de09e6f77, .force 27 24 (.force 51 39 (.fork 12 38 44))),
    (0x100000001000, .force 29 17 (.force 27 24 (.force 31 30 (.force 39 51 (.fork 23 19 55))))),
    (0x800d009000000, .force 29 17 (.force 31 30 (.force 63 47 (.fork 12 44 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_216221000_90000210c0008 : Winning 26 0x216221000 0x90000210c0008 :=
  nodePacked 35 0 false
    [(0xcca0edb5c8d1eff5, .force 44 60 (.force 41 38 (.fork 1 49 61))),
    (0x2, .force 32 34 (.force 44 60 (.force 40 36 (.force 41 38 (.force 42 43 (.fork 37 45 47)))))),
    (0x1350124000000000, .force 16 31 (.force 32 34 (.force 49 1 (.force 37 13 (.force 42 47 (.force 8 59 (.fork 0 4 63))))))),
    (0x2004000000000000, .force 49 1 (.force 44 60 (.force 41 38 (.fork 37 13 45))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_586448000_d000048030001,
     True.intro⟩

public theorem win_216280001_1000000c70008 : Winning 26 0x216280001 0x1000000c70008 :=
  nodePacked 41 1 false
    [(0x2222202000002222, .force 24 27 (.force 56 11 (.force 8 40 (.fork 42 59 63)))),
    (0x5ddcd5dde910ddd4, .force 1 61 (.force 9 57 (.force 13 5 (.fork 37 45 49)))),
    (0x80000000000, .force 63 42 (.force 1 61 (.force 9 57 (.force 13 5 (.fork 37 45 49)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_5014680001_8001000023111000,
     True.intro⟩

public theorem win_216280001_1000001470008 : Winning 26 0x216280001 0x1000001470008 :=
  nodePacked 12 1 false
    [(0x67fef9fde890eee6, .force 8 4 (.fork 42 59 63)),
    (0x110, .force 38 51 (.force 42 63 (.force 34 46 (.force 35 32 (.fork 44 41 60))))),
    (0x8800060000000000, .force 60 44 (.force 4 8 (.fork 38 51 55)))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216281001_1001000001470008,
     True.intro⟩

public theorem win_216280001_1020000470008 : Winning 26 0x216280001 0x1020000470008 :=
  nodePacked 60 1 false
    [(0xef76edb5e990eee6, .force 12 44 (.force 4 8 (.fork 38 51 55))),
    (0x88104800001010, .force 24 27 (.force 40 20 (.force 8 56 (.fork 42 59 63)))),
    (0x100, .force 12 44 (.force 27 24 (.force 31 23 (.force 29 30 (.fork 63 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_216280001_1040000470008 : Winning 26 0x216280001 0x1040000470008 :=
  nodePacked 41 1 false
    [(0x2222202000002222, .force 24 27 (.force 56 11 (.force 8 40 (.force 12 4 (.force 44 60 (.fork 38 35 51)))))),
    (0x9ddcd9dde990ddd0, .force 1 61 (.force 9 57 (.force 13 5 (.fork 37 45 49))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_5014680001_1040003111100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_5014680001_801040003111000,
     True.intro⟩

public theorem win_216280001_1001000000470008 : Winning 26 0x216280001 0x1001000000470008 :=
  nodePacked 41 1 false
    [(0x66fef0fde0907676, .force 56 11 (.force 24 27 (.force 8 40 (.fork 42 59 63)))),
    (0x88000d0009008980, .force 57 9 (.force 61 1 (.force 53 49 (.fork 37 5 45))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_5014680001_d000003111000,
     True.intro⟩

public theorem win_216280001_8001000000470008 : Winning 26 0x216280001 0x8001000000470008 :=
  nodePacked 41 1 false
    [(0x2002202000002022, .force 24 27 (.force 56 11 (.force 8 40 (.force 57 9 (.fork 59 42 58))))),
    (0x59dcd5dde910ddd4, .force 61 1 (.force 37 45 (.force 49 13 (.fork 53 5 57)))),
    (0x200000000000200, .force 24 27 (.force 56 11 (.force 8 40 (.force 12 4 (.force 44 60 (.fork 38 35 51))))))]
    [23, 43, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_5014680001_8001000023111000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_5014680001_8001400003111000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_5014680001_8021000003111000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_5014680001_8401000003111000,
     True.intro⟩

public theorem win_220402061_2002002002220002 : Winning 26 0x220402061 0x2002002002220002 :=
  nodePacked 41 2 false
    [(0xddddfddddd9d0a0c, .force 4 7 (.force 15 10 (.fork 12 8 14))),
    (0xd590, .force 38 54 (.force 35 44 (.force 32 34 (.force 48 16 (.fork 3 18 60)))))]
    [53, 57] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_22058a0001_b2710000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_22058a0001_d2710000,
     True.intro⟩

public theorem win_22060020c_2000222002002002 : Winning 26 0x22060020c 0x2000222002002002 :=
  nodePacked 49 0 false
    [(0xc0000c0000900001, .force 48 18 (.force 50 51 (.force 6 12 (.force 38 54 (.fork 14 10 26))))),
    (0x1ffdd1dddd0fddf0, .force 23 20 (.force 63 43 (.fork 42 0 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009028_2000222000202001 : Winning 26 0x222009028 0x2000222000202001 :=
  nodePacked 1 2 false
    [(0x5fffd9dddddf4504, .force 6 9 (.fork 7 4 11)),
    (0x40000000ad0, .force 63 46 (.force 48 18 (.force 49 17 (.fork 51 38 50))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22200902a_a000222000202001,
     True.intro⟩

public theorem win_222009028_2000222000202400 : Winning 26 0x222009028 0x2000222000202400 :=
  nodePacked 1 0 false
    [(0xdfffdddddddf4005, .force 6 9 (.fork 7 4 11)),
    (0xbd0, .force 48 18 (.force 49 17 (.fork 51 38 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009042_2000222000202020 : Winning 26 0x222009042 0x2000222000202020 :=
  nodePacked 53 0 false
    [(0x5bde9ddddddb4d95, .force 3 9 (.force 48 18 (.fork 63 46 58))),
    (0x208, .force 49 17 (.force 63 46 (.force 48 58 (.fork 51 38 50)))),
    (0x8401400000040000, .force 17 49 (.force 3 9 (.force 0 2 (.fork 51 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009042_2020222000202000 : Winning 26 0x222009042 0x2020222000202000 :=
  nodePacked 5 0 false
    [(0x2060d, .force 7 4 (.force 63 46 (.force 51 38 (.force 55 59 (.fork 39 23 27))))),
    (0xdfdddddddddd4990, .force 49 17 (.force 0 10 (.fork 3 2 9)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222009062_2022222000202000,
     True.intro⟩

public theorem win_222109001_2001222000202000 : Winning 26 0x222109001 0x2001222000202000 :=
  nodePacked 1 2 false
    [(0xddd4dd99ddcd4fdc, .force 17 49 (.fork 51 34 38)),
    (0x22a004400020000, .force 5 10 (.force 3 2 (.force 6 9 (.fork 4 7 8))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222109003_2001222000202020,
     True.intro⟩

public theorem win_222408028_2000222000202080 : Winning 26 0x222408028 0x2000222000202080 :=
  nodePacked 1 0 false
    [(0x405, .force 28 19 (.force 18 48 (.fork 30 26 31))),
    (0xdfffdddddd9f5b50, .fork 0 2 10)]
    [] (by decide +kernel)
    True.intro

public theorem win_223009001_2001222000202000 : Winning 26 0x223009001 0x2001222000202000 :=
  nodePacked 1 2 false
    [(0xddd4dd99dcdd4fdc, .force 17 49 (.fork 51 34 38)),
    (0x22a004400020000, .force 5 10 (.force 3 2 (.force 4 8 (.fork 6 7 9))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_223009003_2001222000202020,
     True.intro⟩

public theorem win_22400820a_2002222000002800 : Winning 26 0x22400820a 0x2002222000002800 :=
  nodePacked 25 0 false
    [(0xddd5dd1dd0ff45b5, .force 12 6 (.force 27 24 (.fork 51 38 39))),
    (0x800c009001040, .force 21 17 (.force 0 2 (.force 16 31 (.fork 48 18 32))))]
    [53, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22600820a_2022222000002800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22600820a_2202222000002800,
     True.intro⟩

public theorem win_224080029_2002660080 : Winning 26 0x224080029 0x2002660080 :=
  nodePacked 52 1 false
    [(0x4004000000004046, .force 35 51 (.force 34 32 (.force 10 15 (.force 42 58 (.force 38 46 (.force 41 44 (.force 56 11 (.force 40 43 (.fork 60 20 48))))))))),
    (0x9ba1b990d9011b10, .force 2 1 (.force 10 15 (.force 14 6 (.force 38 50 (.force 42 58 (.force 34 46 (.fork 35 32 51))))))),
    (0x40000008000, .force 2 1 (.force 35 51 (.force 32 34 (.force 48 16 (.force 56 60 (.force 41 11 (.force 38 44 (.force 14 50 (.force 6 10 (.force 12 9 (.force 8 4 (.fork 24 36 40)))))))))))),
    (0x448404900000000, .force 1 2 (.force 15 10 (.force 13 9 (.force 45 61 (.force 30 60 (.force 31 28 (.force 23 27 (.fork 63 43 47)))))))),
    (0x400000000, .force 2 1 (.force 51 35 (.force 10 15 (.force 6 14 (.force 12 9 (.force 63 46 (.force 55 59 (.force 53 54 (.fork 58 42 48))))))))),
    (0x2000020000000000, .force 35 51 (.force 10 15 (.force 42 58 (.force 34 32 (.force 38 46 (.force 14 50 (.fork 2 1 6)))))))]
    [10, 13, 20, 23, 49] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620480_18000000098029,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620480_8008000098029,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620480_800000009802d,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620480_800000009802b,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620480_8000008098029,
     True.intro⟩

public theorem win_224080029_2002660400 : Winning 26 0x224080029 0x2002660400 :=
  nodePacked 23 1 false
    [(0x77edb3ddd911c006, .force 63 43 (.force 12 46 (.force 4 8 (.fork 6 7 9)))),
    (0x440000001b50, .force 27 31 (.force 51 35 (.force 39 15 (.force 63 43 (.fork 55 7 59))))),
    (0x80000000000, .force 1 2 (.force 13 9 (.force 31 27 (.force 30 28 (.force 45 61 (.force 15 60 (.force 63 47 (.fork 12 14 46)))))))),
    (0x8800000000000000, .force 27 31 (.force 51 35 (.force 15 39 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))))]
    [7, 13, 49, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880029_2002660480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880029_2002662400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880029_2002002660400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880029_10002002660400,
     True.intro⟩

public theorem win_224080029_2002662000 : Winning 26 0x224080029 0x2002662000 :=
  nodePacked 49 1 false
    [(0x2200020000005356, .force 15 10 (.force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59)))))),
    (0xddedfdddd9010800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8))))),
    (0x8000, .force 2 1 (.force 51 35 (.force 50 48 (.force 14 38 (.force 6 10 (.force 12 9 (.fork 4 7 8)))))))]
    [7, 10, 20, 23, 52] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000888620080_8008000098029,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000888620080_18008000098009,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000888620080_800800009800d,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000888620080_800800009800b,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000888620080_8008000098409,
     True.intro⟩

public theorem win_224080029_2002668000 : Winning 26 0x224080029 0x2002668000 :=
  nodePacked 38 1 false
    [(0x2, .force 14 50 (.force 35 51 (.force 34 32 (.force 42 46 (.force 10 58 (.force 6 2 (.force 12 9 (.fork 4 7 8)))))))),
    (0x404, .force 35 51 (.force 32 34 (.force 50 14 (.force 44 41 (.force 36 40 (.force 48 16 (.force 12 24 (.force 63 46 (.force 58 53 (.force 62 54 (.fork 60 28 61))))))))))),
    (0x2200020000001b10, .force 14 50 (.force 35 51 (.force 34 32 (.force 42 46 (.force 10 58 (.fork 2 1 6)))))),
    (0x4000000004040, .force 35 51 (.force 34 32 (.force 42 46 (.force 10 58 (.force 41 44 (.force 11 56 (.force 9 8 (.fork 1 2 13)))))))),
    (0xdde9fd9dd9010000, .force 2 1 (.force 14 50 (.force 6 10 (.force 12 9 (.fork 4 7 8)))))]
    [7, 13, 20, 23, 49, 52] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2442010049_4004661010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2442010049_4004665000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2442010049_4004e61000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2442010049_4004761000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2442010049_4004004661000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2442010049_80004004661000,
     True.intro⟩

public theorem win_224080029_2002760000 : Winning 26 0x224080029 0x2002760000 :=
  nodePacked 23 1 false
    [(0xffe5ff5551015b56, .force 15 10 (.force 27 31 (.fork 51 35 39))),
    (0x8008888008400, .force 63 43 (.force 12 46 (.force 9 6 (.fork 1 2 13))))]
    [7, 13, 49, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880029_2002760080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880029_2002762000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880029_2002002760000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880029_10002002760000,
     True.intro⟩

public theorem win_224080029_2002e60000 : Winning 26 0x224080029 0x2002e60000 :=
  nodePacked 20 1 false
    [(0x2000200040008602, .force 40 60 (.force 35 51 (.force 32 34 (.force 48 16 (.force 36 44 (.force 12 24 (.fork 4 8 52))))))),
    (0x1000010000000004, .force 10 15 (.force 35 51 (.force 34 32 (.force 42 58 (.force 46 38 (.force 12 63 (.force 4 8 (.fork 6 7 9)))))))),
    (0xcfeddedd99015950, .force 15 10 (.force 60 40 (.force 45 30 (.force 13 61 (.fork 1 2 9)))))]
    [7, 13, 49, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224180029_2002e60080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224180029_2002e62000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224180029_2002002e60000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224180029_10002002e60000,
     True.intro⟩

public theorem win_224080029_2002002660000 : Winning 26 0x224080029 0x2002002660000 :=
  nodePacked 13 1 false
    [(0x202, .force 15 10 (.force 12 14 (.force 63 46 (.force 23 43 (.fork 31 27 47))))),
    (0x4, .force 9 1 (.force 15 10 (.fork 12 6 14))),
    (0xffedffddd901dd50, .fork 1 2 9)]
    [7, 20, 23, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224082029_2002002660080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224082029_2002002760000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224082029_2002002e60000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224082029_12002002660000,
     True.intro⟩

public theorem win_224080029_10002002660000 : Winning 26 0x224080029 0x10002002660000 :=
  nodePacked 7 1 false
    [(0xffedffddd9015356, .fork 15 10 11),
    (0x8c00, .force 6 4 (.force 9 12 (.fork 1 2 13)))]
    [13, 20, 23, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2240800a9_10002002662000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2240800a9_10002002760000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2240800a9_10002002e60000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2240800a9_12002002660000,
     True.intro⟩

public theorem win_224081009_2768000 : Winning 26 0x224081009 0x2768000 :=
  nodePacked 23 1 false
    [(0x7fffb7fdd9016ff6, .fork 63 43 46),
    (0x8000480000000000, .force 8 4 (.force 9 6 (.force 11 10 (.force 41 56 (.force 45 37 (.force 13 61 (.fork 1 2 5)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224081009_2e68000 : Winning 26 0x224081009 0x2e68000 :=
  nodePacked 20 1 false
    [(0xefeeeeecc8006ee6, .force 60 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x1011111011010110, .force 2 1 (.force 6 9 (.force 10 14 (.force 35 51 (.force 34 32 (.force 42 58 (.fork 46 38 63))))))),
    (0x100000000, .force 4 8 (.force 36 52 (.force 24 48 (.force 60 40 (.fork 28 16 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224088009_a760000 : Winning 26 0x224088009 0xa760000 :=
  nodePacked 23 1 false
    [(0xfefeddddd1017776, .force 11 7 (.force 37 48 (.fork 41 45 56))),
    (0x100220000000880, .force 35 51 (.force 32 34 (.fork 48 16 37))),
    (0x1002000000000, .force 51 35 (.force 7 11 (.force 55 39 (.fork 63 43 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224088009_ae60000 : Winning 26 0x224088009 0xae60000 :=
  nodePacked 20 1 false
    [(0xeffedcdd91017ff6, .force 37 48 (.force 60 40 (.fork 45 30 41))),
    (0x1001232040000000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224088009_802760000 : Winning 26 0x224088009 0x802760000 :=
  nodePacked 23 1 false
    [(0x7fff77f551017ff6, .force 31 27 (.fork 63 43 47)),
    (0x8000880088000000, .force 11 7 (.force 37 48 (.fork 41 45 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_224088009_802e60000 : Winning 26 0x224088009 0x802e60000 :=
  nodePacked 20 1 false
    [(0xeffedcd599017ff6, .force 37 48 (.force 60 40 (.fork 45 30 41))),
    (0x1001232040000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224180009_2e60004 : Winning 26 0x224180009 0x2e60004 :=
  nodePacked 42 1 false
    [(0xebfad0d9d9017bd2, .force 10 58 (.force 40 60 (.force 41 43 (.force 15 5 (.fork 37 45 48))))),
    (0x401202000008420, .force 35 51 (.force 34 32 (.force 38 46 (.force 40 60 (.fork 41 43 44))))),
    (0x10000b0000000000, .force 10 58 (.force 15 5 (.force 37 48 (.force 32 47 (.fork 35 34 51)))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_14028411001_1007320010,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_14028411001_10000007320010,
     True.intro⟩

public theorem win_224180009_2e61000 : Winning 26 0x224180009 0x2e61000 :=
  nodePacked 38 1 false
    [(0x3240130000000202, .force 35 51 (.force 32 34 (.force 48 16 (.force 37 15 (.force 39 36 (.fork 47 42 43)))))),
    (0xcdb7eca0d901edf4, .force 35 51 (.force 40 60 (.force 44 41 (.fork 32 34 36)))),
    (0x8001d00000000, .force 2 1 (.force 14 50 (.force 10 6 (.force 15 5 (.force 60 40 (.force 45 30 (.fork 37 41 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224180009_102e60000 : Winning 26 0x224180009 0x102e60000 :=
  nodePacked 15 1 false
    [(0xeffecccc99017ff6, .force 60 40 (.force 37 48 (.fork 45 30 41))),
    (0x1001333040000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224180009_402e60000 : Winning 26 0x224180009 0x402e60000 :=
  nodePacked 38 1 false
    [(0xfef20d91d9013776, .force 50 14 (.force 35 51 (.force 41 44 (.force 11 56 (.force 37 45 (.fork 15 7 48)))))),
    (0x101202000008880, .force 2 1 (.force 40 60 (.force 14 50 (.force 10 6 (.force 42 58 (.force 41 43 (.fork 35 44 51))))))),
    (0x4c00000004000, .force 2 1 (.force 35 51 (.force 41 44 (.force 11 56 (.force 15 7 (.fork 37 45 48)))))),
    (0x8100800000000, .force 2 1 (.force 14 50 (.force 10 6 (.force 15 5 (.force 13 12 (.force 60 40 (.fork 45 30 61))))))),
    (0x20000000000, .force 40 60 (.force 51 35 (.force 50 14 (.force 48 49 (.force 32 16 (.force 37 15 (.fork 36 39 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224180009_802e60000 : Winning 26 0x224180009 0x802e60000 :=
  nodePacked 15 1 false
    [(0xeffedcd599017ff6, .force 60 40 (.force 37 48 (.fork 45 30 41))),
    (0x1001232040000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224180009_4002e60000 : Winning 26 0x224180009 0x4002e60000 :=
  nodePacked 4 1 false
    [(0xeea6ee80c901ef26, .force 36 52 (.force 40 60 (.force 32 44 (.fork 35 34 51)))),
    (0x80, .force 35 51 (.force 12 8 (.force 32 34 (.force 48 16 (.fork 36 24 52))))),
    (0x1000, .force 51 35 (.force 52 36 (.force 60 40 (.force 48 56 (.force 15 37 (.force 39 27 (.force 5 10 (.fork 7 6 11)))))))),
    (0x1119113d10000000, .force 12 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224180019_4002e60040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224180019_40004002e60000,
     True.intro⟩

public theorem win_224180009_1000002e60000 : Winning 26 0x224180009 0x1000002e60000 :=
  nodePacked 15 1 false
    [(0xee6edc5d99017776, .force 11 7 (.force 60 40 (.force 45 30 (.fork 41 37 56)))),
    (0x80000000000880, .force 1 2 (.force 60 40 (.force 45 30 (.force 13 61 (.fork 5 9 10))))),
    (0x111023a040000000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224180009_8000002e60000 : Winning 26 0x224180009 0x8000002e60000 :=
  nodePacked 12 1 false
    [(0xe7e6eaecc800eee6, .force 60 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x110, .force 46 63 (.force 60 40 (.force 28 44 (.force 24 16 (.force 30 31 (.force 15 45 (.fork 48 36 37))))))),
    (0x1811151111010000, .force 6 9 (.force 2 1 (.force 10 14 (.force 5 15 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224681000_1011000090040008 : Winning 26 0x224681000 0x1011000090040008 :=
  nodePacked 56 0 false
    [(0xceeedddd4b934775, .force 41 11 (.force 45 37 (.fork 61 1 13))),
    (0x200022200000a882, .force 63 46 (.force 25 17 (.force 24 27 (.force 8 40 (.fork 0 4 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224681000_1101000090040008 : Winning 26 0x224681000 0x1101000090040008 :=
  nodePacked 52 0 false
    [(0x8000441000900111, .force 37 7 (.force 45 41 (.force 25 17 (.fork 13 49 61)))),
    (0x6eeebbed4b03eee6, .force 63 46 (.force 20 23 (.force 4 36 (.fork 0 8 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224880009_4002660010 : Winning 26 0x224880009 0x4002660010 :=
  nodePacked 55 1 false
    [(0x7737f7b5d911efa6, .force 63 43 (.fork 51 35 59)),
    (0x8800080000001000, .force 51 35 (.force 39 7 (.fork 27 15 31))),
    (0x800000000, .force 39 7 (.force 27 31 (.force 63 43 (.fork 51 15 59))))]
    [6, 51, 54] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620202_8000000091059,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620202_8000002091049,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620202_8000000091149,
     True.intro⟩

public theorem win_224880009_4002660040 : Winning 26 0x224880009 0x4002660040 :=
  nodePacked 54 1 false
    [(0x7737e53551117f26, .force 51 35 (.force 27 31 (.force 39 15 (.force 63 43 (.fork 55 7 59))))),
    (0x88008080, .force 51 35 (.force 63 43 (.force 60 57 (.force 62 61 (.force 58 50 (.force 53 48 (.fork 55 52 59))))))),
    (0x8800000000, .force 2 1 (.force 27 31 (.force 43 63 (.force 11 59 (.force 41 56 (.force 37 45 (.fork 15 7 48))))))),
    (0x120000000000, .force 27 31 (.force 43 63 (.force 11 59 (.force 15 7 (.fork 51 35 39))))),
    (0x80000000000, .force 51 35 (.force 31 27 (.force 30 28 (.force 60 57 (.force 15 45 (.force 37 48 (.force 47 63 (.force 10 5 (.fork 42 32 58))))))))),
    (0x8800000000000000, .force 2 1 (.force 51 35 (.force 60 57 (.force 27 31 (.force 15 39 (.force 37 48 (.fork 45 30 41)))))))]
    [4, 51, 55] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620102_8000000091059,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620102_8000002091019,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620102_8000000091219,
     True.intro⟩

public theorem win_224880009_84002660000 : Winning 26 0x224880009 0x84002660000 :=
  nodePacked 12 1 false
    [(0x220000000000e6a6, .force 31 27 (.force 28 30 (.force 60 44 (.force 20 40 (.force 16 24 (.force 32 48 (.fork 35 34 51))))))),
    (0x20000000100, .force 31 27 (.force 28 30 (.force 35 51 (.force 32 34 (.force 16 48 (.force 20 24 (.fork 60 40 44))))))),
    (0xdd7ff5bdd9110800, .force 6 9 (.force 2 1 (.force 10 14 (.force 5 15 (.fork 4 7 8))))),
    (0x80000000000000, .force 4 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224881009_84002660010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224881009_84002660040,
     True.intro⟩

public theorem win_224880009_1080002660000 : Winning 26 0x224880009 0x1080002660000 :=
  nodePacked 15 1 false
    [(0xfff6f77551117ff6, .force 27 31 (.fork 51 35 39)),
    (0x8008888000000, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224880009_8004002660000 : Winning 26 0x224880009 0x8004002660000 :=
  nodePacked 12 1 false
    [(0x7f37b7bdd911efa6, .fork 63 43 46),
    (0x8080480000000000, .force 4 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0x40000000000000, .force 6 9 (.fork 63 43 46))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224881009_8004002660010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224881009_8004002660040,
     True.intro⟩

public theorem win_224880009_40004002660000 : Winning 26 0x224880009 0x40004002660000 :=
  nodePacked 6 1 false
    [(0x7f37b7bdd911eda6, .force 63 43 (.fork 12 9 46)),
    (0x8000480000001200, .force 51 35 (.force 2 1 (.force 10 14 (.force 27 31 (.fork 15 5 39))))),
    (0x8000000000000, .force 12 9 (.fork 63 43 46))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880049_40004002660010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880049_c0004002660000,
     True.intro⟩

public theorem win_224880009_80004002660000 : Winning 26 0x224880009 0x80004002660000 :=
  nodePacked 4 1 false
    [(0x7f37b7bdd911eea6, .force 63 43 (.fork 12 8 46)),
    (0x1100, .force 51 35 (.force 27 31 (.force 15 39 (.force 5 10 (.fork 7 6 11))))),
    (0x8008480000000000, .force 12 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880019_80004002660040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880019_c0004002660000,
     True.intro⟩

public theorem win_226001102_2000222000202020 : Winning 26 0x226001102 0x2000222000202020 :=
  nodePacked 53 0 false
    [(0x5bde0dcdd0dfcedd, .force 24 27 (.force 63 46 (.fork 48 36 58))),
    (0x8401d01009000000, .force 0 4 (.force 17 49 (.fork 51 34 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_226001102_2020222000202000 : Winning 26 0x226001102 0x2020222000202000 :=
  nodePacked 5 0 false
    [(0xdfd0dd0dd0ddcedd, .force 49 17 (.force 24 27 (.force 48 36 (.fork 51 38 50)))),
    (0xd00d009020000, .force 63 46 (.force 42 59 (.force 10 58 (.fork 0 4 15))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_226001122_2022222000202000,
     True.intro⟩

public theorem win_226001402_2000222000202020 : Winning 26 0x226001402 0x2000222000202020 :=
  nodePacked 53 0 false
    [(0x5bde09ddd9dfcbdd, .force 63 46 (.fork 58 42 48)),
    (0x8400440000000000, .force 24 27 (.force 48 36 (.force 49 17 (.fork 51 38 50)))),
    (0x1900000000000, .force 42 58 (.force 38 51 (.fork 46 34 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_226001402_2020222000202000 : Winning 26 0x226001402 0x2020222000202000 :=
  nodePacked 5 0 false
    [(0xdfd0dd0dd0ddcbdd, .force 49 17 (.force 24 27 (.force 48 36 (.fork 51 38 50)))),
    (0xd00d009020000, .force 0 15 (.force 2 3 (.force 4 8 (.fork 6 7 14))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_226001422_2022222000202000,
     True.intro⟩

public theorem win_226008402_2000222000202020 : Winning 26 0x226008402 0x2000222000202020 :=
  nodePacked 53 0 false
    [(0xdfd0dd0dd0dd0bdd, .force 27 24 (.force 51 39 (.force 49 17 (.force 50 48 (.fork 38 12 14))))),
    (0xa00d009021000, .force 42 58 (.force 8 59 (.force 11 9 (.force 3 7 (.force 18 48 (.force 22 30 (.fork 2 0 62))))))),
    (0x5000000004000, .force 27 24 (.force 51 39 (.force 17 49 (.force 34 0 (.force 42 58 (.fork 38 12 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_226008802_2000222000202020 : Winning 26 0x226008802 0x2000222000202020 :=
  nodePacked 53 0 false
    [(0xdfd0dd0dd0dd07dd, .force 27 24 (.force 51 39 (.force 49 17 (.force 50 48 (.fork 38 12 14))))),
    (0xc00d009005000, .force 3 7 (.force 18 48 (.force 22 30 (.force 19 28 (.fork 17 16 49))))),
    (0x3000000020000, .force 27 24 (.force 51 39 (.force 59 43 (.force 63 55 (.fork 12 38 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_226008802_2020222000202000 : Winning 26 0x226008802 0x2020222000202000 :=
  nodePacked 5 0 false
    [(0x20000000000048d, .force 49 17 (.force 27 24 (.force 51 39 (.force 38 12 (.fork 50 14 48))))),
    (0xddddddddd9df5350, .force 0 10 (.fork 3 2 7))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_226008822_2022222000202000,
     True.intro⟩

public theorem win_226411000_1011000090040008 : Winning 26 0x226411000 0x1011000090040008 :=
  nodePacked 56 0 false
    [(0xceeedddd49984775, .force 21 17 (.force 41 11 (.force 45 37 (.fork 61 1 13)))),
    (0x200022200022a882, .force 51 38 (.force 24 27 (.force 8 40 (.force 63 46 (.fork 59 42 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_226411000_1101000090040008 : Winning 26 0x226411000 0x1101000090040008 :=
  nodePacked 52 0 false
    [(0xceecdddd49ba4777, .force 37 7 (.force 45 41 (.fork 13 49 61))),
    (0x200222200000a880, .force 21 17 (.force 20 23 (.force 4 36 (.fork 38 51 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_226610000_1020090060008 : Winning 26 0x226610000 0x1020090060008 :=
  nodePacked 38 0 false
    [(0x880e440800081101, .force 6 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36))))),
    (0x7770b9b54990eee6, .force 4 55 (.force 12 51 (.force 0 8 (.fork 63 42 46)))),
    (0x80000000000010, .force 6 54 (.force 14 50 (.force 2 10 (.force 23 20 (.force 62 42 (.force 46 30 (.fork 12 51 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_226610000_1080090060008 : Winning 26 0x226610000 0x1080090060008 :=
  nodePacked 63 0 false
    [(0x101, .force 23 20 (.force 12 46 (.force 51 38 (.force 55 59 (.force 39 7 (.fork 27 15 24)))))),
    (0x888000000000006, .force 20 23 (.force 0 42 (.force 40 60 (.force 12 46 (.force 8 4 (.fork 24 27 56)))))),
    (0x7776b3bd4998eef0, .force 12 46 (.force 51 38 (.force 42 0 (.fork 59 8 55)))),
    (0x1000, .force 24 27 (.force 42 0 (.force 2 62 (.force 10 58 (.force 8 59 (.force 11 9 (.force 6 14 (.fork 56 40 41)))))))),
    (0x404000000000, .force 24 27 (.force 23 20 (.force 42 0 (.force 10 58 (.force 8 59 (.force 11 9 (.fork 56 40 41))))))),
    (0x40000000000, .force 23 20 (.force 12 46 (.force 38 51 (.force 55 4 (.force 54 6 (.force 52 53 (.fork 7 37 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_226610000_401000090060008 : Winning 26 0x226610000 0x401000090060008 :=
  nodePacked 63 0 false
    [(0x1, .force 27 24 (.force 12 46 (.force 51 38 (.force 39 15 (.force 23 20 (.fork 55 7 59)))))),
    (0x7b76bbb94998eee6, .force 0 42 (.force 12 46 (.force 4 8 (.fork 38 51 55)))),
    (0x88404400001110, .force 20 23 (.force 0 42 (.force 60 40 (.force 61 62 (.force 41 1 (.fork 45 13 37)))))),
    (0x40000000000, .force 12 46 (.force 38 51 (.force 55 4 (.force 54 6 (.force 52 53 (.force 7 37 (.fork 23 20 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_232001009_8000d000e0000 : Winning 26 0x232001009 0x8000d000e0000 :=
  nodePacked 16 1 false
    [(0x1000110001100002, .force 8 4 (.force 42 59 (.fork 63 21 46))),
    (0xeff7eef0cce0eff0, .force 2 1 (.force 20 24 (.fork 60 40 44)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_232011009_8000d000e0004,
     True.intro⟩

public theorem win_232818000_8021080000060008 : Winning 26 0x232818000 0x8021080000060008 :=
  nodePacked 58 0 false
    [(0x7bdef7fd01307ff7, .force 31 30 (.fork 19 22 27)),
    (0x480000, .force 24 20 (.force 31 30 (.fork 26 21 27))),
    (0xcc000000, .force 22 19 (.fork 20 21 24))]
    [] (by decide +kernel)
    True.intro

public theorem win_232818000_8401080000060008 : Winning 26 0x232818000 0x8401080000060008 :=
  nodePacked 53 0 false
    [(0x7bd6f7f5cc007ff7, .force 22 19 (.fork 20 21 24)),
    (0x8000801780000, .force 30 31 (.force 45 60 (.force 41 37 (.force 61 13 (.fork 57 9 49)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
