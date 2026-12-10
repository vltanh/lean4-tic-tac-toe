module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200209_d000000020 : Winning 29 0x200209 0xd000000020 :=
  nodePacked 37 1 false
    [(0x2202220222022006, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 11 7 (.force 8 10 (.fork 12 4 6))))))),
    (0xddfddd0dddddddd0, .force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 25 13 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_e000000020 : Winning 29 0x200209 0xe000000020 :=
  nodePacked 36 1 false
    [(0xe0000e0000800006, .force 12 6 (.force 4 8 (.force 24 48 (.force 20 52 (.force 60 40 (.fork 28 16 44)))))),
    (0xffff10fff0ffdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x1000000000500000, .force 2 1 (.force 6 12 (.force 10 14 (.force 8 11 (.force 42 63 (.force 25 59 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 17 19 29)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000000046 : Winning 29 0x200209 0x20000000046 :=
  nodePacked 10 4 false
    [(0xfffffdffffdf7010, .force 11 8 (.fork 15 5 7)),
    (0x8020, .force 42 63 (.force 8 11 (.force 25 59 (.force 17 29 (.force 51 34 (.fork 12 4 38)))))),
    (0x980, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000000052 : Winning 29 0x200209 0x20000000052 :=
  nodePacked 15 2 false
    [(0x421002104014404, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x20, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0x7bde79defbde3980, .force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x40000000000, .force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45)))))))),
    (0x8000800000000000, .force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000000062 : Winning 29 0x200209 0x20000000062 :=
  nodePacked 51 2 false
    [(0x77f7b9bbddddec04, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x404422021100, .force 35 19 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.fork 39 15 47)))))),
    (0x8800040000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 26 31 (.force 28 22 (.fork 24 20 27)))))))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200208009_20000070002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200208009_200000e0002,
     True.intro⟩

public theorem win_200209_20000000092 : Winning 29 0x200209 0x20000000092 :=
  nodePacked 51 2 false
    [(0xfff7fdbbdddded04, .force 17 34 (.force 25 29 (.fork 12 6 38))),
    (0x20, .force 6 12 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55))))))),
    (0x4422021000, .force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200208009_200000d0002,
     True.intro⟩

public theorem win_200209_200000000c2 : Winning 29 0x200209 0x200000000c2 :=
  nodePacked 51 2 false
    [(0x77f7b9bbddddec04, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x404422021100, .force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))),
    (0x8800040000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 22 28 (.force 23 20 (.fork 31 26 27)))))))]
    [4, 5] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200208009_200000d0002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200208009_200000e0002,
     True.intro⟩

public theorem win_200209_20000000142 : Winning 29 0x200209 0x20000000142 :=
  nodePacked 15 2 false
    [(0x421002104014424, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x7bde79defbde3890, .force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x840000000000, .force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45)))))))),
    (0x8000000000000000, .force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000000182 : Winning 29 0x200209 0x20000000182 :=
  nodePacked 51 2 false
    [(0xfff7fdbbddddec34, .force 17 34 (.force 25 29 (.fork 12 6 38))),
    (0x4422021040, .force 63 42 (.force 59 55 (.force 35 19 (.force 43 23 (.force 39 47 (.fork 27 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000000442 : Winning 29 0x200209 0x20000000442 :=
  nodePacked 51 2 false
    [(0x404422021110, .force 35 19 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.fork 39 15 47)))))),
    (0x77f7b9bbdddda8a0, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x8800040000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 26 31 (.force 24 27 (.fork 28 20 22)))))))]
    [2, 14] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200208009_20400040006,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200208009_4020400040002,
     True.intro⟩

