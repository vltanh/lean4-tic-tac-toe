module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200019_80002000001002 : Winning 29 0x200019 0x80002000001002 :=
  nodePacked 15 2 false
    [(0xff7fffdfffdf6304, .force 5 10 (.fork 7 6 11)),
    (0x460, .force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x880, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 2 62 (.force 14 6 (.fork 50 34 38))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_80008000001080 : Winning 29 0x200019 0x80008000001080 :=
  nodePacked 23 1 false
    [(0x7f7ff37fff5fef66, .fork 63 42 43),
    (0x80000c0000000000, .force 1 2 (.force 22 20 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_80008080800000 : Winning 29 0x200019 0x80008080800000 :=
  nodePacked 7 1 false
    [(0xff7fff7f7757ec06, .force 6 5 (.fork 12 8 9)),
    (0x1360, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_80008080880000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_80008088800000,
     True.intro⟩

public theorem win_200019_80008100000080 : Winning 29 0x200019 0x80008100000080 :=
  nodePacked 23 1 false
    [(0x7f7ff37eff5fff66, .fork 63 42 43),
    (0x80000c0000000000, .force 1 2 (.force 22 20 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_80008800000080 : Winning 29 0x200019 0x80008800000080 :=
  nodePacked 23 1 false
    [(0x7f7f7377ff5fff66, .fork 63 42 43),
    (0x8000040000000000, .force 1 2 (.force 22 20 (.fork 41 60 61))),
    (0x800000000000, .force 43 63 (.force 1 2 (.force 22 20 (.fork 41 60 61))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500089_10011100000010,
     True.intro⟩

public theorem win_200019_80008800800000 : Winning 29 0x200019 0x80008800800000 :=
  nodePacked 7 1 false
    [(0xff7f7777ff5fec06, .force 6 5 (.fork 12 8 9)),
    (0x1360, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_80088800800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_80808800800000,
     True.intro⟩

public theorem win_200019_80020000001080 : Winning 29 0x200019 0x80020000001080 :=
  nodePacked 48 1 false
    [(0xe000e00060006, .force 16 32 (.force 26 31 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0xff70fd70ff58ef60, .force 32 16 (.force 1 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 18 33 (.force 22 30 (.fork 23 20 43)))))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_211009_10040b0000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_211009_10040d0000000,
     True.intro⟩

public theorem win_200019_80080000800080 : Winning 29 0x200019 0x80080000800080 :=
  nodePacked 39 1 false
    [(0x2000000000000046, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 37 36 (.force 5 53 (.force 15 10 (.fork 13 14 49))))))))),
    (0x5d5db17fdd5da820, .force 12 8 (.force 9 6 (.force 1 2 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46))))))),
    (0x8200400022021300, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 36 52 (.force 37 38 (.force 45 33 (.force 15 30 (.fork 5 10 53))))))))),
    (0x22000000004400, .force 12 8 (.force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61))))))),
    (0x60000000000, .force 1 2 (.force 12 8 (.force 9 6 (.force 5 13 (.force 37 53 (.force 36 38 (.force 52 20 (.force 48 24 (.fork 15 10 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_80088000000080 : Winning 29 0x200019 0x80088000000080 :=
  nodePacked 23 1 false
    [(0xc000000000000006, .force 12 8 (.force 20 22 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))),
    (0x3f7f7377ff0fff60, .force 2 1 (.force 22 20 (.fork 42 62 63))),
    (0x40000500000, .force 1 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500089_10011100000010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500089_10111000000010,
     True.intro⟩

public theorem win_200019_80088000800000 : Winning 29 0x200019 0x80088000800000 :=
  nodePacked 7 1 false
    [(0xff7f7777ff5fec06, .force 6 5 (.fork 12 8 9)),
    (0x1360, .force 1 2 (.force 11 15 (.force 41 61 (.force 56 26 (.force 60 22 (.force 20 40 (.fork 52 36 48)))))))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_80088800800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_80888000800000,
     True.intro⟩

public theorem win_200019_80700000000000 : Winning 29 0x200019 0x80700000000000 :=
  nodePacked 47 1 false
    [(0x7f7f0bbb7fdf7306, .force 63 42 (.force 15 31 (.force 7 11 (.fork 5 6 10)))),
    (0x4480008ce0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_80800000800080 : Winning 29 0x200019 0x80800000800080 :=
  nodePacked 39 1 false
    [(0x2000020000000006, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 37 36 (.force 5 53 (.force 15 10 (.fork 13 14 49))))))))),
    (0xf6f705fff0fff60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0100d2000500000, .force 1 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_80808000800000 : Winning 29 0x200019 0x80808000800000 :=
  nodePacked 7 1 false
    [(0xff7f7777ff5fec06, .force 6 5 (.fork 12 8 9)),
    (0x1360, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [35, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_80808800800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_80888000800000,
     True.intro⟩

public theorem win_200019_80b00000000000 : Winning 29 0x200019 0x80b00000000000 :=
  nodePacked 46 1 false
    [(0x7f7f0bffdfdfeee6, .force 12 8 (.fork 63 29 42)),
    (0x1100, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x8000040020000000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_80e00000000000 : Winning 29 0x200019 0x80e00000000000 :=
  nodePacked 44 1 false
    [(0xee7f0cffee0feee6, .force 12 8 (.force 60 28 (.force 20 40 (.fork 22 23 41)))),
    (0x801100, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x1100030011500000, .force 12 8 (.force 6 9 (.force 5 7 (.force 2 1 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_81000000800080 : Winning 29 0x200019 0x81000000800080 :=
  nodePacked 39 1 false
    [(0x2000020000000006, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 37 36 (.force 5 53 (.force 15 10 (.fork 13 14 49))))))))),
    (0xf6ef05fff0fff60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0100d2000500000, .force 1 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_81008000000080 : Winning 29 0x200019 0x81008000000080 :=
  nodePacked 23 1 false
    [(0x7f7ef37fff5fff66, .fork 63 42 43),
    (0x80000c0000000000, .force 1 2 (.force 22 20 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_81008000800000 : Winning 29 0x200019 0x81008000800000 :=
  nodePacked 7 1 false
    [(0xff7eff7fff5fec06, .force 6 5 (.fork 12 8 9)),
    (0x1360, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_90000000400080 : Winning 29 0x200019 0x90000000400080 :=
  nodePacked 37 1 false
    [(0x2026, .force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.force 20 60 (.force 44 36 (.fork 35 34 38))))))))),
    (0x4000000000d740, .force 53 5 (.force 1 2 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))),
    (0xff0fff5fff1f0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 15 53)))))]
    [23, 39, 53] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601021_64c,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601021_4648,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601021_748,
     True.intro⟩

public theorem win_200019_90000000800080 : Winning 29 0x200019 0x90000000800080 :=
  nodePacked 39 1 false
    [(0x2000000000000006, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 9 6 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))))),
    (0x707f05fff0fff60, .force 1 2 (.force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xd8000d0000100000, .force 1 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38))))))),
    (0x20000000000, .force 12 8 (.force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 37 36 (.force 13 49 (.fork 5 1 53))))))))),
    (0x8000000000000, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 6 (.force 41 57 (.fork 1 2 61)))))))]
    [22, 37, 53, 54] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_623,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_8622,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_e22,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_722,
     True.intro⟩

