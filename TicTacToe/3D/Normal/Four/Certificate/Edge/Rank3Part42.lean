module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_2100000100000 : Winning 30 0x200003 0x2100000100000 :=
  nodePacked 12 2 false
    [(0x7f75ab9bfdcdceec, .force 4 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x2110, .force 41 61 (.force 3 2 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x8088446402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2100000400000 : Winning 30 0x200003 0x2100000400000 :=
  nodePacked 12 2 false
    [(0x7775ebbbdd9deeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 3 2 (.force 9 6 (.force 61 41 (.force 63 42 (.force 62 60 (.force 29 46 (.fork 13 5 45))))))),
    (0x8888000422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x4000000000, .force 8 4 (.force 3 2 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 61 41 (.force 13 45 (.force 9 5 (.fork 3 2 6))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2120000000000 : Winning 30 0x200003 0x2120000000000 :=
  nodePacked 38 2 false
    [(0x7775e0bbddddeeec, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x888010022021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x80000c0400000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2140000000000 : Winning 30 0x200003 0x2140000000000 :=
  nodePacked 12 2 false
    [(0x40000000004008cc, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 61 41 (.force 13 45 (.force 15 14 (.fork 5 9 10)))))))),
    (0xa730, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38))))))))),
    (0xbffdebffff9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2180000000000 : Winning 30 0x200003 0x2180000000000 :=
  nodePacked 12 2 false
    [(0x8008eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x800000000002110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xf7fde7fff7df4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2200000000008 : Winning 30 0x200003 0x2200000000008 :=
  nodePacked 15 2 false
    [(0x7fdc0bde7bde7bd4, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x20, .force 61 41 (.force 63 42 (.force 31 47 (.force 16 26 (.force 32 48 (.force 60 62 (.force 40 20 (.force 44 36 (.force 12 28 (.force 4 8 (.force 29 46 (.force 25 17 (.fork 38 51 55))))))))))))),
    (0x400, .force 61 41 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 13 9 (.force 12 14 (.force 8 4 (.force 60 62 (.force 40 20 (.force 24 56 (.force 25 27 (.fork 29 17 46)))))))))))))),
    (0x21d02184010000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))))),
    (0x40000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 37 53 (.force 26 48 (.force 31 16 (.force 61 41 (.force 63 47 (.force 60 62 (.force 40 20 (.force 24 56 (.force 25 27 (.fork 29 17 46)))))))))))))),
    (0x8000000000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2200000100000 : Winning 30 0x200003 0x2200000100000 :=
  nodePacked 15 2 false
    [(0x7bdcdbde7bce7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421042184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2200000400000 : Winning 30 0x200003 0x2200000400000 :=
  nodePacked 12 2 false
    [(0x77709bbfdd9deeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x888d400022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x4000000000, .force 8 4 (.force 3 2 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 29 17 (.force 44 35 (.force 28 60 (.force 57 9 (.force 63 46 (.force 31 30 (.force 15 47 (.force 14 13 (.fork 26 16 50)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2220000000000 : Winning 30 0x200003 0x2220000000000 :=
  nodePacked 37 2 false
    [(0x7bdcd0de7bde7bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000420, .force 2 3 (.force 42 63 (.force 32 47 (.force 48 16 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))))),
    (0x84010d0184010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2240000000000 : Winning 30 0x200003 0x2240000000000 :=
  nodePacked 12 2 false
    [(0x4, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0x4000000000008ee0, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.fork 3 2 22)))))),
    (0x2000, .force 4 8 (.force 38 55 (.force 3 2 (.force 6 9 (.force 22 54 (.fork 41 60 61)))))),
    (0xbffddbffff9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x400000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 29 17 (.force 44 35 (.force 28 60 (.force 57 9 (.force 63 46 (.force 31 30 (.force 15 47 (.force 14 13 (.fork 26 16 50)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2280000000000 : Winning 30 0x200003 0x2280000000000 :=
  nodePacked 12 2 false
    [(0x8008eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x800000000002110, .force 63 42 (.force 29 46 (.force 25 17 (.force 41 61 (.force 3 2 (.fork 9 6 57)))))),
    (0xf7fdd7fff7df4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2400000000008 : Winning 30 0x200003 0x2400000000008 :=
  nodePacked 15 2 false
    [(0x59dc3bdefbde7bd4, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20, .force 61 41 (.force 63 42 (.force 31 47 (.force 16 26 (.force 32 48 (.force 60 62 (.force 40 20 (.force 30 45 (.force 44 36 (.fork 28 12 29)))))))))),
    (0x400, .force 61 41 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 13 9 (.force 45 29 (.fork 60 30 62))))))))),
    (0x2621802104010000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))))),
    (0x8000040000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 61 41 (.force 29 45 (.force 25 17 (.force 38 51 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2400000100000 : Winning 30 0x200003 0x2400000100000 :=
  nodePacked 15 2 false
    [(0x10001000003bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xffedbfefffcf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2400000400000 : Winning 30 0x200003 0x2400000400000 :=
  nodePacked 12 2 false
    [(0x7775bbbbdd9deeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x8888000422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x4000000000, .force 8 4 (.force 3 2 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 61 41 (.force 13 45 (.force 9 5 (.fork 3 2 6))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2420000000000 : Winning 30 0x200003 0x2420000000000 :=
  nodePacked 15 2 false
    [(0x100000000002bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x4001420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0xfefdbdfffbdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2440000000000 : Winning 30 0x200003 0x2440000000000 :=
  nodePacked 38 2 false
    [(0x422000000040000c, .force 4 55 (.force 61 41 (.force 12 8 (.force 25 51 (.force 29 17 (.force 13 45 (.force 5 9 (.fork 15 10 14)))))))),
    (0x90c0000000000350, .force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))),
    (0xd15b9bfff9feca0, .force 41 61 (.force 3 2 (.force 22 60 (.force 6 54 (.force 12 9 (.fork 4 8 55)))))),
    (0x1000, .force 55 4 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 39 (.force 52 37 (.fork 54 6 53)))))))),
    (0x2008020000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2480000000000 : Winning 30 0x200003 0x2480000000000 :=
  nodePacked 15 2 false
    [(0x59dc33defbde7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xa621842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2800000000008 : Winning 30 0x200003 0x2800000000008 :=
  nodePacked 25 2 false
    [(0x77753b9addddefe4, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x88406520021010, .force 41 61 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0x8800040000000000, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2800000100000 : Winning 30 0x200003 0x2800000100000 :=
  nodePacked 12 2 false
    [(0x10001000008eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x2110, .force 41 61 (.force 3 2 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0xffed7fefffcf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2800000400000 : Winning 30 0x200003 0x2800000400000 :=
  nodePacked 25 2 false
    [(0x77753bbbdd9defec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880400000000010, .force 17 29 (.force 41 61 (.force 51 34 (.force 3 2 (.force 35 19 (.fork 38 12 44)))))),
    (0x8004420021000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27))))))),
    (0x40000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2820000000000 : Winning 30 0x200003 0x2820000000000 :=
  nodePacked 12 2 false
    [(0x100000004002eec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x8110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0xfefd7dfffbdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2840000000000 : Winning 30 0x200003 0x2840000000000 :=
  nodePacked 25 2 false
    [(0xcdb5189add0dddf4, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x1200000400400008, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55)))))))),
    (0x8404000000200, .force 17 29 (.force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))),
    (0x40210020922000, .force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57))))))),
    (0x2000020000000000, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.force 63 59 (.force 3 2 (.force 19 35 (.force 22 28 (.fork 23 20 43)))))))))]
    [32, 37] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000400020000200,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000400000001200,
     True.intro⟩

public theorem win_200003_2880000000000 : Winning 30 0x200003 0x2880000000000 :=
  nodePacked 35 2 false
    [(0xc, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))),
    (0x8080404000001010, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))),
    (0x777133b3ddd1efe0, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))),
    (0x80c0404220e0000, .force 3 2 (.force 41 61 (.force 22 60 (.force 38 44 (.force 4 55 (.force 12 8 (.fork 6 9 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000008008000 : Winning 30 0x200003 0x8000008008000 :=
  nodePacked 39 2 false
    [(0x40000000d00004, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 35 (.force 37 32 (.force 5 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))))),
    (0x4db7d17fb70f7ff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x2200000040000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 7 55 (.force 22 20 (.force 37 52 (.force 53 5 (.force 48 58 (.force 33 18 (.fork 41 45 60)))))))))),
    (0x40000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 55 (.force 37 52 (.force 53 5 (.force 36 38 (.force 63 43 (.force 48 58 (.fork 33 18 45))))))))))),
    (0x80000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 55 (.force 37 52 (.force 53 5 (.force 36 38 (.force 63 42 (.force 48 58 (.fork 33 18 45))))))))))),
    (0x200000000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 7 55 (.force 22 20 (.force 37 52 (.force 53 5 (.force 48 58 (.force 33 18 (.fork 41 60 61)))))))))),
    (0x1000000000000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 7 55 (.force 22 20 (.force 37 52 (.force 53 5 (.force 48 58 (.force 33 18 (.fork 41 45 61))))))))))]
    [3, 41, 63] (by decide +kernel)
    ⟨moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym177 (by decide +kernel) (by decide +kernel) win_100401048_846000000200),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_220801_108020004000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_220801_100060004000000,
     True.intro⟩