public theorem win_200209_20000000812 : Winning 29 0x200209 0x20000000812 :=
  nodePacked 26 2 false
    [(0x7bfe79de7bde71c4, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x80010020, .force 6 12 (.force 42 63 (.force 10 58 (.force 2 14 (.force 22 62 (.force 20 23 (.force 60 40 (.force 54 38 (.force 51 57 (.force 34 17 (.fork 18 30 50))))))))))),
    (0x401802100008400, .force 16 31 (.force 12 6 (.force 63 42 (.force 29 46 (.force 17 25 (.force 19 18 (.fork 51 34 35))))))),
    (0x8000040000000000, .force 16 31 (.force 12 6 (.force 48 32 (.force 24 36 (.force 25 27 (.force 17 29 (.fork 18 19 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000000842 : Winning 29 0x200209 0x20000000842 :=
  nodePacked 48 2 false
    [(0x7afe79de7bde7194, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8400840000008420, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0x180010000, .force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))),
    (0x2000000000, .force 33 18 (.force 42 63 (.force 32 16 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200201009_24800040002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200201009_120800040002,
     True.intro⟩

public theorem win_200209_20000000902 : Winning 29 0x200209 0x20000000902 :=
  nodePacked 26 2 false
    [(0x7bde79de7bde74d4, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420842000008020, .force 16 31 (.force 12 6 (.force 48 32 (.force 24 36 (.force 25 27 (.force 17 29 (.fork 18 19 33))))))),
    (0x180010000, .force 6 12 (.force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 5 7 15))))))),
    (0x1000000000000, .force 31 16 (.force 12 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 27 24 (.fork 23 19 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000001006 : Winning 29 0x200209 0x20000001006 :=
  nodePacked 15 4 false
    [(0xfffffdffffdf6050, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x980, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000001012 : Winning 29 0x200209 0x20000001012 :=
  nodePacked 15 2 false
    [(0xfffffdffffdf6004, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x9c0, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000001022 : Winning 29 0x200209 0x20000001022 :=
  nodePacked 51 2 false
    [(0x76777077f3576554, .force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))),
    (0x98080800c008880, .force 63 42 (.force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.fork 23 20 43)))))),
    (0x800080000, .force 17 34 (.force 25 29 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 26 24 (.force 31 16 (.fork 15 39 47))))))))),
    (0xd0000800000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 26 31 (.force 24 27 (.fork 28 20 22))))))),
    (0x8000000000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 23 27 (.force 22 20 (.fork 25 28 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000001042 : Winning 29 0x200209 0x20000001042 :=
  nodePacked 15 2 false
    [(0xfffffdffffdf6004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000001082 : Winning 29 0x200209 0x20000001082 :=
  nodePacked 15 2 false
    [(0x7bde39dedbde6954, .force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x421402124010000, .force 10 5 (.force 63 42 (.force 43 23 (.force 11 8 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x800000000000, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))]
    [5, 10, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_200000010a2,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_20000001482,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_60000001082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8000020000001082,
     True.intro⟩

public theorem win_200209_20000001102 : Winning 29 0x200209 0x20000001102 :=
  nodePacked 15 2 false
    [(0x7bde39dedbde68d4, .force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x421402124010420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x8000840000000000, .force 5 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 52 22 (.fork 36 20 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000001402 : Winning 29 0x200209 0x20000001402 :=
  nodePacked 51 2 false
    [(0x72777077f3576174, .force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))),
    (0xd8081800c008880, .force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 23 20 (.fork 63 42 43)))))),
    (0x800080000, .force 17 34 (.force 25 29 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 26 24 (.force 31 16 (.fork 15 39 47))))))))),
    (0xc0000800000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 26 31 (.force 24 27 (.fork 28 20 22))))))),
    (0x8000000000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 23 27 (.force 22 20 (.fork 25 28 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000001802 : Winning 29 0x200209 0x20000001802 :=
  nodePacked 48 2 false
    [(0x7afe39de5bde61d4, .force 42 63 (.force 16 32 (.force 26 31 (.force 10 58 (.fork 15 5 37))))),
    (0x8400c40000008420, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0x1a0010000, .force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43)))))))]
    [26, 37, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200201009_1024800000002,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 10 58 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_100400710d001_100c003008212010))))),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200201009_1120800000002,
     True.intro⟩