public theorem win_200019_90002000000080 : Winning 29 0x200019 0x90002000000080 :=
  nodePacked 22 1 false
    [(0x7f0ff3dfff0fff66, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000100000, .force 1 2 (.fork 41 60 61))]
    [23, 53, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_90002000800080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_b0002000000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_d0002000000080,
     True.intro⟩

public theorem win_200019_90008000000080 : Winning 29 0x200019 0x90008000000080 :=
  nodePacked 23 1 false
    [(0x7f0ff35fff1fff66, .fork 63 42 43),
    (0x80000c2000000000, .force 22 20 (.force 1 2 (.fork 41 60 61)))]
    [22, 53, 54] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500089_90001000200010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500089_d0001000000010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500089_b0001000000010,
     True.intro⟩

public theorem win_200019_90008000800000 : Winning 29 0x200019 0x90008000800000 :=
  nodePacked 7 1 false
    [(0xff0fff7fff5f7306, .force 5 6 (.fork 15 10 11)),
    (0x8c60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_b0008000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_d0008000800000,
     True.intro⟩

public theorem win_200019_a0000000800080 : Winning 29 0x200019 0xa0000000800080 :=
  nodePacked 39 1 false
    [(0x2000000006, .force 12 8 (.force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))))),
    (0xd0df05fff0fff60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x5202090000500000, .force 12 8 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 41 (.force 29 45 (.fork 63 42 46))))))),
    (0x2000020000000000, .force 1 2 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 37 36 (.force 9 6 (.fork 13 5 49))))))))),
    (0x8000040000000000, .force 1 2 (.force 12 8 (.force 9 6 (.force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))))))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_e22,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_b22,
     True.intro⟩

