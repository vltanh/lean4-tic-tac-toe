module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_8000102000 : Winning 30 0x200003 0x8000102000 :=
  nodePacked 48 2 false
    [(0x7bdefb5e7bce5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000108000 : Winning 30 0x200003 0x8000108000 :=
  nodePacked 51 2 false
    [(0x7777bb3bddcd6fec, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8880444022001010, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 12 25 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000401000 : Winning 30 0x200003 0x8000401000 :=
  nodePacked 37 2 false
    [(0xdfdddd5ddd9dcddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000402000 : Winning 30 0x200003 0x8000402000 :=
  nodePacked 48 2 false
    [(0x7bfe7b5e7b9e5bdc, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8400800080008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2100010000, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 33 17 (.fork 3 2 18)))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 41 61 (.force 42 63 (.force 37 47 (.fork 33 18 45)))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000408000 : Winning 30 0x200003 0x8000408000 :=
  nodePacked 51 2 false
    [(0x7777bb3bdd9d0fec, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000005010, .force 2 3 (.force 41 61 (.force 17 34 (.force 49 33 (.force 25 29 (.force 9 57 (.fork 13 5 37))))))),
    (0x422022000, .force 2 3 (.force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8008000004 : Winning 30 0x200003 0x8008000004 :=
  nodePacked 15 3 false
    [(0x7bfefb0e73de7bd8, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.force 3 7 (.force 22 60 (.fork 23 20 43)))))))),
    (0x8401045184010000, .force 41 61 (.force 5 10 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0x2000000000, .force 5 10 (.force 13 9 (.force 14 12 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 63 42 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8008000008 : Winning 30 0x200003 0x8008000008 :=
  nodePacked 15 2 false
    [(0x7fde7b5d73da7bd4, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x20002200000420, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x8001840084050000, .force 41 61 (.force 5 10 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8008008000 : Winning 30 0x200003 0x8008008000 :=
  nodePacked 51 2 false
    [(0x70000b000050000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xff7f07ff78f7ff0, .force 41 61 (.force 3 2 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8008100000 : Winning 30 0x200003 0x8008100000 :=
  nodePacked 15 2 false
    [(0x7fde7b5f73ce7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8021842084010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8008400000 : Winning 30 0x200003 0x8008400000 :=
  nodePacked 15 2 false
    [(0x7bde7b5f739e7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20002000000420, .force 2 3 (.force 63 42 (.force 47 31 (.force 61 41 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44)))))))),
    (0x8401840084010000, .force 2 3 (.force 41 61 (.force 5 10 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8020000008 : Winning 30 0x200003 0x8020000008 :=
  nodePacked 37 2 false
    [(0x7bdefb5e5bde7bd4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x8401040184018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8020100000 : Winning 30 0x200003 0x8020100000 :=
  nodePacked 37 2 false
    [(0x7fde7b5f5bce7bdc, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8001840084018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8020400000 : Winning 30 0x200003 0x8020400000 :=
  nodePacked 37 2 false
    [(0xdddddd5ddd9ddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8080000004 : Winning 30 0x200003 0x8080000004 :=
  nodePacked 25 3 false
    [(0xdfdddd5f5dddddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8080000008 : Winning 30 0x200003 0x8080000008 :=
  nodePacked 25 2 false
    [(0x7f77bb3b5dddeee4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444400001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8080100000 : Winning 30 0x200003 0x8080100000 :=
  nodePacked 37 2 false
    [(0xddddfd5d5dcddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))),
    (0x2202020222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8080400000 : Winning 30 0x200003 0x8080400000 :=
  nodePacked 25 2 false
    [(0xcfdddd5f5d9dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000002228, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000000108 : Winning 30 0x200003 0x10000000108 :=
  nodePacked 37 2 false
    [(0xdedddcdddcdddcd4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [24, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20b0000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20e0000000,
     True.intro⟩

public theorem win_200003_10000002008 : Winning 30 0x200003 0x10000002008 :=
  nodePacked 25 2 false
    [(0x7777f2bbdd5dcee4, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x880004000801110, .force 17 29 (.force 49 33 (.force 61 41 (.force 53 57 (.force 51 34 (.force 48 50 (.fork 63 42 58))))))),
    (0x400020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 10 11 (.force 15 5 (.force 27 39 (.fork 26 24 58)))))))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 53 57 (.force 37 5 (.force 48 50 (.fork 32 16 47))))))))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 61 41 57))))))))),
    (0x80000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))),
    (0x8000000000000, .force 29 17 (.force 41 61 (.force 9 57 (.force 63 42 (.force 12 46 (.force 8 4 (.force 11 10 (.force 26 56 (.force 16 31 (.force 24 27 (.fork 48 32 36))))))))))),
    (0x8000000000000000, .force 17 29 (.force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000008004 : Winning 30 0x200003 0x10000008004 :=
  nodePacked 25 3 false
    [(0xddddfcdddddd5dd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 41 61 (.force 57 9 (.force 60 54 (.force 28 44 (.fork 22 3 19)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000008008 : Winning 30 0x200003 0x10000008008 :=
  nodePacked 25 2 false
    [(0xddddfcdddddd5554, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 42 63 (.force 8 59 (.force 12 4 (.force 11 10 (.force 51 38 (.force 48 50 (.force 16 32 (.fork 26 31 56))))))))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7080000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e080000000,
     True.intro⟩

public theorem win_200003_10000100100 : Winning 30 0x200003 0x10000100100 :=
  nodePacked 16 2 false
    [(0x7afeeace7ace7adc, .force 48 32 (.force 26 31 (.force 42 63 (.force 15 37 (.fork 10 5 58))))),
    (0x401103100000420, .force 2 3 (.force 26 31 (.force 42 63 (.force 22 62 (.force 18 30 (.force 17 19 (.fork 34 50 51))))))),
    (0x8000040084008000, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 41 61 (.force 37 45 (.force 5 53 (.fork 13 9 25))))))))]
    [24, 56] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_700020000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_d00020000,
     True.intro⟩

public theorem win_200003_10000102000 : Winning 30 0x200003 0x10000102000 :=
  nodePacked 48 2 false
    [(0x7fde7adeeace5bdc, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0x8020842004008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x111010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000108000 : Winning 30 0x200003 0x10000108000 :=
  nodePacked 25 2 false
    [(0xddddfcddddcd5ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000400100 : Winning 30 0x200003 0x10000400100 :=
  nodePacked 37 2 false
    [(0xdedddcdddc9ddcdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [24, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_10000b0000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_10000e0000000,
     True.intro⟩

public theorem win_200003_10000402000 : Winning 30 0x200003 0x10000402000 :=
  nodePacked 37 2 false
    [(0x7bde7adefb9e5bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x420000004000420, .force 41 61 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))),
    (0x8000, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 63 42 58))))))),
    (0x8000800100010000, .force 5 53 (.force 41 61 (.force 3 2 (.force 15 10 (.force 11 7 (.fork 26 48 56)))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7))))))),
    (0x1000000000000, .force 5 53 (.force 41 61 (.force 3 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 31 16 (.fork 63 42 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000408000 : Winning 30 0x200003 0x10000408000 :=
  nodePacked 25 2 false
    [(0xddddfcdddd9d5ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000800040 : Winning 30 0x200003 0x10000800040 :=
  nodePacked 25 2 false
    [(0xddfdfcdddd5ddd9c, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000800080 : Winning 30 0x200003 0x10000800080 :=
  nodePacked 55 2 false
    [(0x7777f0bbdd5def0c, .force 38 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x4000000010, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.force 51 59 (.force 19 35 (.force 25 28 (.fork 17 29 34)))))))),
    (0x80420021060, .force 3 2 (.force 41 61 (.force 63 42 (.force 51 59 (.force 35 19 (.fork 38 4 44)))))),
    (0x8020002000000, .force 4 38 (.force 3 2 (.force 12 8 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))))),
    (0x8800040000000000, .force 38 4 (.force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000800100 : Winning 30 0x200003 0x10000800100 :=
  nodePacked 25 2 false
    [(0xdcfdfcdddc5ddcdc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 38 12 (.fork 35 19 44)))))))]
    [24, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_180880000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_188800000,
     True.intro⟩

public theorem win_200003_10000800200 : Winning 30 0x200003 0x10000800200 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xfff4fef0ff50fdf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000800800 : Winning 30 0x200003 0x10000800800 :=
  nodePacked 37 2 false
    [(0xdfdddcdddd5dd5dc, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000802000 : Winning 30 0x200003 0x10000802000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xfff4fef0ff50dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000808000 : Winning 30 0x200003 0x10000808000 :=
  nodePacked 25 2 false
    [(0x77f7babbdd5d6eec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10001000100 : Winning 30 0x200003 0x10001000100 :=
  nodePacked 56 2 false
    [(0x100000000040000c, .force 41 61 (.force 26 11 (.force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))))),
    (0x46fff0fffc0ffef0, .force 41 61 (.force 3 2 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x88000c0002900000, .force 41 61 (.force 26 11 (.force 16 31 (.force 48 32 (.force 60 52 (.fork 3 2 22))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_210801_4000700,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_210801_80000700,
     True.intro⟩

public theorem win_200003_10002000008 : Winning 30 0x200003 0x10002000008 :=
  nodePacked 37 2 false
    [(0x7bde7add79da7bd4, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x21000004010420, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x80008000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 42 63 (.fork 32 35 47)))))),
    (0x400000200040000, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 15 10 (.force 12 14 (.force 26 48 (.force 31 16 (.force 63 47 (.force 29 46 (.fork 61 41 45))))))))),
    (0x8000800000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.force 15 10 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10002100000 : Winning 30 0x200003 0x10002100000 :=
  nodePacked 48 2 false
    [(0xa000e110e000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xfff4fef0ecc0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10002400000 : Winning 30 0x200003 0x10002400000 :=
  nodePacked 37 2 false
    [(0x7bde7adf69967bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x401000004010420, .force 41 61 (.force 33 45 (.force 17 49 (.force 42 63 (.force 32 47 (.fork 34 35 51)))))),
    (0x8020800080008000, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001080001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000081001000,
     True.intro⟩

public theorem win_200003_10002800000 : Winning 30 0x200003 0x10002800000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xfff4fef0fd50fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10008000004 : Winning 30 0x200003 0x10008000004 :=
  nodePacked 37 3 false
    [(0x7fde7ade73de7bd8, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x8001840184018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10008000008 : Winning 30 0x200003 0x10008000008 :=
  nodePacked 37 2 false
    [(0xdfdddcddd5ddddd4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10008100000 : Winning 30 0x200003 0x10008100000 :=
  nodePacked 25 2 false
    [(0xddfdfcddd5cddddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10008400000 : Winning 30 0x200003 0x10008400000 :=
  nodePacked 37 2 false
    [(0xdfdddcddd59ddddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 3 2 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10008800000 : Winning 30 0x200003 0x10008800000 :=
  nodePacked 31 2 false
    [(0x7fde70df735e7bdc, .force 26 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x21082000000420, .force 41 61 (.force 26 16 (.force 3 2 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x20000008000, .force 16 26 (.force 3 2 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))))),
    (0x4010000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.force 15 47 (.force 7 11 (.force 37 52 (.fork 5 10 53)))))))),
    (0x8000840000000000, .force 26 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10020000008 : Winning 30 0x200003 0x10020000008 :=
  nodePacked 37 2 false
    [(0x7bde7adedbde7bd4, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000000, .force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 5 10 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2080000102,
     True.intro⟩

public theorem win_200003_10020002000 : Winning 30 0x200003 0x10020002000 :=
  nodePacked 37 2 false
    [(0x5bde5adf5bde5bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421800084018420, .force 3 2 (.force 41 61 (.force 45 33 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))),
    (0x8000040000000000, .force 3 2 (.force 41 61 (.force 45 33 (.force 5 53 (.force 15 10 (.fork 60 22 30)))))),
    (0x200000000000, .force 61 41 (.force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_80000700,
     True.intro⟩

public theorem win_200003_10020100000 : Winning 30 0x200003 0x10020100000 :=
  nodePacked 37 2 false
    [(0xdfdddcddddcddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10020400000 : Winning 30 0x200003 0x10020400000 :=
  nodePacked 37 2 false
    [(0x7bde7adf5b9e7bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8401840084018400, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10020800000 : Winning 30 0x200003 0x10020800000 :=
  nodePacked 37 2 false
    [(0xdfdddcdddd5ddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10080000004 : Winning 30 0x200003 0x10080000004 :=
  nodePacked 25 3 false
    [(0xddddfcdd5dddddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10080000008 : Winning 30 0x200003 0x10080000008 :=
  nodePacked 25 2 false
    [(0xddddfcdd5dddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10080100000 : Winning 30 0x200003 0x10080100000 :=
  nodePacked 37 2 false
    [(0xdfdddcdd7dcddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10080400000 : Winning 30 0x200003 0x10080400000 :=
  nodePacked 37 2 false
    [(0x7bde7ade7b9e7bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10080800000 : Winning 30 0x200003 0x10080800000 :=
  nodePacked 25 2 false
    [(0xddddfcdd5555dddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_780000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d80000000,
     True.intro⟩

public theorem win_200003_20000000108 : Winning 30 0x200003 0x20000000108 :=
  nodePacked 17 2 false
    [(0x6777b0bbdd9deee4, .force 25 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x88804d4000001010, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 5 53 (.fork 15 10 26))))))),
    (0x22000000, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26)))))))),
    (0x8000400000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_20100400008,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_2004808000,
     True.intro⟩

public theorem win_200003_20000000140 : Winning 30 0x200003 0x20000000140 :=
  nodePacked 51 2 false
    [(0x7000a000d440c, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0xfff0fdf1ffd0bab0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000000180 : Winning 30 0x200003 0x20000000180 :=
  nodePacked 26 2 false
    [(0x7bfe79de7bde7a5c, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x1802180010020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x8400040000008400, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000002008 : Winning 30 0x200003 0x20000002008 :=
  nodePacked 51 2 false
    [(0x6f77b1bbdd1dcee4, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x80404022001110, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26)))))))),
    (0x8000080000800000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 12 38 (.force 4 8 (.force 24 36 (.force 26 27 (.fork 16 31 32))))))))),
    (0x400000000, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 17 29 (.force 49 33 (.force 48 50 (.force 53 58 (.force 54 52 (.fork 57 60 61)))))))))),
    (0x40000000000, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 49 33 (.force 48 50 (.force 53 58 (.force 54 52 (.fork 57 60 61))))))))))]
    [17, 22, 60] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_2020000000028,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_2020000400008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1002020000000008,
     True.intro⟩

public theorem win_200003_20000002040 : Winning 30 0x200003 0x20000002040 :=
  nodePacked 51 2 false
    [(0x7f77b9bbddddceac, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080440022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x4400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000002080 : Winning 30 0x200003 0x20000002080 :=
  nodePacked 51 2 false
    [(0x3100b000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xfff4edb0ffd0df70, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x4400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000002100 : Winning 30 0x200003 0x20000002100 :=
  nodePacked 51 2 false
    [(0x7002a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xfff0fdd1fdd0def0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x402020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 39 47 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000002200 : Winning 30 0x200003 0x20000002200 :=
  nodePacked 25 2 false
    [(0x7f77b0bfddddccec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x80804d4000001110, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 2 3 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 3 2 (.force 63 42 (.force 17 29 (.force 33 49 (.force 48 18 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000002800 : Winning 30 0x200003 0x20000002800 :=
  nodePacked 26 2 false
    [(0x7bfe79de7bde53dc, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x1802180010020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x8400040000008400, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000003000 : Winning 30 0x200003 0x20000003000 :=
  nodePacked 15 2 false
    [(0x7bde39dedbde4bdc, .force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x421402124010420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))),
    (0x8000840000000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
