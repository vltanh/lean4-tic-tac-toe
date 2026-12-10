module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200609_10020000008102 : Winning 28 0x200609 0x10020000008102 :=
  nodePacked 22 2 false
    [(0x7feff1efff0f78e4, .force 23 20 (.fork 63 42 43)),
    (0x80000c1000900010, .force 6 12 (.force 14 2 (.force 38 54 (.force 26 50 (.force 18 30 (.force 48 33 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200819_8800040008000100 : Winning 28 0x200819 0x8800040008000100 :=
  nodePacked 25 1 false
    [(0x7777bbbbd5dde6e6, .force 17 29 (.force 38 55 (.fork 51 12 34))),
    (0x404420021000, .force 15 7 (.force 5 10 (.force 37 53 (.force 13 49 (.fork 1 2 9))))),
    (0x8000000000000, .force 55 38 (.force 1 2 (.force 15 7 (.force 5 10 (.force 9 13 (.fork 41 57 61))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_605003_e000040040000004,
     True.intro⟩

public theorem win_200819_8880000008000002 : Winning 28 0x200819 0x8880000008000002 :=
  nodePacked 51 2 false
    [(0x7777ffbbd5dde6e4, .force 17 34 (.force 25 29 (.fork 12 8 38))),
    (0x1100, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 15 7 (.fork 48 32 37)))))),
    (0x4422020000, .force 15 7 (.force 10 5 (.fork 8 9 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200819_8880000008000004 : Winning 28 0x200819 0x8880000008000004 :=
  nodePacked 51 1 false
    [(0x7777ff7ff75f6042, .force 15 7 (.force 10 5 (.fork 8 9 12))),
    (0x80008097a0, .force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.force 1 49 (.force 41 61 (.force 26 56 (.fork 22 30 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200819_8880040008000000 : Winning 28 0x200819 0x8880040008000000 :=
  nodePacked 51 1 false
    [(0x7777bbffd7df6046, .force 8 12 (.force 10 9 (.fork 15 5 7))),
    (0x4000200096a0, .force 2 1 (.force 35 19 (.force 34 17 (.force 18 50 (.fork 33 32 48)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100481009_1000121810000000,
     True.intro⟩

public theorem win_200819_8880080008000000 : Winning 28 0x200819 0x8880080008000000 :=
  nodePacked 51 1 false
    [(0x7777b7ffd7df6046, .force 8 12 (.force 10 9 (.fork 15 5 7))),
    (0x4000200097a0, .force 2 1 (.force 35 19 (.force 34 17 (.force 18 50 (.fork 33 32 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200829_111020004000000 : Winning 28 0x200829 0x111020004000000 :=
  nodePacked 60 1 false
    [(0xeeeefdfffbdf7356, .fork 15 7 10),
    (0x8480, .force 37 53 (.force 20 40 (.force 23 22 (.fork 63 42 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200829_1101020004000000 : Winning 28 0x200829 0x1101020004000000 :=
  nodePacked 52 1 false
    [(0xeeeefdfffbdf7356, .fork 15 7 10),
    (0x80, .force 1 2 (.force 9 13 (.fork 10 8 15))),
    (0x8400, .force 37 53 (.force 2 1 (.force 22 7 (.fork 42 62 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a09_20002000182 : Winning 28 0x200a09 0x20002000182 :=
  nodePacked 51 2 false
    [(0x7777f07ff55ff474, .force 63 42 (.force 59 55 (.fork 43 23 27))),
    (0x880098008800000, .force 42 63 (.force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 10 58 (.force 15 5 (.fork 48 32 37))))))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_500401009_64800010004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_500401009_1000044800010004,
     True.intro⟩

public theorem win_200a09_20002008102 : Winning 28 0x200a09 0x20002008102 :=
  nodePacked 38 2 false
    [(0x7777f03ff55f74e4, .force 55 4 (.force 63 42 (.force 59 51 (.fork 43 23 27)))),
    (0x880000000800010, .force 42 63 (.force 6 12 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8008098008000000, .force 6 12 (.force 4 55 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_502400009_1064800000004,
     True.intro⟩

public theorem win_200a09_60002000102 : Winning 28 0x200a09 0x60002000102 :=
  nodePacked 59 2 false
    [(0x73de70df715e7054, .force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 43 27 (.force 31 16 (.fork 63 23 47))))))),
    (0x20012000000020, .force 43 27 (.force 6 12 (.force 23 63 (.force 22 20 (.force 38 54 (.force 7 15 (.fork 55 4 39))))))),
    (0x80, .force 43 27 (.force 6 12 (.force 63 23 (.force 55 51 (.force 38 4 (.force 54 22 (.force 53 52 (.force 37 5 (.force 48 58 (.force 16 32 (.fork 26 15 31))))))))))),
    (0x840180008c010400, .force 6 12 (.force 7 15 (.force 4 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))),
    (0x800000, .force 15 7 (.force 12 6 (.force 14 13 (.force 5 10 (.force 37 53 (.force 26 48 (.force 38 50 (.force 39 36 (.fork 27 43 51)))))))))]
    [15, 43] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2060a8000_9000008240008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2060a8000_b000008040008,
     True.intro⟩

public theorem win_200a09_100020001000102 : Winning 28 0x200a09 0x100020001000102 :=
  nodePacked 40 2 false
    [(0x66fff0fffc0ff4f4, .force 63 42 (.force 23 43 (.fork 20 22 60))),
    (0x1800080002d00000, .force 15 7 (.force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26)))))),
    (0x8000040000000000, .force 7 15 (.force 6 12 (.force 4 5 (.force 38 55 (.force 22 54 (.fork 20 23 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a09_100030000000102 : Winning 28 0x200a09 0x100030000000102 :=
  nodePacked 24 2 false
    [(0xfadef0cffadf6014, .force 15 7 (.force 5 10 (.force 37 53 (.force 48 26 (.fork 12 6 36))))),
    (0x421003004001460, .force 63 42 (.force 43 23 (.force 15 7 (.force 47 31 (.force 39 35 (.fork 27 51 59)))))),
    (0x80000008080, .force 42 63 (.force 12 6 (.force 48 36 (.force 32 16 (.force 33 18 (.force 34 35 (.force 38 46 (.fork 51 17 25))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_245041_4044400000014,
     True.intro⟩

public theorem win_20100b_22002000024 : Winning 28 0x20100b 0x22002000024 :=
  nodePacked 33 4 false
    [(0xfdf0ed90fdd0cdd0, .force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))),
    (0x2000, .force 49 17 (.force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 32 35 (.fork 48 16 18))))))),
    (0x51009000d0000, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 17 49 51))))),
    (0x8004000020000, .force 4 8 (.force 9 6 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))))),
    (0x400000000, .force 4 8 (.force 38 55 (.force 49 17 (.force 48 18 (.force 50 51 (.force 16 32 (.fork 26 14 31))))))),
    (0x200000000000000, .force 9 6 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))]
    [9, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20020100b_22002000224,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20020100b_2022002000024,
     True.intro⟩

public theorem win_20100b_22200000024 : Winning 28 0x20100b 0x22200000024 :=
  nodePacked 45 4 false
    [(0x888000002020110, .force 63 42 (.force 46 29 (.force 47 44 (.force 15 31 (.force 30 60 (.fork 14 13 62)))))),
    (0x7777999dddddeec0, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8000400020000000, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))),
    (0x4000000000, .force 8 4 (.force 6 9 (.force 42 63 (.force 25 59 (.force 29 17 (.force 13 61 (.force 15 14 (.force 60 30 (.force 20 40 (.force 22 23 (.fork 28 19 44))))))))))),
    (0x40000000000, .force 4 8 (.force 6 9 (.force 38 55 (.force 25 51 (.force 29 17 (.force 22 54 (.force 23 20 (.fork 63 43 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100b_222000000024 : Winning 28 0x20100b 0x222000000024 :=
  nodePacked 33 4 false
    [(0x3ffd10dcdd9dcfd0, .force 17 49 (.force 63 42 (.fork 29 25 46))),
    (0xc000cd0022402000, .force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))),
    (0x2000100020000, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100b_1000000000080444 : Winning 28 0x20100b 0x1000000000080444 :=
  nodePacked 14 4 false
    [(0xbff90ff9b970bb0, .force 13 15 (.force 61 41 (.force 63 42 (.fork 29 45 46)))),
    (0x64002b004440a000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8000440020000000, .force 15 13 (.force 4 8 (.force 11 7 (.force 38 55 (.force 26 50 (.fork 41 56 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100b_1000000000084044 : Winning 28 0x20100b 0x1000000000084044 :=
  nodePacked 10 4 false
    [(0x110, .force 63 42 (.force 29 46 (.force 5 15 (.force 13 9 (.fork 61 41 45))))),
    (0x8aa0, .force 42 63 (.force 4 8 (.force 38 55 (.force 51 25 (.fork 34 17 46))))),
    (0xefffffffffd72000, .force 8 4 (.force 11 9 (.fork 15 5 7)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100b_1000000040088004 : Winning 28 0x20100b 0x1000000040088004 :=
  nodePacked 45 4 false
    [(0xcfdfddddbfd70990, .force 9 6 (.force 5 13 (.force 37 53 (.fork 41 33 61)))),
    (0x2020022200006660, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100b_1000200000088004 : Winning 28 0x20100b 0x1000200000088004 :=
  nodePacked 30 4 false
    [(0x808000080000110, .force 63 42 (.force 41 61 (.force 29 46 (.force 25 17 (.fork 9 6 57))))),
    (0x7f75bbb1dd56ee0, .force 42 63 (.force 8 4 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0xe000040022020000, .force 4 8 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))),
    (0x804400000000, .force 9 6 (.force 41 61 (.force 25 57 (.force 63 42 (.fork 29 17 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100b_1011000002000004 : Winning 28 0x20100b 0x1011000002000004 :=
  nodePacked 56 4 false
    [(0x1000100110, .force 9 6 (.force 5 13 (.force 41 61 (.force 11 26 (.fork 15 7 10))))),
    (0xaee0, .force 8 4 (.force 41 61 (.force 40 24 (.fork 42 43 63)))),
    (0xeeeeffeffdcf4000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100b_1101000002000004 : Winning 28 0x20100b 0x1101000002000004 :=
  nodePacked 52 4 false
    [(0x110, .force 9 6 (.force 5 13 (.force 37 53 (.force 7 22 (.fork 15 10 11))))),
    (0x200200000ee60, .force 4 8 (.force 20 36 (.force 23 22 (.fork 63 42 43)))),
    (0xeeecffdffddf0080, .force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100b_8088000020000004 : Winning 28 0x20100b 0x8088000020000004 :=
  nodePacked 59 4 false
    [(0x110, .force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30))))))),
    (0x6e0, .force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 8 4 25))))),
    (0xa800, .force 8 4 (.force 25 42 (.force 9 6 (.fork 41 57 61)))),
    (0x7777ffffdfdf4000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100b_8808000020000004 : Winning 28 0x20100b 0x8808000020000004 :=
  nodePacked 55 4 false
    [(0x110, .force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30))))))),
    (0x7777ffbfdfdfeee0, .fork 4 8 38),
    (0x4000000000, .force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100b_8880000020000004 : Winning 28 0x20100b 0x8880000020000004 :=
  nodePacked 51 4 false
    [(0x5537fdbfdd9fa9b0, .force 25 38 (.force 9 6 (.fork 41 57 61))),
    (0x2240024002404640, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_4004004012 : Winning 28 0x201029 0x4004004012 :=
  nodePacked 50 2 false
    [(0x11d0030000d00fc4, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 51 49 (.force 34 17 (.fork 33 18 35))))))),
    (0xea0bf89ffb0f2000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000008000, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46))))))),
    (0x400000000000000, .force 10 15 (.force 9 6 (.force 11 8 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216201000_9000021040008,
     True.intro⟩

public theorem win_201029_4004004210 : Winning 28 0x201029 0x4004004210 :=
  nodePacked 50 1 false
    [(0x20000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 51 49 (.force 35 19 (.fork 34 17 33))))))),
    (0x7000090000500440, .force 2 1 (.force 18 34 (.force 48 33 (.force 53 37 (.fork 63 42 58))))),
    (0xffbf0bffb8fa980, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 48 18 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_40084010400 : Winning 28 0x201029 0x40084010400 :=
  nodePacked 58 1 false
    [(0x88ef88ef08cee006, .force 6 9 (.fork 4 7 8)),
    (0x7310731073100990, .force 9 6 (.fork 1 13 2)),
    (0x200, .force 1 2 (.force 53 37 (.force 48 63 (.force 33 18 (.force 17 49 (.force 25 29 (.fork 51 34 38))))))),
    (0x40, .force 4 8 (.force 53 37 (.force 48 63 (.force 36 24 (.force 20 52 (.force 22 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_1000600040004 : Winning 28 0x201029 0x1000600040004 :=
  nodePacked 50 1 false
    [(0xfffafff0ffdbec02, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 15 10 (.force 14 13 (.force 26 38 (.force 31 16 (.fork 63 42 47)))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216201000_2202020000020002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216201000_2022020000020002,
     True.intro⟩

public theorem win_201029_4004004000012 : Winning 28 0x201029 0x4004004000012 :=
  nodePacked 14 2 false
    [(0xfffbffbffbdf0bc4, .fork 15 10 13),
    (0x400, .force 15 13 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xa000, .force 6 9 (.force 2 10 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_4004004000210 : Winning 28 0x201029 0x4004004000210 :=
  nodePacked 14 1 false
    [(0xfffbffbffbdf09c6, .fork 15 10 13),
    (0xa400, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_5000200040004 : Winning 28 0x201029 0x5000200040004 :=
  nodePacked 34 1 false
    [(0xfff0fff9ffdbec02, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 42 63 (.force 38 46 (.fork 51 17 25)))]
    [49, 51] (by decide +kernel)
    ⟨moveForcesPacked 51 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2084600011_1b890000),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200408049_b000400020002,
     True.intro⟩

public theorem win_201029_800000800a010 : Winning 28 0x201029 0x800000800a010 :=
  nodePacked 39 1 false
    [(0x7fd67b0ee0ce4fc6, .force 37 53 (.force 36 38 (.force 48 24 (.force 32 16 (.fork 42 47 63))))),
    (0x21807117010000, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000100000, .force 1 2 (.force 37 53 (.force 41 61 (.force 36 38 (.force 48 24 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_800800000a010 : Winning 28 0x201029 0x800800000a010 :=
  nodePacked 27 1 false
    [(0x32402a0040d00006, .force 6 9 (.force 53 37 (.force 63 42 (.force 29 46 (.force 25 17 (.force 24 26 (.fork 48 36 58))))))),
    (0x4db7d17f970f4fc0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x40020000000, .force 1 2 (.force 9 6 (.force 37 53 (.force 41 61 (.force 45 33 (.force 22 60 (.force 23 20 (.force 19 31 (.fork 25 28 57))))))))),
    (0x8000000000000000, .force 1 2 (.force 6 9 (.force 37 53 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 44 28 (.fork 32 36 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_28000008008002 : Winning 28 0x201029 0x28000008008002 :=
  nodePacked 39 2 false
    [(0xffd7ff7ff7df6c04, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.force 28 19 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_28008000008002 : Winning 28 0x201029 0x28008000008002 :=
  nodePacked 27 2 false
    [(0xffd7ff7ff7df6c04, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 63 42 (.force 23 43 (.force 19 31 (.force 22 20 (.force 25 28 (.fork 29 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_41002000008200 : Winning 28 0x201029 0x41002000008200 :=
  nodePacked 26 1 false
    [(0x44be004000004dd6, .force 16 31 (.force 63 42 (.force 23 43 (.force 22 20 (.force 18 30 (.force 17 19 (.fork 29 25 46))))))),
    (0xbb00ff9ffbdf2000, .force 4 8 (.force 38 55 (.force 14 50 (.force 2 1 (.fork 6 7 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_80004004004010 : Winning 28 0x201029 0x80004004004010 :=
  nodePacked 50 1 false
    [(0x2646, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 51 49 (.force 34 17 (.fork 33 18 35))))))),
    (0xff7bffbffbdf8980, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_81002000008200 : Winning 28 0x201029 0x81002000008200 :=
  nodePacked 26 1 false
    [(0x70100b0000500086, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0xf6ef0dffb8f6d50, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 8 4 (.force 41 61 (.force 56 11 (.force 40 24 (.fork 60 20 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_84004004000010 : Winning 28 0x201029 0x84004004000010 :=
  nodePacked 14 1 false
    [(0xff7bffbffbdf0bc6, .fork 15 10 13),
    (0xa400, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_b0000000008002 : Winning 28 0x201029 0xb0000000008002 :=
  nodePacked 54 2 false
    [(0xff0fffffffdf6c04, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 63 42 (.force 23 43 (.force 6 9 (.fork 22 20 38)))),
    (0x240, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_e0000000008002 : Winning 28 0x201029 0xe0000000008002 :=
  nodePacked 52 2 false
    [(0xff0fffffffdf6c04, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_800000088000a000 : Winning 28 0x201029 0x800000088000a000 :=
  nodePacked 47 1 false
    [(0x7fff7ff77fdf4c06, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 2 1 (.force 37 53 (.force 42 32 (.force 22 62 (.force 60 41 (.fork 20 23 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_800080080000a000 : Winning 28 0x201029 0x800080080000a000 :=
  nodePacked 31 1 false
    [(0x7fff77777fdf4c06, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 2 1 (.force 16 26 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))))]
    [39, 43] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2089201_8000b00000808,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2089201_8000d00000808,
     True.intro⟩

public theorem win_201049_500222 : Winning 28 0x201049 0x500222 :=
  nodePacked 13 2 false
    [(0x77e7fbabdd8dcc84, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x818001002020110, .force 15 14 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47)))))),
    (0x4420000000, .force 8 4 (.force 15 14 (.force 42 63 (.force 25 59 (.force 37 49 (.force 32 47 (.fork 48 16 26))))))),
    (0x40000000000, .force 4 8 (.force 15 14 (.force 38 55 (.force 25 51 (.force 37 49 (.force 36 39 (.fork 48 24 26))))))),
    (0x8000000000000000, .force 4 8 (.force 14 15 (.force 38 55 (.force 50 26 (.force 51 25 (.force 34 17 (.fork 2 10 18)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201049_4000104210 : Winning 28 0x201049 0x4000104210 :=
  nodePacked 15 1 false
    [(0x7fca3b8a6ace2986, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x21002000000420, .force 1 2 (.force 41 61 (.force 11 7 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8000c40591010000, .force 1 2 (.force 5 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [26, 36, 50, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209049_4004104210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209049_5000104210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209049_4004000104210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209049_10004000104210,
     True.intro⟩

public theorem win_201049_7000008200 : Winning 28 0x201049 0x7000008200 :=
  nodePacked 39 1 false
    [(0x2c02, .force 63 42 (.force 23 43 (.force 7 55 (.fork 4 5 8)))),
    (0x7f7ef30ffb5f4004, .force 4 8 (.force 7 5 (.force 23 55 (.fork 63 42 43)))),
    (0x800000008001b0, .force 1 2 (.force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x80000c0000000000, .force 1 2 (.force 4 8 (.force 7 5 (.force 23 55 (.force 22 20 (.fork 41 60 61))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202009021_222000400408,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202009021_1000222000000408,
     True.intro⟩

public theorem win_201049_d000008200 : Winning 28 0x201049 0xd000008200 :=
  nodePacked 37 1 false
    [(0xffd7ff0ff7df6c06, .force 5 53 (.fork 4 7 8)),
    (0x200000000001b0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000201049_d008008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000201049_800d000008200,
     True.intro⟩

public theorem win_201049_1000004000000700 : Winning 28 0x201049 0x1000004000000700 :=
  nodePacked 11 1 false
    [(0x41f1203040500036, .force 15 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0x40000008080, .force 1 2 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 24 36 (.fork 25 27 29))))))))),
    (0x2e0edb8fbf8f6000, .force 7 15 (.force 2 1 (.force 5 4 (.force 37 53 (.force 22 52 (.fork 42 62 63)))))),
    (0x8000000000000000, .force 1 2 (.force 15 7 (.force 13 14 (.force 61 41 (.force 29 45 (.force 25 17 (.force 37 49 (.force 26 48 (.force 27 24 (.force 31 16 (.force 19 23 (.fork 28 22 30))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201049_1000007000000200 : Winning 28 0x201049 0x1000007000000200 :=
  nodePacked 39 1 false
    [(0x1000000040cc06, .force 63 42 (.force 23 43 (.force 7 55 (.fork 4 5 8)))),
    (0x190, .force 63 42 (.force 2 1 (.force 43 23 (.force 47 35 (.force 15 31 (.fork 14 10 13)))))),
    (0x20, .force 63 42 (.force 23 43 (.force 46 29 (.force 7 55 (.force 15 11 (.force 27 51 (.fork 31 19 47))))))),
    (0xefefff0fff9f2000, .force 4 8 (.force 2 1 (.force 5 7 (.fork 10 14 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201049_100000e000000200 : Winning 28 0x201049 0x100000e000000200 :=
  nodePacked 36 1 false
    [(0x9000000090cdb6, .force 48 24 (.force 16 32 (.force 18 33 (.force 17 19 (.force 29 25 (.fork 63 42 46)))))),
    (0xef6fff0fff4f2000, .force 4 8 (.force 5 7 (.force 52 20 (.force 2 1 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201049_4000004000000212 : Winning 28 0x201049 0x4000004000000212 :=
  nodePacked 15 2 false
    [(0xc40480002004, .force 5 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x420, .force 13 14 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x3fde3b9a7b9e4980, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x21002104010000, .force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))),
    (0x8000000000400000, .force 5 10 (.force 11 7 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 27 39 (.fork 26 24 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201049_4000004000000214 : Winning 28 0x201049 0x4000004000000214 :=
  nodePacked 22 1 false
    [(0xaffffcbfff0feda2, .force 20 23 (.fork 60 40 41)),
    (0x100000, .force 60 41 (.force 44 28 (.force 63 42 (.force 43 23 (.force 46 29 (.force 47 45 (.force 31 15 (.force 16 26 (.force 35 39 (.force 51 19 (.force 34 17 (.fork 32 33 48)))))))))))),
    (0x800000, .force 63 42 (.force 46 29 (.force 60 41 (.force 44 28 (.force 47 45 (.force 31 15 (.force 16 26 (.force 40 20 (.fork 32 36 48))))))))),
    (0x1000030000000000, .force 63 42 (.fork 23 20 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_201049_4000044000000210 : Winning 28 0x201049 0x4000044000000210 :=
  nodePacked 34 1 false
    [(0xbff27b90ff90eda0, .force 51 17 (.force 35 19 (.force 33 32 (.force 18 48 (.fork 2 1 50))))),
    (0x5802b000d0000, .force 17 51 (.force 29 25 (.force 63 46 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))))),
    (0x8000000400000, .force 2 1 (.force 18 50 (.force 48 33 (.force 16 32 (.force 26 31 (.force 10 14 (.fork 15 5 37)))))))]
    [1, 2, 17] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200408029_2000022000000484,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200408029_2000022000000482,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200408029_2000022000040480,
     True.intro⟩

public theorem win_201049_8000004000008210 : Winning 28 0x201049 0x8000004000008210 :=
  nodePacked 16 1 false
    [(0x800000000006, .force 31 26 (.force 48 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 60 40 41)))))),
    (0xfff68bf6e8e6da0, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.fork 28 24 44))))),
    (0x7000170011500000, .force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211049_8000004080008210,
     True.intro⟩

public theorem win_201049_c000004000000210 : Winning 28 0x201049 0xc000004000000210 :=
  nodePacked 60 1 false
    [(0x2ffffcbfff0feda6, .force 20 40 (.fork 22 23 41)),
    (0x10000900000, .force 1 2 (.fork 41 22 61)),
    (0x400000, .force 20 40 (.force 2 1 (.force 14 10 (.force 28 44 (.force 16 24 (.force 31 26 (.force 30 29 (.fork 15 13 45)))))))),
    (0x20000000000, .force 20 40 (.force 22 23 (.force 2 1 (.force 10 14 (.force 5 15 (.force 37 53 (.force 52 7 (.force 48 56 (.force 24 36 (.fork 28 16 44))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201083_10022000400008 : Winning 28 0x201083 0x10022000400008 :=
  nodePacked 60 2 false
    [(0x4000400000ee64, .force 44 28 (.force 8 4 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x110, .force 63 42 (.force 62 61 (.force 46 29 (.force 30 14 (.force 45 15 (.fork 44 28 47)))))),
    (0xefafdd9dff9f0000, .force 4 8 (.force 5 6 (.force 15 10 (.fork 13 9 14))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_206200021_1002000048088,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_206200021_1002000048808,
     True.intro⟩

public theorem win_201089_24002008200 : Winning 28 0x201089 0x24002008200 :=
  nodePacked 57 1 false
    [(0x750fe197fd0f6006, .force 4 8 (.force 5 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 63 42 43)))))),
    (0x10, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 52 37 (.force 48 56 (.force 16 32 (.fork 24 28 36))))))))),
    (0x8e0080000000d40, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 52 37 (.force 36 4 (.fork 48 24 56)))))))),
    (0x10000000900000, .force 1 2 (.force 4 8 (.force 5 6 (.force 53 37 (.force 49 61 (.force 33 17 (.force 48 18 (.fork 63 42 58)))))))),
    (0x2000000000, .force 2 1 (.force 4 8 (.force 42 63 (.force 22 62 (.force 20 23 (.force 36 52 (.force 48 24 (.force 32 16 (.fork 40 44 60))))))))),
    (0x8000000000000000, .force 1 2 (.force 4 8 (.force 5 6 (.force 53 37 (.force 49 61 (.force 33 17 (.force 48 18 (.force 36 24 (.force 52 20 (.force 54 55 (.fork 60 51 56)))))))))))]
    [5, 22, 35, 42, 44] (by decide +kernel)
    ⟨moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_10c640008_8001000042090001),
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_10c600008_8001000002018001,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_10c600008_8401000002010001,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_10c700008_9001000002810001),
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_10c600008_8021000002010001,
     True.intro⟩

public theorem win_201089_24802008000 : Winning 28 0x201089 0x24802008000 :=
  nodePacked 44 1 false
    [(0xf5ffe9b7fddf6c06, .force 4 8 (.fork 6 5 9)),
    (0x800000000000170, .force 42 63 (.force 2 1 (.force 22 62 (.force 60 28 (.fork 20 23 40))))),
    (0x200040000000000, .force 9 6 (.force 8 4 (.force 60 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10040c009_842000201020,
     True.intro⟩

public theorem win_201089_124002008000 : Winning 28 0x201089 0x124002008000 :=
  nodePacked 35 1 false
    [(0xf5ffe9b7fddf6c06, .force 4 8 (.fork 6 5 9)),
    (0x800040000000170, .force 2 1 (.force 51 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x200000000000000, .force 9 6 (.force 2 1 (.force 51 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100408019_842004001400,
     True.intro⟩

public theorem win_201089_1001001100010 : Winning 28 0x201089 0x1001001100010 :=
  nodePacked 52 1 false
    [(0xffceffcfee8e6346, .force 15 11 (.force 37 22 (.fork 5 10 53))),
    (0x20000000008c20, .force 1 2 (.force 41 61 (.fork 22 37 60))),
    (0x2000400000, .force 6 9 (.force 15 11 (.force 10 5 (.fork 2 1 14))))]
    [16, 28] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_202640001_2002000022022,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_202640001_2002000022202,
     True.intro⟩

public theorem win_201089_1001001110000 : Winning 28 0x201089 0x1001001110000 :=
  nodePacked 28 1 false
    [(0xfefefeefeeceec06, .force 4 8 (.fork 6 5 9)),
    (0x100010000000360, .force 1 2 (.force 41 61 (.fork 60 22 44)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_283009_1000200070002,
     True.intro⟩

public theorem win_201089_1001011100000 : Winning 28 0x201089 0x1001011100000 :=
  nodePacked 16 1 false
    [(0xfefefeefeeceec06, .force 4 8 (.fork 6 5 9)),
    (0x100010000000360, .force 15 11 (.force 63 42 (.fork 31 26 47)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211089_1001011100010,
     True.intro⟩

public theorem win_201089_1000000040408020 : Winning 28 0x201089 0x1000000040408020 :=
  nodePacked 45 1 false
    [(0x6000420020002006, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0xfff99ff9b9b4f50, .force 1 2 (.force 61 41 (.force 29 13 (.fork 63 42 46)))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 61 13 (.fork 1 2 41)))))),
    (0x8000000000000000, .force 1 2 (.force 61 41 (.force 29 13 (.force 25 17 (.force 6 9 (.force 4 8 (.fork 38 51 55)))))))]
    [18, 26] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202009801_1000044040208,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202009801_1000004440208,
     True.intro⟩

end TicTacToe.Qubic