public theorem win_200209_20000002012 : Winning 29 0x200209 0x20000002012 :=
  nodePacked 51 2 false
    [(0xdff7ddbbddddcda4, .force 17 34 (.force 25 29 (.fork 12 6 38))),
    (0x2000204422021040, .force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000002042 : Winning 29 0x200209 0x20000002042 :=
  nodePacked 15 2 false
    [(0xfffffdffffdf5004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000002102 : Winning 29 0x200209 0x20000002102 :=
  nodePacked 51 2 false
    [(0xfff7fdbbddddccb4, .force 17 34 (.force 12 6 (.fork 25 29 38))),
    (0x4422021040, .force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000003002 : Winning 29 0x200209 0x20000003002 :=
  nodePacked 15 2 false
    [(0xfffffdffffdf4054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x980, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000004006 : Winning 29 0x200209 0x20000004006 :=
  nodePacked 10 4 false
    [(0x1950, .force 15 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0xfffffdffffdfa0a0, .force 12 6 (.fork 8 4 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000004012 : Winning 29 0x200209 0x20000004012 :=
  nodePacked 51 2 false
    [(0xfff7fdbbddddada4, .force 17 34 (.force 25 29 (.fork 12 6 38))),
    (0x4422021040, .force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000004042 : Winning 29 0x200209 0x20000004042 :=
  nodePacked 10 2 false
    [(0xfffffdffffdf3014, .force 11 8 (.fork 15 5 7)),
    (0x8020, .force 42 63 (.force 8 11 (.force 25 59 (.force 17 29 (.force 51 34 (.fork 12 4 38)))))),
    (0x980, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000004102 : Winning 29 0x200209 0x20000004102 :=
  nodePacked 51 2 false
    [(0xfff7fdbbddddacb4, .force 17 34 (.force 25 29 (.fork 12 6 38))),
    (0x4422021040, .force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000004402 : Winning 29 0x200209 0x20000004402 :=
  nodePacked 51 2 false
    [(0x4, .force 6 12 (.force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.fork 23 20 43)))))),
    (0xfff7fdbbdddda9b0, .force 17 34 (.force 25 29 (.fork 12 6 38))),
    (0x4422021000, .force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200208009_4020400040002,
     True.intro⟩

public theorem win_200209_20000005002 : Winning 29 0x200209 0x20000005002 :=
  nodePacked 15 2 false
    [(0xfffffdffffdf2054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 27 59 (.fork 39 35 51)))))),
    (0x980, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000008012 : Winning 29 0x200209 0x20000008012 :=
  nodePacked 25 2 false
    [(0x7ffdb9fddddd6d04, .force 12 6 (.force 29 17 (.fork 63 42 46))),
    (0x80024400000010e0, .force 17 29 (.force 51 34 (.force 19 35 (.force 16 18 (.force 22 28 (.force 23 20 (.fork 31 26 27))))))),
    (0x220020000, .force 42 63 (.force 8 59 (.force 10 11 (.force 26 58 (.force 27 24 (.force 31 16 (.force 19 23 (.force 51 35 (.fork 12 6 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000008042 : Winning 29 0x200209 0x20000008042 :=
  nodePacked 51 2 false
    [(0x77f739bb5ddd6ca4, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x800800022001110, .force 17 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 63 42 (.fork 23 27 43)))))),
    (0x480020000, .force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))),
    (0x4000000000, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.force 10 11 (.force 26 58 (.force 27 24 (.force 31 16 (.fork 19 23 35))))))))),
    (0x8000440000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 22 28 (.force 23 20 (.fork 31 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000008102 : Winning 29 0x200209 0x20000008102 :=
  nodePacked 51 2 false
    [(0xfff7fdbbdddd6cb4, .force 17 34 (.force 25 29 (.fork 12 6 38))),
    (0x2001040, .force 17 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 63 42 (.force 59 55 (.fork 23 27 43))))))),
    (0x420020000, .force 12 6 (.force 38 25 (.force 55 4 (.fork 63 42 59)))),
    (0x4000000000, .force 17 34 (.force 12 6 (.force 29 25 (.fork 63 42 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000009002 : Winning 29 0x200209 0x20000009002 :=
  nodePacked 51 2 false
    [(0x6ff7a0b00d050df4, .force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 63 42 (.fork 23 20 43)))))),
    (0x100740420000, .force 35 19 (.force 63 42 (.force 55 59 (.force 38 4 (.force 43 23 (.force 39 47 (.force 37 36 (.force 53 5 (.force 48 58 (.force 49 50 (.force 57 61 (.fork 54 52 60)))))))))))),
    (0x800080000, .force 17 34 (.force 25 29 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 26 24 (.force 16 31 (.force 48 32 (.force 33 18 (.force 53 58 (.force 37 5 (.fork 49 13 50))))))))))))),
    (0x1000000032100000, .force 17 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 63 42 (.fork 23 27 43)))))),
    (0xd0000800000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 28 22 (.force 24 20 (.fork 26 27 31))))))),
    (0x80000000, .force 17 34 (.force 19 35 (.force 18 16 (.force 25 29 (.force 22 28 (.force 30 26 (.force 63 42 (.fork 23 20 43)))))))),
    (0x8000400000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 23 27 (.force 22 20 (.fork 25 28 29)))))))]
    [13, 14, 38] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200208009_b020000000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200208009_d020000000002,
     moveForcesPacked 35 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200208809_9020004000082),
     True.intro⟩