public theorem win_200019_a0008000800000 : Winning 29 0x200019 0xa0008000800000 :=
  nodePacked 7 1 false
    [(0xff0fff7fff5f7306, .force 5 6 (.fork 15 10 11)),
    (0x8c60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_b0008000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_e0008000800000,
     True.intro⟩

public theorem win_200019_a0040000000002 : Winning 29 0x200019 0xa0040000000002 :=
  nodePacked 22 2 false
    [(0xef0ff0ffff0fffe4, .force 60 41 (.fork 20 23 40)),
    (0x900000, .force 12 8 (.force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))),
    (0x10000b0000000000, .force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_b0040000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_e0040000000002,
     True.intro⟩

public theorem win_200019_a0040000000004 : Winning 29 0x200019 0xa0040000000004 :=
  nodePacked 22 1 false
    [(0xef0ff0ffff0fffe2, .force 60 41 (.fork 20 23 40)),
    (0x900000, .force 12 8 (.force 9 6 (.force 41 60 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x10000b0000000000, .force 20 23 (.force 52 36 (.force 7 37 (.force 6 5 (.fork 12 8 9)))))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_b0040000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_e0040000000004,
     True.intro⟩

public theorem win_200019_b0000000000080 : Winning 29 0x200019 0xb0000000000080 :=
  nodePacked 54 1 false
    [(0x3000030000000006, .force 12 8 (.force 6 9 (.force 22 38 (.force 23 20 (.fork 63 42 43))))),
    (0x4f0ff05fff0fff60, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x80000c0000100000, .force 1 2 (.force 12 8 (.force 6 9 (.force 22 38 (.fork 41 60 61)))))]
    [22, 23, 37, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600148_e21,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600148_e22,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600148_8e20,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600148_2e20,
     True.intro⟩

public theorem win_200019_b0000000000200 : Winning 29 0x200019 0xb0000000000200 :=
  nodePacked 54 1 false
    [(0x3000000000000006, .force 12 8 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 6 (.force 29 46 (.fork 25 17 51))))))),
    (0x4f0ff0ffff0ffde0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xb0000100000, .force 2 1 (.force 42 63 (.force 22 62 (.force 6 38 (.force 5 7 (.fork 10 14 15)))))),
    (0x400000, .force 1 2 (.force 12 8 (.force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.fork 51 25 57))))))))),
    (0x8000000000800000, .force 1 2 (.force 12 8 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 51 25 57))))))),
    (0x40000000000, .force 1 2 (.force 12 8 (.force 41 61 (.force 22 60 (.force 38 6 (.force 35 44 (.fork 51 19 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0000000001000 : Winning 29 0x200019 0xb0000000001000 :=
  nodePacked 54 1 false
    [(0x3000000000000006, .force 63 42 (.force 23 43 (.force 22 20 (.force 6 38 (.force 5 7 (.force 15 10 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37)))))))))),
    (0x4f0ff0ffff0fefe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xb0000900000, .force 2 1 (.force 42 63 (.force 22 62 (.force 6 38 (.force 10 14 (.fork 5 7 15)))))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 6 38 (.force 7 5 (.force 15 11 (.force 63 43 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37))))))))))))]
    [22, 63] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600148_4000000e01,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600148_24000000e00,
     True.intro⟩