public theorem win_200003_8000020000008 : Winning 30 0x200003 0x8000020000008 :=
  nodePacked 37 2 false
    [(0x7bd67bd75bd67bd4, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8401840084018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_7000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e000000100,
     True.intro⟩

public theorem win_200003_8000020100000 : Winning 30 0x200003 0x8000020100000 :=
  nodePacked 37 2 false
    [(0x7bd67bdf5bce7bdc, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8401840084018400, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000020400000 : Winning 30 0x200003 0x8000020400000 :=
  nodePacked 37 2 false
    [(0xddd5dddddd9ddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8020020000000 : Winning 30 0x200003 0x8020020000000 :=
  nodePacked 15 2 false
    [(0x100000000003bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))),
    (0xfef7fdffdbdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x4000000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8020080000000 : Winning 30 0x200003 0x8020080000000 :=
  nodePacked 37 2 false
    [(0x735679de7bde7bdc, .force 5 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x20000000000020, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 8 12 (.force 25 59 (.force 49 13 (.fork 17 29 33))))))))))),
    (0x8400, .force 5 53 (.force 2 3 (.force 42 63 (.force 47 32 (.force 22 62 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))))),
    (0x8c81840104010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8040020000000 : Winning 30 0x200003 0x8040020000000 :=
  nodePacked 37 2 false
    [(0xddd5d9dddddddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2200, .force 41 61 (.force 45 33 (.force 5 53 (.force 15 10 (.force 60 30 (.fork 3 2 22)))))),
    (0x2202220202020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8080020000000 : Winning 30 0x200003 0x8080020000000 :=
  nodePacked 37 2 false
    [(0xddd5d5dddddddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8080080000000 : Winning 30 0x200003 0x8080080000000 :=
  nodePacked 37 2 false
    [(0x7bd673de7bde7bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x8401840104018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8200000000004 : Winning 30 0x200003 0x8200000000004 :=
  nodePacked 37 3 false
    [(0xcd95dddddddddfd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.force 40 43 (.force 60 20 (.force 52 56 (.fork 22 3 7)))))))),
    (0x3242020222022000, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8200000000008 : Winning 30 0x200003 0x8200000000008 :=
  nodePacked 48 2 false
    [(0x7bd65bd67bd67fd4, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x420000004000020, .force 32 16 (.force 41 61 (.force 42 63 (.force 43 40 (.force 47 37 (.force 35 39 (.force 34 33 (.fork 38 44 46)))))))),
    (0x800180018000, .force 63 42 (.force 53 58 (.force 37 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))))),
    (0x42000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 18 30 (.force 19 17 (.fork 28 24 25)))))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58)))))))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_4000000000b000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_4000000000d000,
     True.intro⟩