public theorem win_200209_20000010042 : Winning 29 0x200209 0x20000010042 :=
  nodePacked 15 2 false
    [(0xfffffdffffde7004, .force 10 5 (.fork 11 7 8)),
    (0x530, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x880, .force 5 10 (.force 37 53 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000011002 : Winning 29 0x200209 0x20000011002 :=
  nodePacked 15 2 false
    [(0xfffffdffffde6054, .force 10 5 (.fork 11 7 8)),
    (0x520, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x880, .force 5 10 (.force 37 53 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000020042 : Winning 29 0x200209 0x20000020042 :=
  nodePacked 15 2 false
    [(0xfffdfdfdffdd7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_20200020042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_2020000020042,
     True.intro⟩

public theorem win_200209_20000020082 : Winning 29 0x200209 0x20000020082 :=
  nodePacked 33 2 false
    [(0x7bfe79dc7bd87954, .force 42 63 (.force 48 18 (.force 16 32 (.force 26 31 (.force 10 58 (.fork 15 5 37)))))),
    (0x401802084058420, .force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 42 63 (.force 34 46 (.fork 35 19 32))))))),
    (0x100000000, .force 48 18 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 63 42 (.fork 23 22 43))))))),
    (0x8000040000000000, .force 48 18 (.force 16 32 (.force 12 6 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000021002 : Winning 29 0x200209 0x20000021002 :=
  nodePacked 15 2 false
    [(0xfffdfdfdffdd6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 27 59 (.fork 39 35 51)))))),
    (0x980, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_20200021002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_2020000021002,
     True.intro⟩

public theorem win_200209_20000040042 : Winning 29 0x200209 0x20000040042 :=
  nodePacked 15 2 false
    [(0xfffffdffffdb7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000041002 : Winning 29 0x200209 0x20000041002 :=
  nodePacked 15 2 false
    [(0xfffffdffffdb6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x980, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000080042 : Winning 29 0x200209 0x20000080042 :=
  nodePacked 15 2 false
    [(0xfffffdffffd77004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000081002 : Winning 29 0x200209 0x20000081002 :=
  nodePacked 15 2 false
    [(0xfffffdffffd76054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 11 7 (.force 47 31 (.force 27 59 (.fork 39 35 51)))))),
    (0x980, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000100042 : Winning 29 0x200209 0x20000100042 :=
  nodePacked 15 2 false
    [(0xfffffdffffcf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000101002 : Winning 29 0x200209 0x20000101002 :=
  nodePacked 15 2 false
    [(0xfffffdffffcf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 27 59 (.fork 39 35 51)))))),
    (0x980, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000400042 : Winning 29 0x200209 0x20000400042 :=
  nodePacked 15 2 false
    [(0xffbffdbfff9f7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_24000400042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_40020000400042,
     True.intro⟩

public theorem win_200209_20000800042 : Winning 29 0x200209 0x20000800042 :=
  nodePacked 15 2 false
    [(0xfffffdffff5f7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.force 30 18 (.force 29 28 (.force 46 12 (.force 60 45 (.fork 62 14 61)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000801002 : Winning 29 0x200209 0x20000801002 :=
  nodePacked 15 2 false
    [(0xfffffdffff5f6054, .force 10 5 (.fork 11 7 8)),
    (0x20, .force 11 7 (.force 10 8 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0x980, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x400, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 7 11 (.force 4 6 (.force 38 55 (.force 36 39 (.fork 52 20 22))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20001000042 : Winning 29 0x200209 0x20001000042 :=
  nodePacked 15 2 false
    [(0xfffffdfffedf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20001001002 : Winning 29 0x200209 0x20001001002 :=
  nodePacked 48 2 false
    [(0x7bdef0de7ade69d4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420, .force 18 33 (.force 16 32 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))),
    (0x180010000, .force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))),
    (0x2004000000, .force 32 16 (.force 33 18 (.force 35 34 (.force 63 42 (.force 43 23 (.force 47 39 (.force 15 31 (.force 10 5 (.fork 11 7 8))))))))),
    (0x8420090000000000, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 11 7 8))))),
    (0x40000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 26 31 (.force 22 30 (.force 23 20 (.force 37 15 (.force 53 5 (.fork 63 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20002000042 : Winning 29 0x200209 0x20002000042 :=
  nodePacked 15 2 false
    [(0xfffffdfffddf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20002000082 : Winning 29 0x200209 0x20002000082 :=
  nodePacked 48 2 false
    [(0x7bfe79de79de7954, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x2000000020, .force 16 32 (.force 33 18 (.force 26 31 (.force 42 63 (.force 10 58 (.force 8 11 (.fork 12 4 6))))))),
    (0x8400840084008400, .force 16 32 (.force 18 33 (.force 12 6 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))))),
    (0x100010000, .force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20002000802 : Winning 29 0x200209 0x20002000802 :=
  nodePacked 26 2 false
    [(0x7bde79de79de75d4, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420842000008020, .force 16 31 (.force 12 6 (.force 48 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 18 30 33))))))),
    (0x1000180010000, .force 12 6 (.force 4 8 (.force 38 55 (.force 14 50 (.force 15 13 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20002001002 : Winning 29 0x200209 0x20002001002 :=
  nodePacked 15 2 false
    [(0xfff7fdbffddf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [38, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_24002001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8020002001002,
     True.intro⟩

public theorem win_200209_20002008002 : Winning 29 0x200209 0x20002008002 :=
  nodePacked 48 2 false
    [(0x6ffc51d009087df4, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))),
    (0x1000000110110000, .force 18 33 (.force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.force 50 2 (.fork 51 17 49)))))))),
    (0x8002ac2ee4c60000, .force 12 6 (.force 8 4 (.force 11 10 (.force 24 36 (.force 40 56 (.force 16 32 (.fork 20 28 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20004000042 : Winning 29 0x200209 0x20004000042 :=
  nodePacked 51 2 false
    [(0x76f7b9bbd9dde4a4, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x404422021110, .force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))),
    (0x40000000000, .force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 23 20 (.force 38 12 (.force 55 4 (.fork 63 43 59)))))))),
    (0x800000000000000, .force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 23 20 (.force 38 12 (.force 55 4 (.fork 63 42 43)))))))),
    (0x8000000000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 32 48 (.force 25 29 (.force 22 28 (.force 20 23 (.force 40 60 (.force 12 38 (.force 44 36 (.force 8 4 (.force 11 10 (.force 42 59 (.force 7 15 (.fork 37 47 52)))))))))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200208009_24800040002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200208009_124000040002,
     True.intro⟩

public theorem win_200209_20004000802 : Winning 29 0x200209 0x20004000802 :=
  nodePacked 56 2 false
    [(0x7677b9bbf9dde4a4, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))),
    (0x888404400020000, .force 12 6 (.force 8 4 (.force 63 42 (.force 40 24 (.force 20 60 (.fork 23 22 43)))))),
    (0x2000000, .force 12 6 (.force 4 8 (.force 55 38 (.force 63 42 (.force 59 51 (.force 58 57 (.force 48 53 (.force 60 52 (.force 40 20 (.force 44 28 (.fork 32 16 36)))))))))))]
    [4, 6, 8, 12, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206011000_1000021040008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206011000_1000081040008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206011000_1000001060008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206011000_1000001240008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206011000_9000001040008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206011000_1004001040008,
     True.intro⟩

public theorem win_200209_20004010800 : Winning 29 0x200209 0x20004010800 :=
  nodePacked 56 1 false
    [(0x7677b9bbf9dce4a6, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))),
    (0x1110, .force 1 2 (.force 5 13 (.force 53 37 (.force 15 10 (.force 63 42 (.force 58 48 (.force 59 57 (.force 51 55 (.force 19 35 (.force 27 39 (.fork 23 31 43))))))))))),
    (0x40, .force 1 2 (.force 5 13 (.force 10 15 (.force 63 42 (.force 53 37 (.force 48 58 (.force 52 60 (.force 55 54 (.force 51 59 (.force 17 34 (.fork 49 33 50))))))))))),
    (0x888404402020000, .force 12 6 (.force 8 4 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 40 24 60))))))),
    (0x40000000000, .force 12 6 (.force 1 2 (.force 13 5 (.force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.fork 49 33 37)))))))),
    (0x8000000000000000, .force 12 6 (.force 8 4 (.force 24 40 (.force 1 2 (.force 48 36 (.force 33 18 (.force 17 49 (.force 25 29 (.fork 51 34 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20008000042 : Winning 29 0x200209 0x20008000042 :=
  nodePacked 15 2 false
    [(0xfffffdfff7df7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20008001002 : Winning 29 0x200209 0x20008001002 :=
  nodePacked 15 2 false
    [(0xfffffdfff7df6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0x980, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20010000012 : Winning 29 0x200209 0x20010000012 :=
  nodePacked 51 2 false
    [(0xfff7fdbb0dddeda4, .force 17 34 (.force 25 29 (.fork 12 6 38))),
    (0x44e2021040, .force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20010000042 : Winning 29 0x200209 0x20010000042 :=
  nodePacked 15 2 false
    [(0xfffffdffefdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20010000102 : Winning 29 0x200209 0x20010000102 :=
  nodePacked 51 2 false
    [(0xfff7fdbbcdddecb4, .force 17 34 (.force 12 6 (.fork 25 29 38))),
    (0x4422021040, .force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.force 39 15 (.fork 35 19 47))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
