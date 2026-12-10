module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_23_40000010010 : Winning 30 0x23 0x40000010010 :=
  nodePacked 37 2 false
    [(0xdfddd0dfdddcddcc, .force 21 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x2022090022222200, .force 3 2 (.force 15 10 (.force 26 48 (.force 11 7 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x220000000000, .force 21 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23_40000010040 : Winning 30 0x23 0x40000010040 :=
  nodePacked 37 2 false
    [(0xddddd9ddddd0dd9c, .force 21 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2002220e2200, .force 15 10 (.force 21 53 (.force 41 61 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))),
    (0x2220020000200000, .force 15 10 (.force 26 48 (.force 13 9 (.force 25 49 (.force 27 24 (.force 51 39 (.fork 12 14 38))))))),
    (0x2000000000000, .force 21 53 (.force 13 9 (.force 3 2 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 48 (.fork 41 56 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23_40000010200 : Winning 30 0x23 0x40000010200 :=
  nodePacked 41 2 false
    [(0x101000000000084, .force 15 10 (.force 21 61 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 15 10 (.force 21 61 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x9adef9dffb9e3110, .force 3 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53)))))),
    (0x4000000000404040, .force 15 10 (.force 21 61 (.force 37 53 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))),
    (0x400000004008c00, .force 3 2 (.force 22 60 (.force 21 61 (.force 23 20 (.force 63 43 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))))),
    (0x2020000000200000, .force 3 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x2000000000, .force 3 2 (.force 15 10 (.force 61 21 (.force 60 22 (.force 62 63 (.force 20 40 (.force 30 45 (.force 14 46 (.force 12 13 (.force 4 8 (.force 11 7 (.force 52 36 (.fork 56 26 48)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23_40000010400 : Winning 30 0x23 0x40000010400 :=
  nodePacked 21 2 false
    [(0xd3ddd9ddf9dcd0dc, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x822002202020900, .force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))),
    (0x200000002200, .force 3 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))),
    (0x20000000000, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))))),
    (0x2000000000000000, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 41)))))))))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_40004010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_400040000010400,
     True.intro⟩

public theorem win_23_40000010800 : Winning 30 0x23 0x40000010800 :=
  nodePacked 21 2 false
    [(0xddddd9ddfddcd0dc, .force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x300, .force 3 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26)))))),
    (0x222002200000400, .force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))),
    (0x2022000, .force 37 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.fork 3 2 22)))))),
    (0x2000220000000000, .force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 37 53 (.force 38 55 (.force 36 39 (.force 48 24 (.fork 15 10 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23_40000011000 : Winning 30 0x23 0x40000011000 :=
  nodePacked 37 2 false
    [(0xddddd9ddddd0cddc, .force 21 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x22220000222e2200, .force 15 10 (.force 26 48 (.force 3 2 (.force 11 7 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x220200000000, .force 21 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.force 27 39 (.fork 26 24 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23_40000012000 : Winning 30 0x23 0x40000012000 :=
  nodePacked 21 2 false
    [(0x8111000020000884, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x48ccd9dfdbde5350, .force 15 10 (.force 37 53 (.force 26 48 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))),
    (0x400000004008400, .force 3 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))),
    (0x20002000000000, .force 3 2 (.force 15 10 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))),
    (0x3202220000000000, .force 3 2 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23_40000018000 : Winning 30 0x23 0x40000018000 :=
  nodePacked 41 2 false
    [(0xd7ddd9ddfddc5cdc, .force 13 9 (.force 21 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x2822202200220100, .force 3 2 (.force 9 13 (.force 12 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28))))))),
    (0x2002200, .force 3 2 (.force 21 61 (.force 37 53 (.force 22 60 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_12002 : Winning 30 0x29 0x12002 :=
  nodePacked 21 2 false
    [(0xef0ffcdfff0e5054, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x800080, .force 37 53 (.force 42 63 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x10f0032000500300, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x8c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_12004 : Winning 30 0x29 0x12004 :=
  nodePacked 21 1 false
    [(0xef0ffcdfff0e1012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x1000000000004340, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x800080, .force 37 53 (.force 42 63 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xf0032000100000, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x400000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_12010 : Winning 30 0x29 0x12010 :=
  nodePacked 21 1 false
    [(0x20000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0x2ffff8ffff0edfc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000050000d00000, .force 15 10 (.force 1 2 (.force 11 7 (.force 37 53 (.force 41 61 (.fork 26 48 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_12040 : Winning 30 0x29 0x12040 :=
  nodePacked 22 1 false
    [(0xc000050000b00002, .force 41 60 (.force 15 10 (.force 7 11 (.force 37 52 (.force 33 45 (.fork 48 18 26)))))),
    (0x4, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0x2ffff8ffff0edf90, .force 2 1 (.force 42 62 (.force 21 63 (.force 60 41 (.fork 20 23 40))))),
    (0x1000020000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_12080 : Winning 30 0x29 0x12080 :=
  nodePacked 21 1 false
    [(0x1000020000400006, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 37 53 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x2ffff8ffff0edf50, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xc000050000900000, .force 15 10 (.force 37 53 (.force 1 2 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_12100 : Winning 30 0x29 0x12100 :=
  nodePacked 21 1 false
    [(0x20000000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x2ffff8ffff0eded0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000050000d00000, .force 1 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 41 61 (.fork 26 48 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_12200 : Winning 30 0x29 0x12200 :=
  nodePacked 41 1 false
    [(0xe0000d0000a00006, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 60 22 (.fork 45 30 33)))))),
    (0xffff0ffff1eddd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_12400 : Winning 30 0x29 0x12400 :=
  nodePacked 21 1 false
    [(0x5000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2ffff8ffff0edbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000010000900000, .force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))))),
    (0x400000, .force 37 53 (.force 1 2 (.force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_13000 : Winning 30 0x29 0x13000 :=
  nodePacked 21 1 false
    [(0x20020004006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0x2fffb8ffdf0e0fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000450000d00000, .force 15 10 (.force 1 2 (.force 11 7 (.force 37 53 (.force 41 61 (.fork 26 48 56))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1b000,
     True.intro⟩

public theorem win_29_14002 : Winning 30 0x29 0x14002 :=
  nodePacked 21 2 false
    [(0x344, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xef0ffcdfff0e3010, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x80030000800080, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 26 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.fork 51 17 27)))))))))),
    (0x8c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x1070002000500000, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_14004 : Winning 30 0x29 0x14004 :=
  nodePacked 6 1 false
    [(0xfffffffffffeac02, .force 4 7 (.fork 12 8 9)),
    (0x1300, .force 7 4 (.fork 15 10 11))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_14014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_14084,
     True.intro⟩

public theorem win_29_14010 : Winning 30 0x29 0x14010 :=
  nodePacked 21 1 false
    [(0x5000430040000002, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 33 45 (.force 48 18 (.fork 15 10 26)))))))),
    (0x2fffb8ffbf0ebfc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_14040 : Winning 30 0x29 0x14040 :=
  nodePacked 21 1 false
    [(0x6, .force 10 15 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.force 51 59 (.force 17 34 (.force 25 29 (.fork 38 4 12))))))))))),
    (0x2fffb8ffbf0ebf90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x1000430040900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 53 (.force 42 63 (.fork 22 52 62)))))),
    (0xc000040000400000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_14200 : Winning 30 0x29 0x14200 :=
  nodePacked 63 1 false
    [(0x8406, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x77777777777e3150, .force 2 1 (.force 15 10 (.force 11 7 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x888888888800880, .force 21 42 (.force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_14400 : Winning 30 0x29 0x14400 :=
  nodePacked 6 1 false
    [(0x2006, .force 4 7 (.fork 12 8 9)),
    (0xfffffffffffe8990, .force 1 2 (.fork 9 12 13))]
    [9, 12] (by decide +kernel)
    ⟨moveForcesPacked 7 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_79_82680),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_7d_8a282)),
     True.intro⟩

public theorem win_29_14800 : Winning 30 0x29 0x14800 :=
  nodePacked 21 1 false
    [(0x22022000220ea606, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xdddddddfddd011d0, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20022000000000, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_15000 : Winning 30 0x29 0x15000 :=
  nodePacked 21 1 false
    [(0x20000002002, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2fffb8ff9f0e0fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000450060d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1d000,
     True.intro⟩

public theorem win_29_16000 : Winning 30 0x29 0x16000 :=
  nodePacked 21 1 false
    [(0xc000040000000002, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2fffb8ffbf0e0fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x1000430040901000, .force 15 10 (.force 2 1 (.force 7 11 (.force 37 53 (.force 42 63 (.fork 22 52 62)))))),
    (0x400000, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1e000,
     True.intro⟩

public theorem win_29_1a000 : Winning 30 0x29 0x1a000 :=
  nodePacked 21 1 false
    [(0x5000800080000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x2fff78ff7f0e0fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd00000, .force 37 53 (.force 1 2 (.force 42 63 (.force 47 32 (.force 41 61 (.force 45 33 (.force 44 46 (.force 35 38 (.fork 43 39 40))))))))),
    (0x30000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))]
    [12, 14, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1e000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_800000000001a000,
     True.intro⟩

public theorem win_29_1c000 : Winning 30 0x29 0x1c000 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2fff38ff3f0e0fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000c500c0d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))))]
    [12, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1d000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1e000,
     True.intro⟩

public theorem win_29_90002 : Winning 30 0x29 0x90002 :=
  nodePacked 21 2 false
    [(0xcf04, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8000c0000000d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 37 53 (.force 33 45 (.force 15 10 (.fork 48 18 26)))))))),
    (0x737ff03ff3503000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x8c000f000c800000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22)))))))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d0002,
     True.intro⟩

public theorem win_29_90004 : Winning 30 0x29 0x90004 :=
  nodePacked 21 1 false
    [(0xee0ffcdffb003012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 60 41 (.fork 20 23 40)))))),
    (0x800000000000c0, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))))),
    (0x114000000400cf00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x30032000100000, .force 63 42 (.force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xc00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.force 48 26 (.fork 33 18 45)))))))))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d0004,
     True.intro⟩

public theorem win_29_90010 : Winning 30 0x29 0x90010 :=
  nodePacked 18 1 false
    [(0xeefeddddbbb27346, .force 48 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x1101222200000880, .force 2 1 (.force 10 15 (.force 14 6 (.force 50 34 (.force 26 38 (.force 42 58 (.fork 22 30 62))))))),
    (0x44008400, .force 1 2 (.force 33 48 (.force 49 17 (.force 13 9 (.force 37 25 (.force 41 45 (.fork 21 53 61))))))),
    (0x400000, .force 1 2 (.force 15 10 (.force 13 9 (.force 48 33 (.force 37 26 (.force 21 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_90040 : Winning 30 0x29 0x90040 :=
  nodePacked 21 1 false
    [(0xc000040000000002, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 60 41 (.fork 20 23 40)))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2ffff8ffff00ff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x1000030000900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 53 (.force 42 63 (.fork 22 52 62)))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63)))))))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d0040,
     True.intro⟩

public theorem win_29_90200 : Winning 30 0x29 0x90200 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x4ffff1ffff00fdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x90000c0000d00000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d0200,
     True.intro⟩

public theorem win_29_90400 : Winning 30 0x29 0x90400 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2ffff8ffff00fbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000050000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d0400,
     True.intro⟩

public theorem win_29_91000 : Winning 30 0x29 0x91000 :=
  nodePacked 21 1 false
    [(0x7000020000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0xffff1ffff00efd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x80000c0000d00000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b1000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d1000,
     True.intro⟩

public theorem win_29_98000 : Winning 30 0x29 0x98000 :=
  nodePacked 21 1 false
    [(0x2002200022002206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xdfdddddfddd05dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20022000000000, .force 42 63 (.force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))))))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b8000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d8000,
     True.intro⟩

