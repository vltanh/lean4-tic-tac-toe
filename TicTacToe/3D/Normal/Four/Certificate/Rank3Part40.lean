module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_120000004 : Winning 30 0x200003 0x120000004 :=
  nodePacked 37 3 false
    [(0xdfdddddcddddddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 40 43 (.force 60 20 (.force 15 30 (.force 48 26 (.force 52 56 (.fork 22 3 7))))))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140000004 : Winning 30 0x200003 0x140000004 :=
  nodePacked 25 3 false
    [(0x7777fbba9dddeee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x8888044400001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140000008 : Winning 30 0x200003 0x140000008 :=
  nodePacked 25 2 false
    [(0x7777f3ba9d5deee4, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x88880c4400801110, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140100000 : Winning 30 0x200003 0x140100000 :=
  nodePacked 25 2 false
    [(0xcfddddde9dcd5ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x302222200000a220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140400000 : Winning 30 0x200003 0x140400000 :=
  nodePacked 25 2 false
    [(0x7737fbba9999eeac, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x88c8044400001150, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [18, 26] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7000020000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d000020000000,
     True.intro⟩

public theorem win_200003_180000004 : Winning 30 0x200003 0x180000004 :=
  nodePacked 25 3 false
    [(0xdfddddde5dddddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000404 : Winning 30 0x200003 0x200000404 :=
  nodePacked 5 3 false
    [(0xdfdddddddddd9098, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x22022300, .force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 40 43 (.force 48 16 (.force 60 20 (.force 52 56 (.fork 22 3 7))))))))),
    (0x2000000800, .force 42 63 (.force 9 13 (.force 41 61 (.force 25 57 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34)))))))),
    (0x220000000000, .force 37 53 (.force 42 63 (.force 13 9 (.force 25 49 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38)))))))),
    (0x2000000000000, .force 9 13 (.force 41 61 (.force 25 57 (.force 53 37 (.force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 6 3 7))))))))),
    (0x20000000000000, .force 9 13 (.force 41 61 (.force 42 63 (.force 40 43 (.force 57 25 (.force 60 20 (.force 3 22 (.force 51 54 (.force 34 17 (.force 38 46 (.fork 35 19 44))))))))))),
    (0x2000000000000000, .force 13 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 49 25 (.force 51 50 (.force 34 17 (.force 38 46 (.fork 39 27 36)))))))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_200000444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_200004404,
     True.intro⟩

