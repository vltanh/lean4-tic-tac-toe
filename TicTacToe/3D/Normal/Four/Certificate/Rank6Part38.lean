module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200a610000_80881101 : Winning 27 0x200a610000 0x80881101 :=
  nodePacked 4 1 false
    [(0xffcfffdf7516ee0e, .force 5 53 (.fork 7 6 52)),
    (0x300000000000e0, .force 38 55 (.force 39 36 (.force 15 51 (.fork 26 24 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610000_80888021 : Winning 27 0x200a610000 0x80888021 :=
  nodePacked 10 1 false
    [(0x3bab7b9b30123b1a, .force 7 52 (.force 26 24 (.force 42 58 (.force 2 62 (.force 14 6 (.force 50 38 (.fork 18 30 34))))))),
    (0x4004004040044044, .force 26 24 (.force 13 49 (.force 29 17 (.force 42 58 (.force 8 59 (.force 9 11 (.force 45 61 (.fork 41 33 57)))))))),
    (0x50000000000080, .force 13 49 (.force 26 24 (.force 18 30 (.force 42 58 (.force 2 62 (.force 50 34 (.fork 14 6 38))))))),
    (0x400040400000000, .force 17 29 (.force 24 26 (.force 49 13 (.force 1 33 (.force 52 7 (.force 61 41 (.force 53 57 (.force 55 54 (.force 4 38 (.fork 20 28 36))))))))))]
    [24, 26, 47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a610400_81888021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a610400_84888021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a610400_800080888021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a610400_8000000080888021,
     True.intro⟩

public theorem win_200a610000_10080980001 : Winning 27 0x200a610000 0x10080980001 :=
  nodePacked 60 1 false
    [(0xeefededf30027efe, .force 26 24 (.force 30 18 (.fork 15 45 48))),
    (0x101200045048100, .force 49 13 (.force 41 3 (.force 57 9 (.fork 61 1 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610000_11180880000 : Winning 27 0x200a610000 0x11180880000 :=
  nodePacked 44 0 false
    [(0xddddccce5514dddd, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2220220020020222, .force 13 49 (.force 26 24 (.force 15 48 (.force 12 14 (.fork 51 38 39))))),
    (0x2000000002000, .force 5 53 (.force 26 24 (.force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610000_101180880000 : Winning 27 0x200a610000 0x101180880000 :=
  nodePacked 40 0 false
    [(0xddddccce5514dddd, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2222220020022222, .force 24 26 (.force 52 7 (.force 56 8 (.force 60 48 (.fork 20 0 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610000_110180880000 : Winning 27 0x200a610000 0x110180880000 :=
  nodePacked 36 0 false
    [(0xfff6ee0e7016efff, .force 24 26 (.force 12 48 (.fork 38 39 51))),
    (0x900c005001000, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610000_800080888001 : Winning 27 0x200a610000 0x800080888001 :=
  nodePacked 63 1 false
    [(0x2222220000022202, .force 52 7 (.force 24 26 (.force 20 28 (.force 36 4 (.force 12 48 (.fork 38 39 51)))))),
    (0x5ddd5ddf55145ddc, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x20000000, .force 7 52 (.force 13 49 (.force 5 53 (.force 9 1 (.force 4 6 (.force 55 38 (.force 59 51 (.force 11 43 (.fork 8 10 42)))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2082640001_80210001000b0000,
     True.intro⟩

public theorem win_200a610000_b008004008000 : Winning 27 0x200a610000 0xb008004008000 :=
  nodePacked 50 0 false
    [(0xfff0ff5fc1907fff, .force 19 28 (.fork 17 18 29)),
    (0x300e0000, .force 53 5 (.force 52 7 (.force 55 54 (.force 20 23 (.fork 4 36 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610000_1000010080880001 : Winning 27 0x200a610000 0x1000010080880001 :=
  nodePacked 20 1 false
    [(0xeffffedf6006fffe, .fork 24 26 28),
    (0x15000000, .force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610000_8000000080888001 : Winning 27 0x200a610000 0x8000000080888001 :=
  nodePacked 47 1 false
    [(0x2002220020022002, .force 26 24 (.force 42 32 (.force 59 8 (.force 43 11 (.force 39 35 (.force 38 36 (.force 7 52 (.force 6 54 (.fork 4 5 55))))))))),
    (0x59d455db55145dd4, .force 5 53 (.force 29 17 (.force 13 49 (.force 1 9 (.fork 61 41 45))))),
    (0x409000400000200, .force 49 13 (.force 17 29 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x220000000000000, .force 42 32 (.force 59 8 (.force 49 13 (.force 62 2 (.force 17 29 (.force 43 11 (.force 41 40 (.fork 33 1 45))))))))]
    [3, 5, 43] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2182640000_80090000000b0001,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2182640000_80210000000b0001,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2182640000_80010004000b0001,
     True.intro⟩

public theorem win_200a610000_8000000081088001 : Winning 27 0x200a610000 0x8000000081088001 :=
  nodePacked 47 1 false
    [(0x6b4e7e0f74067f0e, .force 5 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x149101d0009000d0, .force 49 13 (.force 17 29 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x20000000000000, .force 42 32 (.force 59 8 (.force 23 20 (.force 43 11 (.force 39 35 (.fork 7 52 55))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2182640000_8021000040090001,
     True.intro⟩

public theorem win_200a610000_8000000084088001 : Winning 27 0x200a610000 0x8000000084088001 :=
  nodePacked 47 1 false
    [(0x6b4e7e0f71067f0e, .force 5 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x149101d0009000d0, .force 49 13 (.force 17 29 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x20000000000000, .force 42 32 (.force 59 8 (.force 23 20 (.force 43 11 (.force 39 35 (.fork 7 52 55))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2182640000_8021000004090001,
     True.intro⟩

public theorem win_200a610000_8000800081080001 : Winning 27 0x200a610000 0x8000800081080001 :=
  nodePacked 15 1 false
    [(0x7ff07f5f70965ffe, .force 48 26 (.force 49 13 (.fork 51 39 50))),
    (0xf008004002000, .force 20 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610000_8000800084080001 : Winning 27 0x200a610000 0x8000800084080001 :=
  nodePacked 15 1 false
    [(0x6f677e4f71067f6e, .force 7 52 (.force 23 20 (.fork 39 51 55))),
    (0x1098019000900090, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c008028_10040804000c0 : Winning 27 0x200c008028 0x10040804000c0 :=
  nodePacked 54 0 false
    [(0x4000000000607, .force 53 21 (.force 51 39 (.force 25 24 (.force 49 13 (.fork 57 60 61))))),
    (0xffb0ff8f70bf4910, .force 25 24 (.force 13 49 (.force 1 9 (.fork 0 2 10)))),
    (0x2001003003000, .force 53 21 (.force 55 52 (.force 51 39 (.force 59 63 (.force 11 43 (.force 57 60 (.fork 56 41 58))))))),
    (0x8000000000000, .force 21 53 (.force 25 24 (.force 17 29 (.force 49 13 (.force 1 33 (.fork 0 2 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c008028_1070000002800 : Winning 27 0x200c008028 0x1070000002800 :=
  nodePacked 43 0 false
    [(0x7ff67057737f57d7, .force 63 23 (.force 47 31 (.fork 39 35 51))),
    (0x8000000080800000, .force 51 39 (.force 25 24 (.force 0 10 (.force 17 34 (.fork 21 29 53))))),
    (0x8808800000000, .force 23 63 (.force 31 19 (.fork 21 16 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c400018_8000d000200080 : Winning 27 0x200c400018 0x8000d000200080 :=
  nodePacked 23 0 false
    [(0xff7eff0db31b7f67, .force 18 30 (.fork 48 15 33)),
    (0x1000240048000, .force 19 31 (.fork 25 24 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c400018_b0004000200020 : Winning 27 0x200c400018 0xb0004000200020 :=
  nodePacked 54 0 false
    [(0xff0eff9db39b7fc7, .force 18 30 (.fork 48 15 33)),
    (0x1000240048000, .force 25 24 (.force 19 28 (.force 51 35 (.fork 60 41 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c410001_800d002008000 : Winning 27 0x200c410001 0x800d002008000 :=
  nodePacked 12 1 false
    [(0x7ff07b0e719e6ffe, .force 21 31 (.force 32 48 (.fork 42 47 63))),
    (0x80200000, .force 52 7 (.force 48 32 (.force 18 30 (.force 60 56 (.fork 3 33 41))))),
    (0x8007840100000000, .force 18 30 (.force 19 17 (.fork 31 21 23)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c600004_20044400010008 : Winning 27 0x200c600004 0x20044400010008 :=
  nodePacked 46 0 false
    [(0xffdfbb9b6006fff3, .force 23 20 (.force 19 31 (.fork 25 24 28))),
    (0x82080000, .force 23 20 (.force 7 52 (.force 15 48 (.fork 39 51 55)))),
    (0x900000, .force 7 52 (.force 15 48 (.force 25 24 (.force 28 19 (.force 13 49 (.force 12 14 (.fork 29 17 63))))))),
    (0x11000000, .force 7 52 (.force 15 48 (.force 39 51 (.fork 23 20 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c600004_20444000010008 : Winning 27 0x200c600004 0x20444000010008 :=
  nodePacked 34 0 false
    [(0xffdbbb9bb39afff3, .fork 18 30 50),
    (0x4000040040000, .force 23 20 (.force 19 31 (.fork 25 24 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200e200040_e0004001400000 : Winning 27 0x200e200040 0xe0004001400000 :=
  nodePacked 52 0 false
    [(0x8408449400801481, .force 49 13 (.force 17 29 (.force 16 31 (.force 18 19 (.force 33 1 (.fork 48 3 15)))))),
    (0x7b06bb0bd01d6b1e, .force 15 48 (.force 51 39 (.force 17 29 (.force 0 34 (.force 10 5 (.fork 42 58 63)))))),
    (0x20020020, .force 31 16 (.force 13 49 (.force 19 23 (.force 15 48 (.force 12 14 (.force 3 9 (.fork 51 35 39))))))),
    (0x8000, .force 49 13 (.force 17 29 (.force 16 31 (.force 33 1 (.force 18 19 (.force 48 3 (.force 0 32 (.fork 51 34 50))))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym36 (by decide +kernel) (by decide +kernel) win_7042280000_8008004470000,
     True.intro⟩

public theorem win_200e210000_44481080000 : Winning 27 0x200e210000 0x44481080000 :=
  nodePacked 46 0 false
    [(0x7ff0bb9b50d40fff, .force 13 49 (.force 15 48 (.force 12 14 (.fork 29 17 63)))),
    (0x8001000000009000, .force 53 5 (.force 49 13 (.force 61 57 (.force 17 29 (.fork 1 33 41))))),
    (0xe000000006000, .force 53 5 (.force 48 15 (.force 63 58 (.fork 29 12 17)))),
    (0x20020000, .force 53 5 (.force 49 13 (.force 61 57 (.force 48 15 (.force 63 58 (.force 60 62 (.force 56 52 (.fork 41 1 11))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200e210000_444081080000 : Winning 27 0x200e210000 0x444081080000 :=
  nodePacked 34 0 false
    [(0x9009000009001, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0xfff6bb0b50d46ffe, .force 15 48 (.force 51 39 (.fork 17 0 29))),
    (0x20020000, .force 48 15 (.force 32 0 (.force 49 13 (.force 50 51 (.force 18 2 (.fork 33 3 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2014680000_8000042010028 : Winning 27 0x2014680000 0x8000042010028 :=
  nodePacked 12 0 false
    [(0xeee6efdfa9966707, .force 52 7 (.force 60 44 (.fork 48 15 56))),
    (0x10000000000090, .force 23 20 (.force 31 27 (.force 15 48 (.force 63 47 (.force 60 44 (.force 62 61 (.fork 42 0 2))))))),
    (0x1100100000000840, .force 7 52 (.force 23 20 (.force 39 55 (.force 36 38 (.fork 48 15 24))))),
    (0x1000000008000, .force 20 23 (.force 60 44 (.force 0 40 (.force 4 8 (.fork 52 7 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2014680000_8000042011008 : Winning 27 0x2014680000 0x8000042011008 :=
  nodePacked 38 0 false
    [(0xed07ff9fa996ef07, .force 6 54 (.force 5 53 (.fork 4 7 55))),
    (0x90000000000090, .force 14 50 (.force 53 5 (.force 6 54 (.force 10 2 (.force 58 42 (.fork 48 15 63)))))),
    (0x1260000000000020, .force 23 20 (.force 7 52 (.fork 39 36 55)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014680000_8000042011048,
     True.intro⟩

public theorem win_2014680000_8004042010008 : Winning 27 0x2014680000 0x8004042010008 :=
  nodePacked 12 0 false
    [(0xeee6ed97a9966777, .force 52 7 (.force 60 44 (.fork 48 15 56))),
    (0x10000000000880, .force 5 53 (.force 20 23 (.force 60 44 (.force 0 40 (.fork 15 10 48))))),
    (0x1000000008000, .force 20 23 (.force 60 44 (.force 0 40 (.force 4 8 (.fork 52 7 36))))),
    (0x1100120800000000, .force 20 23 (.force 52 7 (.force 36 4 (.fork 48 15 24))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080040409_4610024 : Winning 27 0x2080040409 0x4610024 :=
  nodePacked 23 1 false
    [(0x3f77735f61127352, .force 27 19 (.force 63 43 (.force 15 47 (.force 39 51 (.fork 7 11 55))))),
    (0x8000880000008880, .force 19 27 (.force 33 48 (.force 41 45 (.force 51 35 (.force 17 34 (.force 49 1 (.force 25 13 (.force 9 57 (.fork 12 6 38))))))))),
    (0x88008008080000, .force 33 48 (.force 45 41 (.force 63 43 (.force 47 15 (.force 46 44 (.force 12 29 (.force 9 6 (.fork 8 4 11)))))))),
    (0x12000000, .force 63 43 (.force 15 47 (.force 7 11 (.force 39 55 (.fork 27 19 51)))))]
    [42, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080840409_40004610024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080840409_4000000004610024,
     True.intro⟩

public theorem win_2080040409_4710020 : Winning 27 0x2080040409 0x4710020 :=
  nodePacked 23 1 false
    [(0x4000c20020006, .force 27 19 (.force 63 43 (.force 15 47 (.force 39 51 (.fork 7 11 55))))),
    (0xfff3ffd34000fbd0, .force 19 27 (.force 51 35 (.force 34 17 (.fork 2 1 50)))),
    (0x800000a080000, .force 2 1 (.force 6 14 (.force 9 12 (.force 11 8 (.force 15 7 (.fork 63 43 47))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080840409_5710020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080840409_14710020,
     True.intro⟩

public theorem win_2080040409_4e10020 : Winning 27 0x2080040409 0x4e10020 :=
  nodePacked 20 1 false
    [(0x200e0000000a6206, .force 33 48 (.force 40 60 (.force 41 45 (.force 42 43 (.force 32 47 (.force 35 34 (.fork 44 36 38))))))),
    (0xdff0fd907b0099d0, .force 2 1 (.force 33 48 (.force 34 50 (.force 35 32 (.fork 51 17 19))))),
    (0x4d00000000, .force 1 2 (.force 33 48 (.force 41 45 (.force 49 17 (.force 25 13 (.force 9 57 (.force 8 11 (.fork 12 4 6)))))))),
    (0x1000000000000, .force 2 1 (.force 34 50 (.force 40 60 (.force 51 17 (.force 35 19 (.force 33 32 (.force 41 45 (.force 38 44 (.fork 42 43 46)))))))))]
    [33, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080140409_204e10020,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208014040b_20004e10024),
     True.intro⟩

public theorem win_2080040409_204610020 : Winning 27 0x2080040409 0x204610020 :=
  nodePacked 12 1 false
    [(0x6006, .force 9 6 (.fork 8 4 11)),
    (0xffffffdd7b0a8990, .force 6 9 (.fork 2 1 14))]
    [6, 9, 20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080041409_204610060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080041409_204610220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080041409_204710020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080041409_204e10020,
     True.intro⟩

public theorem win_208040020a_4004210030 : Winning 27 0x208040020a 0x4004210030 :=
  nodePacked 55 0 false
    [(0x7f6b77077b0e3545, .force 7 52 (.force 23 39 (.force 63 43 (.fork 15 11 47)))),
    (0x8010889800908880, .force 6 12 (.force 41 60 (.force 45 33 (.force 25 57 (.force 13 49 (.force 28 19 (.fork 29 30 61)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2088408012_2080024800a00000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2088408012_2080124000a00000,
     True.intro⟩

public theorem win_208040020a_4004214020 : Winning 27 0x208040020a 0x4004214020 :=
  nodePacked 50 0 false
    [(0xed79dd9d39901dc5, .force 41 60 (.force 33 45 (.force 49 17 (.fork 25 13 57)))),
    (0x2020000020a2000, .force 41 60 (.force 33 45 (.force 18 48 (.fork 2 0 34)))),
    (0x200240048000, .force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 49 13 48))))),
    (0x1000020000000000, .force 7 52 (.force 2 0 (.force 18 34 (.force 42 62 (.force 48 33 (.force 51 49 (.force 47 32 (.force 35 19 (.fork 15 11 63)))))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_28c2008010_2080124020200000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_28c2008010_80124020200002,
     True.intro⟩

public theorem win_208040020a_4004004210020 : Winning 27 0x208040020a 0x4004004210020 :=
  nodePacked 14 0 false
    [(0x8001040100009445, .force 41 60 (.force 25 57 (.force 49 13 (.fork 33 17 45)))),
    (0x7f7afb9e7b9e2980, .force 2 0 (.fork 6 10 12))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208040420a_4004004210030,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208040420a_84004004210020,
     True.intro⟩

public theorem win_208040020a_80004004210020 : Winning 27 0x208040020a 0x80004004210020 :=
  nodePacked 4 0 false
    [(0x1145, .force 41 60 (.force 25 57 (.force 49 13 (.fork 33 17 45)))),
    (0xff7bff9f7b9eac80, .force 0 2 (.fork 12 6 8))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208040021a_80004004214020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208040021a_84004004210020,
     True.intro⟩

public theorem win_2081600008_900000000e000020 : Winning 27 0x2081600008 0x900000000e000020 :=
  nodePacked 12 0 false
    [(0xbceffcf700fef47, .force 20 23 (.force 36 48 (.fork 52 4 7))),
    (0x430000000900090, .force 6 9 (.force 38 54 (.fork 36 39 48))),
    (0x1000000000, .force 6 9 (.force 20 23 (.force 16 28 (.force 38 54 (.force 4 55 (.force 0 8 (.force 32 48 (.force 42 47 (.fork 2 1 62))))))))),
    (0x1000000000000, .force 20 23 (.force 52 7 (.force 4 36 (.force 6 9 (.fork 38 54 55)))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081601008_b00000000e000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081601008_d00000000e000020,
     True.intro⟩

public theorem win_2082400408_20004210022 : Winning 27 0x2082400408 0x20004210022 :=
  nodePacked 61 0 false
    [(0xdefddddd0994d3d5, .force 13 49 (.force 29 45 (.fork 28 19 30))),
    (0x2200260020000, .force 7 52 (.force 19 28 (.force 23 27 (.force 63 43 (.fork 15 11 47))))),
    (0x10080000, .force 13 49 (.force 45 29 (.force 7 52 (.force 11 15 (.force 9 8 (.force 6 12 (.force 38 54 (.force 2 14 (.force 42 62 (.force 46 34 (.fork 47 32 44)))))))))))]
    [11, 13, 56] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14004281004_4000040012500100,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14004281004_4000040012510000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14004281004_4800040012500000,
     True.intro⟩

public theorem win_2082400408_20004210820 : Winning 27 0x2082400408 0x20004210820 :=
  nodePacked 56 0 false
    [(0xdef7ed07600663d5, .force 19 28 (.force 27 23 (.force 51 35 (.force 39 15 (.fork 38 12 36))))),
    (0x100010089000, .force 49 13 (.force 52 7 (.force 48 60 (.force 18 33 (.force 50 51 (.force 2 34 (.force 62 42 (.force 54 58 (.fork 6 14 38))))))))),
    (0xd809900000, .force 28 19 (.force 30 29 (.force 13 49 (.force 52 7 (.force 60 48 (.force 15 45 (.fork 12 14 44))))))),
    (0x8000000000000, .force 28 19 (.force 30 29 (.force 52 7 (.force 60 48 (.force 12 44 (.force 15 45 (.fork 13 14 49)))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1008082001408_8000008038021,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1008082001408_8000408018021,
     True.intro⟩

public theorem win_2082400408_100020004210020 : Winning 27 0x2082400408 0x100020004210020 :=
  nodePacked 11 0 false
    [(0xdeeffddf799e7355, .fork 7 15 52),
    (0x10000000008080, .force 8 9 (.force 19 28 (.force 27 23 (.fork 59 42 43))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082400c08_100020004210022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082400c08_2100020004210020,
     True.intro⟩

public theorem win_2082400408_2000020004210020 : Winning 27 0x2082400408 0x2000020004210020 :=
  nodePacked 1 0 false
    [(0x4810040000008385, .force 49 13 (.force 19 28 (.force 33 17 (.force 48 18 (.fork 51 35 50))))),
    (0x96eff9df799e7050, .force 7 52 (.force 11 15 (.force 8 9 (.force 42 59 (.fork 2 0 62)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208240040a_2000020004210820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208240040a_2100020004210020,
     True.intro⟩

public theorem win_2082600400_8420040004080000 : Winning 27 0x2082600400 0x8420040004080000 :=
  nodePacked 48 0 false
    [(0x7b46f30f7807eb07, .force 20 23 (.force 52 7 (.force 36 4 (.force 12 24 (.fork 38 39 51))))),
    (0x1028, .force 29 17 (.force 13 49 (.force 30 28 (.force 52 7 (.force 60 56 (.fork 45 15 61)))))),
    (0x9808d0019000d0, .force 17 29 (.force 49 13 (.force 33 1 (.force 3 18 (.fork 41 45 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082610000_1000004088021 : Winning 27 0x2082610000 0x1000004088021 :=
  nodePacked 10 1 false
    [(0xfff6ffdb08047bde, .force 20 23 (.force 29 17 (.fork 28 24 30))),
    (0x51000000, .force 17 29 (.force 20 23 (.force 49 13 (.force 1 33 (.force 52 7 (.force 61 41 (.force 53 57 (.force 55 54 (.fork 4 36 38))))))))),
    (0x8000400000000, .force 20 23 (.force 28 24 (.fork 29 17 30)))]
    [17, 20, 23, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082610400_10000040a8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082610400_1000004188021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082610400_1000004888021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2082610400_1000014808021,
     True.intro⟩

public theorem win_2082610000_10000048a0001 : Winning 27 0x2082610000 0x10000048a0001 :=
  nodePacked 51 1 false
    [(0x6a06ff9f7914ef0e, .force 7 52 (.force 5 53 (.force 4 6 (.fork 38 12 55)))),
    (0x85900040000010d0, .force 53 5 (.force 49 13 (.force 57 61 (.force 60 54 (.fork 41 3 9))))),
    (0x20, .force 49 13 (.force 38 12 (.force 54 6 (.force 57 60 (.force 61 53 (.fork 41 1 9)))))),
    (0x1040000000000000, .force 52 7 (.force 13 49 (.force 5 53 (.force 1 9 (.force 61 41 (.force 29 45 (.force 12 38 (.force 63 46 (.fork 15 14 47)))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2082610008_80000000048a8020,
     True.intro⟩

public theorem win_2082610000_1000024880001 : Winning 27 0x2082610000 0x1000024880001 :=
  nodePacked 42 1 false
    [(0x33027bde59166a0a, .force 2 62 (.force 47 32 (.force 53 5 (.force 52 7 (.force 55 54 (.force 59 8 (.fork 63 15 51))))))),
    (0xc000000000000004, .force 59 8 (.force 49 13 (.force 53 5 (.force 61 57 (.force 52 7 (.force 55 54 (.force 32 47 (.force 1 41 (.force 33 17 (.force 34 35 (.fork 38 4 46))))))))))),
    (0xdc0000000010d0, .force 8 59 (.force 47 32 (.force 53 5 (.force 49 13 (.force 61 57 (.force 62 2 (.fork 63 15 60))))))),
    (0x120, .force 2 62 (.force 7 52 (.force 13 49 (.force 47 32 (.force 15 63 (.force 3 11 (.force 12 14 (.force 9 6 (.fork 41 57 60))))))))),
    (0x800800100008400, .force 2 62 (.force 7 52 (.force 5 53 (.force 6 4 (.force 13 49 (.force 9 1 (.force 12 3 (.fork 38 51 54)))))))),
    (0x420000000000000, .force 47 32 (.force 59 8 (.force 63 15 (.force 51 55 (.force 12 38 (.force 62 2 (.force 60 61 (.force 44 28 (.force 45 46 (.fork 41 3 33))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082610000_21000004880001 : Winning 27 0x2082610000 0x21000004880001 :=
  nodePacked 63 1 false
    [(0x7fd40fdb59140ffe, .force 29 17 (.force 15 47 (.force 12 46 (.fork 13 14 49)))),
    (0xd0000000d000, .force 29 17 (.force 13 49 (.force 61 45 (.force 60 62 (.fork 41 1 3))))),
    (0x2000000002000, .force 52 7 (.force 47 15 (.force 42 32 (.force 59 8 (.force 29 17 (.force 12 46 (.fork 51 38 55))))))),
    (0x200420020000, .force 15 47 (.force 7 52 (.force 3 11 (.force 13 49 (.force 12 14 (.force 9 6 (.fork 41 57 60))))))),
    (0x8000000000000, .force 49 13 (.force 17 29 (.force 15 47 (.force 1 33 (.force 7 52 (.force 3 11 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2084600001_1040100050008 : Winning 27 0x2084600001 0x1040100050008 :=
  nodePacked 33 1 false
    [(0xa602220002003202, .force 52 7 (.force 53 5 (.force 55 54 (.force 4 38 (.fork 20 23 36))))),
    (0x59dcd9dc7990cd94, .force 5 53 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000000060, .force 41 45 (.force 1 61 (.force 23 20 (.force 19 27 (.force 49 17 (.fork 25 13 28))))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2284600001_1040100070008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2284600001_10401000d0008,
     True.intro⟩

public theorem win_2084600001_1040100070000 : Winning 27 0x2084600001 0x1040100070000 :=
  nodePacked 19 1 false
    [(0xfffefbdc7300fff6, .fork 23 20 27),
    (0x8900000, .force 5 53 (.force 7 52 (.force 4 6 (.force 12 8 (.force 15 10 (.force 14 13 (.fork 38 50 55)))))))]
    [3, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084680001_1040100070008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084680001_1040300070000,
     True.intro⟩

public theorem win_2084600001_10401000d0000 : Winning 27 0x2084600001 0x10401000d0000 :=
  nodePacked 17 1 false
    [(0x3006220c22002006, .force 20 23 (.force 52 7 (.force 53 5 (.force 55 54 (.fork 4 36 38))))),
    (0xcff8d9d05990dff0, .force 25 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61)))))]
    [3, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084620001_10401000d0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084620001_10403000d0000,
     True.intro⟩

public theorem win_2084600001_1040300050000 : Winning 27 0x2084600001 0x1040300050000 :=
  nodePacked 3 1 false
    [(0xeffef8d07b00fff6, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 5 53 (.force 15 10 (.fork 7 11 52)))]
    [17, 19, 34, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084600009_1040300070000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084600009_10403000d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084600009_1040700050000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084600009_1040b00050000,
     True.intro⟩

public theorem win_2086400001_1840100090000 : Winning 27 0x2086400001 0x1840100090000 :=
  nodePacked 21 1 false
    [(0xfff63b0040846ffe, .force 17 29 (.force 27 24 (.force 51 34 (.force 39 15 (.fork 38 12 36))))),
    (0x40de39109000, .force 13 49 (.force 5 53 (.force 1 9 (.force 3 2 (.fork 41 60 61))))),
    (0x8000000020000, .force 18 30 (.force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2086400400_20040000208021 : Winning 27 0x2086400400 0x20040000208021 :=
  nodePacked 63 1 false
    [(0xccf88cf098308ce, .force 28 19 (.fork 30 18 29)),
    (0x7310731060147310, .force 19 28 (.fork 27 24 23)),
    (0x10000000, .force 7 52 (.force 27 24 (.force 23 19 (.force 43 3 (.force 59 11 (.fork 55 39 51)))))),
    (0x80000, .force 13 49 (.force 30 18 (.force 29 28 (.force 46 12 (.force 62 14 (.fork 61 45 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208c018000_1901100200000 : Winning 27 0x208c018000 0x1901100200000 :=
  nodePacked 40 0 false
    [(0xfffe0ece00006fff, .force 19 23 (.force 18 17 (.force 22 30 (.fork 25 24 28)))),
    (0x1000, .force 24 25 (.force 20 28 (.force 60 0 (.force 45 30 (.force 41 33 (.fork 56 8 11)))))),
    (0x70de0000, .force 51 39 (.force 25 24 (.force 12 38 (.fork 13 14 49)))),
    (0x2000000, .force 23 19 (.force 39 51 (.force 7 55 (.force 3 11 (.force 22 52 (.force 30 18 (.fork 60 41 45)))))))]
    [24, 45, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_24c4018000_1800b00240000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_24c4018000_1808b00200000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_24c4018000_1880b00200000,
     True.intro⟩

public theorem win_208c018000_1910100200000 : Winning 27 0x208c018000 0x1910100200000 :=
  nodePacked 36 0 false
    [(0xfff60e0e73de7fff, .fork 39 38 51),
    (0x800c000000000, .force 19 23 (.force 18 17 (.force 22 30 (.fork 25 24 28))))]
    [45, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22c4018000_1808d00200000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22c4018000_1880d00200000,
     True.intro⟩

public theorem win_208c018000_1b00100200000 : Winning 27 0x208c018000 0x1b00100200000 :=
  nodePacked 46 0 false
    [(0xfff00e0e70de0fff, .force 25 24 (.force 13 49 (.force 12 14 (.fork 51 38 39)))),
    (0xe00c000007000, .force 19 23 (.force 18 17 (.force 22 30 (.fork 25 24 28)))),
    (0x3000000, .force 23 19 (.force 39 51 (.force 7 55 (.force 22 52 (.force 30 18 (.force 14 62 (.fork 38 36 50)))))))]
    [36, 40] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14032081000_8101d00400000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14032081000_8101b00400000,
     True.intro⟩

public theorem win_208c018000_1d00100200000 : Winning 27 0x208c018000 0x1d00100200000 :=
  nodePacked 45 0 false
    [(0xeffe0ece11007fff, .force 19 23 (.force 18 17 (.fork 30 22 60))),
    (0x1000000040de0000, .force 25 24 (.force 13 49 (.force 51 39 (.fork 12 14 38)))),
    (0x22000000, .force 30 60 (.force 19 23 (.fork 18 17 22)))]
    [36, 40] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5032081000_8110d00400000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5032081000_8110b00400000,
     True.intro⟩

public theorem win_2182400008_10000000b0005 : Winning 27 0x2182400008 0x10000000b0005 :=
  nodePacked 18 1 false
    [(0x6ee67bda7db07772, .force 7 52 (.force 15 11 (.fork 47 42 63))),
    (0x8110840000008880, .force 13 49 (.force 30 26 (.force 29 28 (.force 45 61 (.fork 41 33 60))))),
    (0x1000000000000000, .force 47 42 (.force 63 15 (.force 43 23 (.force 39 35 (.force 38 36 (.force 6 54 (.fork 12 9 51)))))))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182440008_10004000b0005,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182440008_90000000b0005,
     True.intro⟩

public theorem win_2182400008_10000000d0005 : Winning 27 0x2182400008 0x10000000d0005 :=
  nodePacked 17 1 false
    [(0x1002220200002222, .force 21 29 (.force 47 42 (.force 15 63 (.fork 7 11 52)))),
    (0xeff8ddd87db0ddd0, .force 49 13 (.force 33 1 (.fork 41 45 60)))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182420008_10004000d0005,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182420008_50000000d0005,
     True.intro⟩

public theorem win_2182400008_1000010110005 : Winning 27 0x2182400008 0x1000010110005 :=
  nodePacked 24 1 false
    [(0xe6ee60de6caeeef2, .force 42 47 (.force 8 59 (.force 41 60 (.fork 40 43 56)))),
    (0x800190000001100, .force 60 41 (.force 7 52 (.force 15 11 (.fork 47 42 63)))),
    (0x110860000000000, .force 27 26 (.force 19 23 (.force 51 35 (.force 39 15 (.fork 38 12 36)))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182441000_90000000b0101,
     True.intro⟩

public theorem win_2182400008_1000011010005 : Winning 27 0x2182400008 0x1000011010005 :=
  nodePacked 20 1 false
    [(0x7ffe73ce6c0e6ff2, .force 23 21 (.force 47 42 (.fork 63 15 43))),
    (0x80008c0000a08000, .force 41 60 (.force 52 7 (.force 36 4 (.force 44 40 (.fork 38 35 39)))))]
    [12, 36] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182421000_10000000d0109,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182421000_10002000d0101,
     True.intro⟩

public theorem win_2182400008_10000200b0001 : Winning 27 0x2182400008 0x10000200b0001 :=
  nodePacked 18 1 false
    [(0x6ee67bda5db07776, .force 7 52 (.force 15 11 (.fork 47 42 63))),
    (0x1110000000008880, .force 42 47 (.force 2 62 (.force 34 50 (.force 38 46 (.force 12 51 (.force 49 13 (.fork 6 9 54))))))),
    (0x8000840000000000, .force 30 26 (.force 7 52 (.force 15 11 (.fork 60 41 45))))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182440008_10004200b0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182440008_90000200b0001,
     True.intro⟩

public theorem win_2182400008_10000200d0001 : Winning 27 0x2182400008 0x10000200d0001 :=
  nodePacked 17 1 false
    [(0x6eee7bde5db07776, .force 7 52 (.force 15 11 (.fork 47 42 63))),
    (0x8110840000008880, .force 49 13 (.force 33 1 (.fork 41 45 60))),
    (0x1000000000000000, .force 47 42 (.force 49 13 (.force 33 1 (.force 63 15 (.force 43 23 (.fork 35 34 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182400008_1000210110001 : Winning 27 0x2182400008 0x1000210110001 :=
  nodePacked 24 1 false
    [(0xe6ee60dc6caeeef6, .force 42 47 (.force 8 59 (.force 41 60 (.fork 40 43 56)))),
    (0x800190000001100, .force 60 41 (.force 7 52 (.force 15 11 (.fork 47 42 63)))),
    (0x110860000000000, .force 27 26 (.force 19 23 (.force 51 35 (.force 39 15 (.fork 38 12 36)))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182441000_90010000b0001,
     True.intro⟩

public theorem win_2182400008_1000211010001 : Winning 27 0x2182400008 0x1000211010001 :=
  nodePacked 20 1 false
    [(0x7ffe73cc6c0e6ff6, .force 23 21 (.force 47 42 (.fork 63 15 43))),
    (0x80008c0000a08000, .force 41 60 (.force 52 7 (.force 36 4 (.force 44 40 (.fork 38 35 39)))))]
    [12, 36] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182421000_10010000d0009,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182421000_10012000d0001,
     True.intro⟩

public theorem win_2182420000_1000000090421 : Winning 27 0x2182420000 0x1000000090421 :=
  nodePacked 15 1 false
    [(0x7ffe7bde7db47bde, .fork 47 42 63),
    (0x8000840000000000, .force 7 52 (.force 3 11 (.force 60 41 (.force 30 45 (.fork 29 21 28)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