public theorem win_200003_8200000100000 : Winning 30 0x200003 0x8200000100000 :=
  nodePacked 15 2 false
    [(0x77565bdefbce7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 48 26 (.fork 32 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x88a1842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8200000400000 : Winning 30 0x200003 0x8200000400000 :=
  nodePacked 37 2 false
    [(0xcd95dddddd9ddfd4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x3240020222022008, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x22000000000020, .force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.force 40 43 (.force 60 20 (.force 56 52 (.fork 26 11 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8220000000000 : Winning 30 0x200003 0x8220000000000 :=
  nodePacked 37 2 false
    [(0x7ad659defbde73dc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000420, .force 2 3 (.force 42 63 (.force 32 47 (.force 48 16 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0x8800, .force 5 53 (.force 9 13 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))))),
    (0x8501840104010000, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8240000000000 : Winning 30 0x200003 0x8240000000000 :=
  nodePacked 37 2 false
    [(0xcd95d0dddddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x2000, .force 5 53 (.force 15 10 (.force 26 48 (.force 3 2 (.force 11 7 (.fork 41 56 61)))))),
    (0x32420b0222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8280000000000 : Winning 30 0x200003 0x8280000000000 :=
  nodePacked 15 2 false
    [(0x7bd653defbde7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8800000000004 : Winning 30 0x200003 0x8800000000004 :=
  nodePacked 37 3 false
    [(0xcd957ddddddddfd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 3 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))))),
    (0x3242020222022000, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8800000000008 : Winning 30 0x200003 0x8800000000008 :=
  nodePacked 5 2 false
    [(0xdfd55d95fdd5cd94, .force 37 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x22006202020040, .force 10 15 (.force 9 13 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63)))))),
    (0x3200, .force 37 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))),
    (0x2000220000000000, .force 37 53 (.force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 42 63 (.fork 25 49 59)))))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_87000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_8e000000000,
     True.intro⟩

public theorem win_200003_8800000100000 : Winning 30 0x200003 0x8800000100000 :=
  nodePacked 37 2 false
    [(0x7bd67bde7bce7bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8401040184018400, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8800000400000 : Winning 30 0x200003 0x8800000400000 :=
  nodePacked 37 2 false
    [(0xdfd50ddddd9ddddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002720222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8820000000000 : Winning 30 0x200003 0x8820000000000 :=
  nodePacked 37 2 false
    [(0x7bd670de7bde7bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000420, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 8 12 (.force 25 59 (.force 49 13 (.fork 17 29 33))))))))))),
    (0x8000, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.fork 23 20 43))))))))),
    (0x84010d0184010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8840000000000 : Winning 30 0x200003 0x8840000000000 :=
  nodePacked 37 2 false
    [(0xdfd509dddddddddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2002720222020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000020000008 : Winning 30 0x200003 0x20000020000008 :=
  nodePacked 12 2 false
    [(0x7707bbbbddddeee4, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x100, .force 61 41 (.force 63 42 (.force 60 62 (.force 40 20 (.force 44 28 (.force 32 36 (.force 16 48 (.force 31 26 (.force 15 47 (.force 13 14 (.fork 5 9 10))))))))))),
    (0x8d8404402020000, .force 61 41 (.force 8 4 (.force 63 42 (.force 60 62 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x8000000000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 51 25 (.force 34 17 (.fork 42 43 46)))))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_20000000801002,
     True.intro⟩

public theorem win_200003_20000020100000 : Winning 30 0x200003 0x20000020100000 :=
  nodePacked 15 2 false
    [(0x7bdebbde5bce6bdc, .force 42 63 (.force 10 5 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x1420, .force 63 42 (.force 3 2 (.force 11 7 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0x8401442184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000020400000 : Winning 30 0x200003 0x20000020400000 :=
  nodePacked 12 2 false
    [(0x400000000000aeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25)))))))),
    (0xbf9ffbbfdf9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x40004000000000, .force 8 4 (.force 3 2 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 2 3 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 52 36 (.force 56 48 (.force 26 11 (.force 14 50 (.force 10 6 (.fork 15 5 13)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000080000008 : Winning 30 0x200003 0x20000080000008 :=
  nodePacked 25 2 false
    [(0x7f57bbbb5dddeee4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444400001110, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x20020000, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000080100000 : Winning 30 0x200003 0x20000080100000 :=
  nodePacked 12 2 false
    [(0x7f57bbbb5dcdeeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x110, .force 41 61 (.force 3 2 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x8088444422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000080400000 : Winning 30 0x200003 0x20000080400000 :=
  nodePacked 25 2 false
    [(0xc088444000001114, .force 17 29 (.force 49 33 (.force 41 61 (.force 9 57 (.fork 13 5 37))))),
    (0x3f57bbbf5d9deee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 41 61 (.force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020020000000 : Winning 30 0x200003 0x20020020000000 :=
  nodePacked 15 2 false
    [(0x100000000002bdc, .force 42 63 (.force 10 5 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x4001420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xfedffdffdbdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020080000000 : Winning 30 0x200003 0x20020080000000 :=
  nodePacked 51 2 false
    [(0x3100b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xffd4edb07fd0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x4400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040020000000 : Winning 30 0x200003 0x20040020000000 :=
  nodePacked 12 2 false
    [(0x4000000000000644, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0xa8a0, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 25 51 (.fork 41 57 61)))))),
    (0xbfdffbffdf9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x400000, .force 4 8 (.force 2 3 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 52 36 (.force 56 48 (.force 26 11 (.force 14 50 (.force 10 6 (.fork 15 5 13)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040080000000 : Winning 30 0x200003 0x20040080000000 :=
  nodePacked 17 2 false
    [(0xddddd9dd0ddddddc, .force 49 33 (.force 25 29 (.force 41 61 (.force 9 57 (.fork 13 5 37))))),
    (0x2200222072002220, .force 51 34 (.force 3 2 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x2000200000000, .force 51 34 (.force 25 29 (.force 3 2 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080020000000 : Winning 30 0x200003 0x20080020000000 :=
  nodePacked 12 2 false
    [(0x7707b3bbddddeeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 41 61 (.force 3 2 (.force 22 60 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0x88d8444402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080080000000 : Winning 30 0x200003 0x20080080000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xffdff7ff7fdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100000000008 : Winning 30 0x200003 0x20100000000008 :=
  nodePacked 25 2 false
    [(0x7757abbbddddefe4, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x8888444400001010, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x20020000, .force 41 61 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.force 56 26 (.fork 57 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100000100000 : Winning 30 0x200003 0x20100000100000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 41 61 (.force 3 2 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0xffdfefffffcf0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100000400000 : Winning 30 0x200003 0x20100000400000 :=
  nodePacked 25 2 false
    [(0xddddcddddd9ddddc, .force 17 29 (.force 49 33 (.force 41 61 (.force 9 57 (.fork 13 5 37))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20120000000000 : Winning 30 0x200003 0x20120000000000 :=
  nodePacked 38 2 false
    [(0x7757e0bbddddeeec, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x808010022021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x80000c0400000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36)))))))),
    (0x80000000000000, .force 42 63 (.force 34 46 (.force 2 3 (.force 50 18 (.force 26 14 (.force 58 10 (.fork 62 22 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20140000000000 : Winning 30 0x200003 0x20140000000000 :=
  nodePacked 12 2 false
    [(0x400000000040cc4c, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37)))))))),
    (0x2330, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38))))))))),
    (0xbfdfebffff9f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20180000000000 : Winning 30 0x200003 0x20180000000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xffdfe7ffffdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20200000000008 : Winning 30 0x200003 0x20200000000008 :=
  nodePacked 25 2 false
    [(0xdddcddddddd9ddd4, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2203022200042220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20000, .force 41 61 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