public theorem win_200003_200000408 : Winning 30 0x200003 0x200000408 :=
  nodePacked 48 2 false
    [(0x7bde7bd07bde7bd4, .force 16 32 (.force 26 31 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x20800c80008020, .force 61 41 (.force 63 42 (.force 32 16 (.force 60 62 (.force 40 20 (.force 56 52 (.force 24 8 (.fork 36 12 44)))))))),
    (0x104010000, .force 61 41 (.force 63 42 (.force 58 53 (.force 60 62 (.force 40 20 (.force 56 52 (.force 59 57 (.force 55 51 (.force 4 38 (.fork 8 12 24)))))))))),
    (0x42000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 18 30 (.force 19 17 (.fork 28 24 25)))))))))),
    (0x8400000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200002004 : Winning 30 0x200003 0x200002004 :=
  nodePacked 26 3 false
    [(0x7bdefbdc7bde5bd8, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x8420042000008420, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x1000180010000, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200004004 : Winning 30 0x200003 0x200004004 :=
  nodePacked 10 3 false
    [(0x7bdefbdc7bde3bd8, .force 15 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25))))))),
    (0x8401040184010000, .force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000000, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200004008 : Winning 30 0x200003 0x200004008 :=
  nodePacked 48 2 false
    [(0x7bde7bd07bde3fd4, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x800d80018020, .force 61 41 (.force 63 42 (.force 60 62 (.force 52 56 (.force 53 58 (.force 54 55 (.fork 57 49 51))))))),
    (0x4000000, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))),
    (0x420002000000000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.force 42 63 (.fork 40 20 43))))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200100400 : Winning 30 0x200003 0x200100400 :=
  nodePacked 25 2 false
    [(0xdfddddddddcdd9dc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200104000 : Winning 30 0x200003 0x200104000 :=
  nodePacked 25 2 false
    [(0xdfddddddddcd9ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200400400 : Winning 30 0x200003 0x200400400 :=
  nodePacked 25 2 false
    [(0x7777fbb9dd9deaec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8888044400001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200404000 : Winning 30 0x200003 0x200404000 :=
  nodePacked 25 2 false
    [(0x7777fbb9dd9daeec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8888044400001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_210000004 : Winning 30 0x200003 0x210000004 :=
  nodePacked 25 3 false
    [(0xdfddddddcdddddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_210000008 : Winning 30 0x200003 0x210000008 :=
  nodePacked 48 2 false
    [(0x7bdefbd06bde7bd4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xd80018020, .force 61 41 (.force 63 42 (.force 60 62 (.force 52 56 (.force 53 58 (.force 54 55 (.fork 57 49 51))))))),
    (0x420002000000400, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.force 42 63 (.fork 40 20 43))))))),
    (0x4000000, .force 61 41 (.force 63 42 (.force 32 16 (.force 60 62 (.force 56 52 (.force 40 20 (.force 24 8 (.fork 36 12 44)))))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_210100000 : Winning 30 0x200003 0x210100000 :=
  nodePacked 16 2 false
    [(0x7bde7bd06bce7bdc, .force 63 42 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x8420842000008420, .force 48 32 (.force 3 2 (.force 41 61 (.force 26 31 (.force 56 11 (.fork 60 22 52)))))),
    (0x84000000, .force 32 48 (.force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 44 36 (.force 38 35 (.force 46 34 (.fork 47 37 45))))))))),
    (0x1000d00000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_210400000 : Winning 30 0x200003 0x210400000 :=
  nodePacked 25 2 false
    [(0xc088444000001114, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3f77bbbdcd9deee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220000004 : Winning 30 0x200003 0x220000004 :=
  nodePacked 12 3 false
    [(0x7f77bbb9ddddeee8, .force 4 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x80000000000110, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25)))))))),
    (0x8008440002020000, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x4400000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_240000004 : Winning 30 0x200003 0x240000004 :=
  nodePacked 25 3 false
    [(0x7777fbb99dddeee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x8888044400001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_240000008 : Winning 30 0x200003 0x240000008 :=
  nodePacked 48 2 false
    [(0x7bdefbd03bde7bd4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xd80018020, .force 61 41 (.force 63 42 (.force 60 62 (.force 52 56 (.force 53 58 (.force 54 55 (.fork 57 49 51))))))),
    (0x420002000000400, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 42 63 (.force 60 52 (.fork 40 20 43))))))),
    (0x4000000, .force 61 41 (.force 63 42 (.force 32 16 (.force 60 62 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52)))))))),
    (0x40000000000, .force 16 32 (.force 61 41 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_240100000 : Winning 30 0x200003 0x240100000 :=
  nodePacked 15 2 false
    [(0x7bde7bdd3bce7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421842084010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_240400000 : Winning 30 0x200003 0x240400000 :=
  nodePacked 26 2 false
    [(0x7bdefbdc0b9e7bdc, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x21002000008020, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58))))))),
    (0x40000000400, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))))),
    (0x84000001b0010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400002004 : Winning 30 0x200003 0x400002004 :=
  nodePacked 37 3 false
    [(0x7bda7bdb7bda1b98, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x42100008401c460, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000840000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b0000000000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e0000000000200,
     True.intro⟩

public theorem win_200003_400002008 : Winning 30 0x200003 0x400002008 :=
  nodePacked 37 2 false
    [(0x7bde3b9b7bde5bd4, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x421000084018420, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8000404000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 48 26 (.force 32 16 (.force 60 30 (.force 40 20 (.fork 42 43 47))))))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x800000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 48 26 (.force 32 16 (.force 60 30 (.force 40 20 (.fork 42 43 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400102000 : Winning 30 0x200003 0x400102000 :=
  nodePacked 12 2 false
    [(0x7f77bbbbddcdceec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x8080440000020110, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28))))))),
    (0x8004022000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400402000 : Winning 30 0x200003 0x400402000 :=
  nodePacked 37 2 false
    [(0x7fde7bda7b9e5bdc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x21000004008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000800180010000, .force 3 2 (.force 5 53 (.force 15 10 (.force 11 7 (.force 41 61 (.fork 26 48 56)))))),
    (0x40000000000, .force 5 53 (.force 15 10 (.force 26 48 (.force 16 31 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_402000008 : Winning 30 0x200003 0x402000008 :=
  nodePacked 37 2 false
    [(0x73de3b9b79de7ad4, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0xc21000084018520, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8000404000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 48 26 (.force 32 16 (.force 60 30 (.force 40 20 (.fork 42 43 47))))))))),
    (0x40000000000, .force 5 53 (.force 61 41 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 60 62 (.force 45 30 (.fork 13 9 29))))))))),
    (0x800000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 48 26 (.force 32 16 (.force 60 30 (.force 40 20 (.fork 42 43 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_402100000 : Winning 30 0x200003 0x402100000 :=
  nodePacked 15 2 false
    [(0x7bde7bdaf9ce7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_402400000 : Winning 30 0x200003 0x402400000 :=
  nodePacked 37 2 false
    [(0x2000000000fffc, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 45 33 (.force 35 39 (.fork 44 38 46))))))),
    (0xffdfffdbed970000, .force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_81001000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_81000001001000,
     True.intro⟩

public theorem win_200003_410000004 : Winning 30 0x200003 0x410000004 :=
  nodePacked 17 3 false
    [(0xddd9fdd00dd9dfd8, .force 49 33 (.force 25 29 (.force 37 13 (.force 61 41 (.fork 53 5 57))))),
    (0x22002b00000020, .force 25 29 (.force 41 61 (.force 42 63 (.force 8 59 (.force 40 43 (.force 56 24 (.force 11 26 (.fork 9 10 57)))))))),
    (0x20002000, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))))),
    (0xc2000000, .force 33 49 (.force 41 61 (.force 37 45 (.force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 18 3 19)))))))),
    (0x20000000000, .force 49 33 (.force 25 29 (.force 37 13 (.force 5 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x2200000000000000, .force 49 33 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_10000000000444,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_10000000004404,
     True.intro⟩

public theorem win_200003_410000008 : Winning 30 0x200003 0x410000008 :=
  nodePacked 25 2 false
    [(0xddddfdd9cdddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_410100000 : Winning 30 0x200003 0x410100000 :=
  nodePacked 16 2 false
    [(0x7bfefbd00bce7bdc, .force 48 32 (.force 26 31 (.force 42 63 (.force 15 37 (.fork 10 5 58))))),
    (0x8400042000008420, .force 48 32 (.force 3 2 (.force 41 61 (.force 26 31 (.force 56 11 (.fork 60 22 52)))))),
    (0x4000000, .force 32 48 (.force 2 3 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))))))),
    (0xe0000000, .force 3 2 (.force 48 32 (.force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))),
    (0x1000b00000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_410400000 : Winning 30 0x200003 0x410400000 :=
  nodePacked 25 2 false
    [(0xcfdddddbcd9dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000002228, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 3 2 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420000004 : Winning 30 0x200003 0x420000004 :=
  nodePacked 37 3 false
    [(0xdfd9ddd9ddd9ddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x2002220202022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b0000000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e0000000000100,
     True.intro⟩

public theorem win_200003_420000008 : Winning 30 0x200003 0x420000008 :=
  nodePacked 37 2 false
    [(0x7bde7bdadbde7bd4, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420100000 : Winning 30 0x200003 0x420100000 :=
  nodePacked 37 2 false
    [(0xdfddddd9ddcddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420400000 : Winning 30 0x200003 0x420400000 :=
  nodePacked 37 2 false
    [(0x7bde7bdb5b9e7bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8401840084018400, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800002004 : Winning 30 0x200003 0x800002004 :=
  nodePacked 37 3 false
    [(0x7fde7bd6fbde1b98, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x20000000000420, .force 42 63 (.force 41 61 (.force 45 33 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x10000c040, .force 53 5 (.force 61 41 (.force 49 57 (.force 63 42 (.force 48 58 (.force 51 50 (.fork 17 33 34))))))),
    (0x8001840004010000, .force 41 61 (.force 5 53 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800004004 : Winning 30 0x200003 0x800004004 :=
  nodePacked 10 3 false
    [(0x7bfefbd67bde3bd8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 8 9 (.fork 59 25 27))))))),
    (0x8401040184010000, .force 5 15 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800004008 : Winning 30 0x200003 0x800004008 :=
  nodePacked 51 2 false
    [(0x7777fbb0ddddaee4, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044000001110, .force 17 34 (.force 25 29 (.force 41 61 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x722020000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800104000 : Winning 30 0x200003 0x800104000 :=
  nodePacked 25 2 false
    [(0xddddfdd5ddcd9ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800404000 : Winning 30 0x200003 0x800404000 :=
  nodePacked 25 2 false
    [(0x7777fbb3dd9daeec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8888044400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_810000004 : Winning 30 0x200003 0x810000004 :=
  nodePacked 25 3 false
    [(0xddddfdd5cdddddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_810000008 : Winning 30 0x200003 0x810000008 :=
  nodePacked 25 2 false
    [(0x7f77bbb3cdd5eee4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8080444400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [19, 51] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_202200040000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_222000040000,
     True.intro⟩

public theorem win_200003_810100000 : Winning 30 0x200003 0x810100000 :=
  nodePacked 16 2 false
    [(0x7bde7bd06bce7bdc, .force 63 42 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x84008420, .force 48 32 (.force 3 2 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x21802700000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63))))))),
    (0x8400040000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_810400000 : Winning 30 0x200003 0x810400000 :=
  nodePacked 25 2 false
    [(0xc088444400001114, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x3f77bbb3cd9deee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_820000004 : Winning 30 0x200003 0x820000004 :=
  nodePacked 37 3 false
    [(0xdfddddd5ddddddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 41 61 (.force 45 33 (.force 60 30 (.fork 40 20 43)))))))),
    (0x2002220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000002004 : Winning 30 0x200003 0x1000002004 :=
  nodePacked 37 3 false
    [(0x7fde7bce7bde5bd8, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x21000084018420, .force 41 61 (.force 45 33 (.force 42 63 (.force 47 32 (.force 44 46 (.force 35 38 (.fork 43 39 40))))))),
    (0x8000840100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 22 3 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000004004 : Winning 30 0x200003 0x1000004004 :=
  nodePacked 10 3 false
    [(0x7bfefb0e7bde3bd8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 8 9 (.force 59 25 (.fork 43 27 40))))))),
    (0x840104c184010000, .force 5 15 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000004008 : Winning 30 0x200003 0x1000004008 :=
  nodePacked 37 2 false
    [(0xdfddddcddddd9dd4, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000104000 : Winning 30 0x200003 0x1000104000 :=
  nodePacked 4 2 false
    [(0x7f77bbafddcdaeec, .force 12 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x1100, .force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.force 42 63 (.force 51 19 (.fork 34 17 46))))))),
    (0x8008440022020000, .force 12 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 41 61 (.force 38 55 (.fork 22 54 60))))))),
    (0x4000000000, .force 8 12 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))),
    (0x80000000000000, .force 3 2 (.force 12 8 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000404000 : Winning 30 0x200003 0x1000404000 :=
  nodePacked 37 2 false
    [(0xdfddddcddd9d9ddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1002000004 : Winning 30 0x200003 0x1002000004 :=
  nodePacked 37 3 false
    [(0x7bde7bcf78de2b98, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421000005015460, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x80008000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 42 47 63)))))),
    (0x8000840000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1010000004 : Winning 30 0x200003 0x1010000004 :=
  nodePacked 25 3 false
    [(0xdfddddcfcdddddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1010000008 : Winning 30 0x200003 0x1010000008 :=
  nodePacked 25 2 false
    [(0x7f77bbabcdddeee4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444400001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1010100000 : Winning 30 0x200003 0x1010100000 :=
  nodePacked 16 2 false
    [(0x7bce6ace6bce7bcc, .force 63 42 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x84008420, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x21912100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63))))))),
    (0x8400040000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))))]
    [4, 52] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_2000000070000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_20000000e0000,
     True.intro⟩

public theorem win_200003_1010400000 : Winning 30 0x200003 0x1010400000 :=
  nodePacked 25 2 false
    [(0xcfddddcfcd9dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000002228, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1020000004 : Winning 30 0x200003 0x1020000004 :=
  nodePacked 37 3 false
    [(0xdfddddcdddddddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 41 61 (.force 45 33 (.force 60 30 (.fork 40 20 43)))))))),
    (0x2002220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1040000004 : Winning 30 0x200003 0x1040000004 :=
  nodePacked 37 3 false
    [(0xddddfdcd9ddddfd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2202020222022000, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1040000008 : Winning 30 0x200003 0x1040000008 :=
  nodePacked 37 2 false
    [(0x7bde7bcf3bde7bd4, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x8401840084018400, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1040100000 : Winning 30 0x200003 0x1040100000 :=
  nodePacked 4 2 false
    [(0x7f77bbaf9dcdeeec, .force 12 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x1100, .force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))),
    (0x8008440022020000, .force 41 61 (.force 38 55 (.force 44 35 (.force 12 8 (.force 3 2 (.fork 60 22 28)))))),
    (0x80004000000000, .force 3 2 (.force 12 8 (.force 9 6 (.force 13 5 (.force 61 41 (.force 29 45 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1040400000 : Winning 30 0x200003 0x1040400000 :=
  nodePacked 26 2 false
    [(0x7bdefbce0b9e7bdc, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x421000130000420, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x2080018000, .force 41 61 (.force 11 56 (.force 42 63 (.force 10 58 (.force 8 9 (.force 59 25 (.fork 43 27 40))))))),
    (0x40000000000, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))))),
    (0x8000000000000000, .force 16 31 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