public theorem win_29_2010002 : Winning 30 0x29 0x2010002 :=
  nodePacked 21 2 false
    [(0xef0ffcdffd0e7054, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x800180, .force 37 53 (.force 42 63 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x10f0032000500200, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x8c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2010004 : Winning 30 0x29 0x2010004 :=
  nodePacked 21 1 false
    [(0xef0ffcdffd0e3012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x1000000000004240, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x800180, .force 42 63 (.force 37 53 (.force 47 32 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22))))))))),
    (0x8c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xf0032000100000, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.force 48 26 (.fork 33 18 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2010010 : Winning 30 0x29 0x2010010 :=
  nodePacked 41 1 false
    [(0xe0000d0000a00006, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30)))))),
    (0xffff0fffd1effc0, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2010040 : Winning 30 0x29 0x2010040 :=
  nodePacked 21 1 false
    [(0x7000030000000002, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffff8fffd0eff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2010400 : Winning 30 0x29 0x2010400 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xffff8fffd0efbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000010000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 41 61 (.force 48 26 (.fork 33 18 45))))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 41)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2011000 : Winning 30 0x29 0x2011000 :=
  nodePacked 51 1 false
    [(0x7001721260006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xfff0ffe0dcd0efd0, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x80000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.force 15 10 (.force 7 11 (.force 4 6 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))))))),
    (0x800000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 39 27 (.force 55 23 (.force 21 38 (.fork 63 42 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2018000 : Winning 30 0x29 0x2018000 :=
  nodePacked 21 1 false
    [(0x7000800080000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xfff78ff7d0e7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x50000900000, .force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 6 4 12))))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.force 42 63 (.force 40 43 (.force 56 24 (.fork 11 10 26))))))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 8 12 (.force 23 20 (.fork 55 38 39))))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40010002 : Winning 30 0x29 0x40010002 :=
  nodePacked 21 2 false
    [(0xcf04, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8000c0000000d0, .force 15 10 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 33 45 (.fork 48 18 26)))))))),
    (0x737ff03fb35e3000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x8c000f000c800000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40010004 : Winning 30 0x29 0x40010004 :=
  nodePacked 21 1 false
    [(0xef0ffcdfbf0e3012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xc0, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x10f0032000100300, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xcc00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xc00000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40010010 : Winning 30 0x29 0x40010010 :=
  nodePacked 63 1 false
    [(0x77777777377e7346, .force 15 10 (.force 11 7 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))),
    (0x888888888808c80, .force 1 2 (.force 9 13 (.force 21 42 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 12 6 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40010040 : Winning 30 0x29 0x40010040 :=
  nodePacked 22 1 false
    [(0xc0000d0000b00002, .force 41 60 (.force 15 10 (.force 7 11 (.force 37 52 (.force 33 45 (.fork 48 18 26)))))),
    (0x4, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0x2ffff0ffbf0eff90, .force 60 41 (.force 20 40 (.force 21 23 (.force 42 63 (.fork 2 1 62))))),
    (0x1000020000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40010200 : Winning 30 0x29 0x40010200 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xffff0ffbf8efdd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0000d0000500000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40010400 : Winning 30 0x29 0x40010400 :=
  nodePacked 21 1 false
    [(0x4006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2fffb8ffbf0ebbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000450000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40011000 : Winning 30 0x29 0x40011000 :=
  nodePacked 21 1 false
    [(0x7000400020500006, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0xfffb0ff9f8eefd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x80000f0000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40018000 : Winning 30 0x29 0x40018000 :=
  nodePacked 60 1 false
    [(0x6, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x2ffff0ffbf0e7fd0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x8000090000900000, .force 1 2 (.force 13 9 (.force 41 22 (.force 21 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))),
    (0x4000060000600000, .force 40 20 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 56 (.force 36 48 (.fork 44 28 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100010002 : Winning 30 0x29 0x100010002 :=
  nodePacked 21 2 false
    [(0xef0ffcdeff0e7054, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x80000000800080, .force 42 63 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8f00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x1070000000500000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x32000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100010004 : Winning 30 0x29 0x100010004 :=
  nodePacked 21 1 false
    [(0xef0ffcdeff0e3012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x40, .force 10 15 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 8 11 (.force 25 57 (.force 29 17 (.fork 12 4 46))))))))))),
    (0x80, .force 10 15 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 8 11 (.force 25 57 (.force 29 17 (.fork 12 4 6))))))))))),
    (0x4000000000cf00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x30002000100000, .force 15 10 (.force 7 11 (.force 63 42 (.force 47 31 (.force 23 43 (.force 55 39 (.fork 4 6 38))))))),
    (0x80000000c00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.force 48 26 (.fork 33 18 45))))))))),
    (0x1000030000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100010010 : Winning 30 0x29 0x100010010 :=
  nodePacked 41 1 false
    [(0xa0000d0000300006, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 60 22 (.fork 45 30 33)))))),
    (0x4ffff0feff8effc0, .force 1 2 (.force 21 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100010040 : Winning 30 0x29 0x100010040 :=
  nodePacked 21 1 false
    [(0xc000040000000002, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2ffff8feff0eff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x1000030000900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 42 62 63)))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100010200 : Winning 30 0x29 0x100010200 :=
  nodePacked 41 1 false
    [(0xa0000d0000300006, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 60 22 (.fork 45 30 33)))))),
    (0x4ffff0feff8efdd0, .force 1 2 (.force 21 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100010400 : Winning 30 0x29 0x100010400 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2ffff8feff0efbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000050000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100011000 : Winning 30 0x29 0x100011000 :=
  nodePacked 41 1 false
    [(0xa0004d0020300006, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48)))))),
    (0x4fffb0fedf8eefd0, .force 1 2 (.force 21 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100018000 : Winning 30 0x29 0x100018000 :=
  nodePacked 21 1 false
    [(0x2002200022022206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xdfdddddedddc5dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20022000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100080002 : Winning 30 0x29 0x100080002 :=
  nodePacked 63 2 false
    [(0x7fde7bde7bd67bd4, .force 21 42 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x800080008400, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x21042004210000, .force 15 10 (.force 11 7 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100080004 : Winning 30 0x29 0x100080004 :=
  nodePacked 63 1 false
    [(0x3fde7bde7b963b92, .force 21 42 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x80008000c440, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x4021042004610000, .force 15 10 (.force 11 7 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100080010 : Winning 30 0x29 0x100080010 :=
  nodePacked 21 1 false
    [(0x5000030000d00006, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x2ffff8feff07ffc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100080040 : Winning 30 0x29 0x100080040 :=
  nodePacked 21 1 false
    [(0x5000030000d00002, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2ffff8feff07ff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 60 41 (.fork 20 23 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100080200 : Winning 30 0x29 0x100080200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0xffff1feff07fdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