public theorem win_200019_b0000000002000 : Winning 29 0x200019 0xb0000000002000 :=
  nodePacked 54 1 false
    [(0xc00006, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 6 (.force 57 41 (.fork 51 38 60))))))),
    (0x4f0ff0ffff0fdfe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xb0000f0000100000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0000000004000 : Winning 29 0x200019 0xb0000000004000 :=
  nodePacked 54 1 false
    [(0x8000040000000006, .force 12 8 (.force 6 9 (.force 22 38 (.force 20 23 (.fork 60 40 41))))),
    (0x4e0ef0ffff0fbfe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x31010b0000900000, .force 2 1 (.force 12 8 (.force 6 9 (.force 22 38 (.fork 42 62 63))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0000000008000 : Winning 29 0x200019 0xb0000000008000 :=
  nodePacked 54 1 false
    [(0x8000040000000006, .force 12 8 (.force 6 9 (.force 22 38 (.force 20 23 (.fork 60 40 41))))),
    (0x4f0ff0ffff0f7fe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x30000b0000900000, .force 2 1 (.force 12 8 (.force 6 9 (.force 22 38 (.fork 42 62 63))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 57 41 (.fork 51 38 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0000000040000 : Winning 29 0x200019 0xb0000000040000 :=
  nodePacked 54 1 false
    [(0x6, .force 12 8 (.force 6 9 (.force 22 38 (.force 23 20 (.fork 63 42 43))))),
    (0xf7e0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0xff0fffffffdb0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0000000800000 : Winning 29 0x200019 0xb0000000800000 :=
  nodePacked 54 1 false
    [(0x6, .force 63 42 (.force 12 8 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 6 9 22)))))),
    (0xf760, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xff0fff7fff5f0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [7, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600148_e22,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600148_2e02,
     True.intro⟩

public theorem win_200019_b0000001000000 : Winning 29 0x200019 0xb0000001000000 :=
  nodePacked 54 1 false
    [(0x6, .force 12 8 (.force 6 9 (.force 22 38 (.force 20 23 (.fork 60 40 41))))),
    (0xd0df1fffe0fffe0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xf2020e0000d00000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0000004000000 : Winning 29 0x200019 0xb0000004000000 :=
  nodePacked 54 1 false
    [(0x6, .force 12 8 (.force 6 9 (.force 22 38 (.force 23 20 (.fork 63 42 43))))),
    (0x400400000f7e0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xff0bffbffbdf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0000010000000 : Winning 29 0x200019 0xb0000010000000 :=
  nodePacked 54 1 false
    [(0x6, .force 12 8 (.force 6 9 (.force 22 38 (.force 23 20 (.fork 63 42 43))))),
    (0xf7e0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xff0fffffefdf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0000100000000 : Winning 29 0x200019 0xb0000100000000 :=
  nodePacked 54 1 false
    [(0x6, .force 12 8 (.force 6 9 (.force 22 38 (.force 23 20 (.fork 63 42 43))))),
    (0xf7e0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xff0ffffeffdf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0000200000000 : Winning 29 0x200019 0xb0000200000000 :=
  nodePacked 54 1 false
    [(0x6, .force 12 8 (.force 6 9 (.force 22 38 (.force 23 20 (.fork 63 42 43))))),
    (0x4f0ff0fdff0fffe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xb0000f0000d00000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0000800000000 : Winning 29 0x200019 0xb0000800000000 :=
  nodePacked 54 1 false
    [(0x6, .force 12 8 (.force 6 9 (.force 22 38 (.force 23 20 (.fork 63 42 43))))),
    (0xf7e0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xff0ffff7ffdf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0001000000000 : Winning 29 0x200019 0xb0001000000000 :=
  nodePacked 54 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 12 8 (.fork 6 9 38))))),
    (0x4f0ff0efff0fffe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xb0000f0000d00000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0008000000000 : Winning 29 0x200019 0xb0008000000000 :=
  nodePacked 54 1 false
    [(0x6, .force 12 8 (.force 6 9 (.force 22 38 (.force 23 20 (.fork 63 42 43))))),
    (0xf760, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xff0fff7fff5f0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [7, 23] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600148_2e20,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600148_2e02,
     True.intro⟩

public theorem win_200019_b0020000000000 : Winning 29 0x200019 0xb0020000000000 :=
  nodePacked 54 1 false
    [(0xe0a6, .force 12 8 (.force 6 9 (.force 22 38 (.force 23 20 (.fork 63 42 43))))),
    (0x440, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.force 60 40 (.force 51 57 (.force 19 35 (.force 25 28 (.fork 17 29 34))))))))),
    (0x200000002001300, .force 2 1 (.force 42 63 (.force 22 62 (.force 23 20 (.force 6 38 (.force 5 7 (.fork 10 14 15))))))),
    (0xfd0ffdfffddf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0040000000000 : Winning 29 0x200019 0xb0040000000000 :=
  nodePacked 54 1 false
    [(0x6, .force 12 8 (.force 6 9 (.force 22 38 (.force 20 23 (.fork 60 40 41))))),
    (0x80000000200e4a0, .force 1 2 (.force 41 61 (.force 22 60 (.force 6 38 (.fork 12 8 9))))),
    (0x240, .force 1 2 (.force 12 8 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))))),
    (0x1100, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 6 38 (.force 7 5 (.force 15 11 (.force 63 43 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37)))))))))))),
    (0xf70ffbfffddf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0080000000000 : Winning 29 0x200019 0xb0080000000000 :=
  nodePacked 54 1 false
    [(0x6, .force 12 8 (.force 6 9 (.force 22 38 (.force 20 23 (.fork 60 40 41))))),
    (0xf7e0, .force 42 63 (.force 2 1 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xff0ff7ffffdf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0100000000000 : Winning 29 0x200019 0xb0100000000000 :=
  nodePacked 54 1 false
    [(0x6, .force 12 8 (.force 6 9 (.force 22 38 (.force 23 20 (.fork 63 42 43))))),
    (0xf7e0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xff0fefffffdf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0400000000000 : Winning 29 0x200019 0xb0400000000000 :=
  nodePacked 54 1 false
    [(0x7f0fb3bbff0fe0a6, .force 12 8 (.force 6 9 (.force 22 38 (.force 23 20 (.fork 63 42 43))))),
    (0x1740, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x80000c4400d00800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b0800000000000 : Winning 29 0x200019 0xb0800000000000 :=
  nodePacked 54 1 false
    [(0x6, .force 12 8 (.force 6 9 (.force 22 38 (.force 23 20 (.fork 63 42 43))))),
    (0xf7e0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xff0f7fffffdf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_c0000000800080 : Winning 29 0x200019 0xc0000000800080 :=
  nodePacked 39 1 false
    [(0x2, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 9 6 (.force 41 57 (.force 60 22 (.fork 44 28 35))))))))),
    (0x2000020000400004, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 6 (.force 38 51 (.force 37 36 (.force 13 49 (.fork 5 1 53))))))))),
    (0x707f07fff0fff60, .force 1 2 (.force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x5808090000100000, .force 12 8 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 41 (.force 29 45 (.fork 63 42 46))))))),
    (0x8000040000000000, .force 1 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))))]
    [52, 53] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_722,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_b22,
     True.intro⟩

public theorem win_200019_c0008000800000 : Winning 29 0x200019 0xc0008000800000 :=
  nodePacked 7 1 false
    [(0xff0fff7fff5fec06, .force 6 5 (.fork 12 8 9)),
    (0x1360, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [52, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_d0008000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_e0008000800000,
     True.intro⟩

public theorem win_200019_d0000000000080 : Winning 29 0x200019 0xd0000000000080 :=
  nodePacked 53 1 false
    [(0x3b0afb5e7b5e7f46, .force 37 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0xc405040184018020, .force 1 2 (.force 41 61 (.force 12 8 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))))]
    [23, 37, 39] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_588008_d1010000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_588008_91210000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_588008_b1010000,
     True.intro⟩

public theorem win_200019_d0000000000200 : Winning 29 0x200019 0xd0000000000200 :=
  nodePacked 53 1 false
    [(0xff0fffdfff9f7006, .force 5 37 (.force 15 10 (.fork 7 6 11))),
    (0x2000008de0, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x400000, .force 37 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_d0000000004000 : Winning 29 0x200019 0xd0000000004000 :=
  nodePacked 53 1 false
    [(0xff0fffdfffdfa006, .force 12 8 (.force 6 9 (.fork 5 7 37))),
    (0x2000001fe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_d0000000008000 : Winning 29 0x200019 0xd0000000008000 :=
  nodePacked 53 1 false
    [(0xff0fffdfffdf6006, .force 12 8 (.force 6 9 (.fork 5 7 37))),
    (0x2000001fe0, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_d0000000800000 : Winning 29 0x200019 0xd0000000800000 :=
  nodePacked 53 1 false
    [(0xff0fff5fff5fe006, .force 12 8 (.force 6 9 (.fork 5 7 37))),
    (0x2000001f60, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [7, 39] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_588008_d1010000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_588008_71010000,
     True.intro⟩

public theorem win_200019_d0000100000000 : Winning 29 0x200019 0xd0000100000000 :=
  nodePacked 53 1 false
    [(0xff0fffdeffdfe006, .force 12 8 (.force 6 9 (.fork 5 7 37))),
    (0x2000001fe0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_d0008000000000 : Winning 29 0x200019 0xd0008000000000 :=
  nodePacked 53 1 false
    [(0xff0fff5fff5fe006, .force 12 8 (.force 6 9 (.fork 5 7 37))),
    (0x2000001f60, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [7, 23] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_588008_b1010000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_588008_71010000,
     True.intro⟩

public theorem win_200019_d0040000000000 : Winning 29 0x200019 0xd0040000000000 :=
  nodePacked 53 1 false
    [(0xff0f7b9eff9f7306, .force 5 37 (.force 7 6 (.fork 15 10 11))),
    (0x460, .force 1 2 (.force 12 8 (.force 61 41 (.force 49 57 (.force 17 33 (.force 25 29 (.fork 51 34 38))))))),
    (0x80, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 15 37))))),
    (0x806100400800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0x8000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_e0000000000200 : Winning 29 0x200019 0xe0000000000200 :=
  nodePacked 52 1 false
    [(0x7f0ff3efff0ffde6, .force 20 36 (.force 63 42 (.fork 23 22 43))),
    (0xc1000900000, .force 1 2 (.force 41 61 (.force 22 60 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x8000000000400000, .force 20 36 (.force 8 12 (.force 60 40 (.force 48 56 (.force 32 16 (.force 33 18 (.force 34 35 (.force 1 2 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_e0000000002000 : Winning 29 0x200019 0xe0000000002000 :=
  nodePacked 52 1 false
    [(0x7f0ff3efff0fdfe6, .force 20 36 (.force 63 42 (.fork 23 22 43))),
    (0x1000500000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15))))),
    (0x80000c0000800000, .force 1 2 (.force 20 36 (.force 60 40 (.fork 41 22 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_e0000000004000 : Winning 29 0x200019 0xe0000000004000 :=
  nodePacked 52 1 false
    [(0x7f0ff3efff0fbfe6, .force 20 36 (.force 63 42 (.fork 23 22 43))),
    (0x80000c1000100000, .force 12 8 (.force 1 2 (.force 6 9 (.force 7 5 (.force 22 37 (.fork 41 60 61)))))),
    (0xc00000, .force 20 36 (.force 40 60 (.force 42 63 (.force 41 43 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_e0000000008000 : Winning 29 0x200019 0xe0000000008000 :=
  nodePacked 52 1 false
    [(0x7f0ff3efff0f7fe6, .force 20 36 (.force 63 42 (.fork 23 22 43))),
    (0x80000c1000100000, .force 1 2 (.force 41 61 (.force 12 8 (.force 6 9 (.force 7 5 (.fork 22 37 60)))))),
    (0xc00000, .force 20 36 (.force 1 2 (.force 61 41 (.force 60 40 (.fork 63 42 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_e0000000040000 : Winning 29 0x200019 0xe0000000040000 :=
  nodePacked 52 1 false
    [(0x7f0ff3efff0bffe6, .force 20 36 (.force 63 42 (.fork 23 22 43))),
    (0x80000c1000d00000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
