module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_204404004_201000000040048 : Winning 28 0x204404004 0x201000000040048 :=
  nodePacked 12 0 false
    [(0xe400440400000001, .force 13 15 (.force 38 50 (.force 25 51 (.force 49 37 (.force 17 1 (.force 19 28 (.force 21 29 (.force 23 20 (.fork 27 24 31))))))))),
    (0x19b01bb95b9a0fb2, .force 15 13 (.force 38 50 (.force 42 62 (.force 46 34 (.force 63 29 (.force 31 47 (.fork 21 0 16))))))),
    (0xa000a020a000, .force 38 50 (.force 42 62 (.force 34 46 (.force 35 32 (.force 44 41 (.force 28 60 (.fork 25 19 51))))))),
    (0xa004000010000, .force 15 13 (.force 42 62 (.force 10 58 (.force 0 5 (.force 63 21 (.force 46 29 (.force 47 31 (.force 37 32 (.fork 45 41 44))))))))),
    (0x44000000000000, .force 62 42 (.force 46 30 (.force 63 29 (.force 60 61 (.force 28 44 (.force 25 19 (.force 27 24 (.force 51 38 (.fork 15 13 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204404004_801000000040048 : Winning 28 0x204404004 0x801000000040048 :=
  nodePacked 12 0 false
    [(0x4440440400000001, .force 13 15 (.force 38 50 (.force 25 51 (.force 49 37 (.force 17 1 (.force 19 28 (.force 21 29 (.force 23 20 (.fork 27 24 31))))))))),
    (0x13b01bb95b9a0fb2, .force 15 13 (.force 38 50 (.force 42 62 (.force 46 34 (.force 63 29 (.force 31 47 (.fork 21 0 16))))))),
    (0x2a000a000a000, .force 42 62 (.force 38 50 (.force 51 25 (.force 34 46 (.force 0 17 (.force 21 63 (.fork 4 8 55))))))),
    (0x8000000010000, .force 15 13 (.force 42 62 (.force 10 58 (.force 0 5 (.force 63 21 (.force 46 29 (.fork 38 34 50))))))),
    (0x4000000200000, .force 62 42 (.force 46 30 (.force 63 29 (.force 60 61 (.force 28 44 (.force 25 19 (.force 27 24 (.force 51 38 (.fork 15 13 39))))))))),
    (0x4000000000, .force 13 15 (.force 62 42 (.force 46 30 (.force 29 63 (.force 45 61 (.force 37 41 (.force 25 49 (.force 28 19 (.fork 44 47 60))))))))),
    (0xa000000000000000, .force 15 13 (.force 38 50 (.force 42 62 (.force 34 46 (.force 51 25 (.force 0 17 (.fork 10 5 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20440c000_2000000022022 : Winning 28 0x20440c000 0x2000000022022 :=
  nodePacked 9 0 false
    [(0xfffcffddb9b91dd5, .force 18 30 (.fork 48 3 37)),
    (0x1000000000008, .force 18 30 (.force 50 38 (.force 2 34 (.force 42 62 (.fork 10 6 58))))),
    (0x42040000, .force 37 48 (.force 7 52 (.force 3 11 (.fork 41 45 60))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20440c200_2002000022022,
     True.intro⟩

public theorem win_20440c000_2000000022202 : Winning 28 0x20440c000 0x2000000022202 :=
  nodePacked 5 0 false
    [(0xfffcffddb9b91dd5, .force 18 30 (.fork 48 3 37)),
    (0x2000008, .force 37 48 (.force 30 18 (.fork 45 41 60))),
    (0x1000040040000, .force 10 0 (.force 42 58 (.fork 2 6 62)))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20440c020_2002000022202,
     True.intro⟩

public theorem win_20440c000_2002000022002 : Winning 28 0x20440c000 0x2002000022002 :=
  nodePacked 25 0 false
    [(0xfff1ff1df0bd0ddd, .force 27 24 (.force 38 50 (.fork 51 12 39))),
    (0xc009001000, .force 18 30 (.force 3 48 (.force 11 7 (.fork 41 56 60)))),
    (0xc000000000000, .force 24 27 (.force 28 19 (.force 16 20 (.force 30 18 (.fork 31 21 29)))))]
    [5, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20640c000_2002000022022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20640c000_2002000022202,
     True.intro⟩

public theorem win_204680000_d90000000 : Winning 28 0x204680000 0xd90000000 :=
  nodePacked 17 0 false
    [(0xfffffff00b90ffff, .fork 18 16 30),
    (0x20010000, .force 30 18 (.force 1 49 (.force 41 61 (.force 60 3 (.fork 45 15 37))))),
    (0x40040000, .force 29 25 (.force 1 49 (.force 41 61 (.force 3 60 (.force 11 56 (.force 15 7 (.fork 37 45 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_1000000040248 : Winning 28 0x204680000 0x1000000040248 :=
  nodePacked 12 0 false
    [(0xfffefffd7302edb7, .force 23 20 (.fork 31 16 27)),
    (0x88910000, .force 25 28 (.force 29 17 (.force 38 51 (.force 4 55 (.force 0 8 (.fork 63 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_1000000040888 : Winning 28 0x204680000 0x1000000040888 :=
  nodePacked 15 0 false
    [(0xfffefffd73027777, .force 23 20 (.fork 31 16 27)),
    (0x8910000, .force 25 28 (.force 17 29 (.force 49 1 (.force 13 37 (.force 12 14 (.force 51 38 (.force 0 34 (.force 8 4 (.fork 42 59 63))))))))),
    (0x80000000, .force 25 28 (.force 27 24 (.force 29 17 (.force 51 39 (.force 12 38 (.force 13 14 (.force 37 49 (.fork 45 41 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_1000000041048 : Winning 28 0x204680000 0x1000000041048 :=
  nodePacked 9 0 false
    [(0xfffeffed7202edb7, .force 23 20 (.fork 31 16 27)),
    (0x88910000, .force 25 28 (.force 41 57 (.force 1 61 (.fork 17 29 49))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204680200_1000001041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204680200_1001000041048,
     True.intro⟩

public theorem win_204680000_1000000041208 : Winning 28 0x204680000 0x1000000041208 :=
  nodePacked 6 0 false
    [(0xfffeffed7202edb7, .force 23 20 (.fork 31 16 27)),
    (0x88010000, .force 38 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36))))),
    (0x900000, .force 25 28 (.force 17 29 (.force 38 54 (.force 4 55 (.force 49 1 (.force 37 13 (.fork 5 7 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204680040_1000001041208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204680040_1001000041208,
     True.intro⟩

public theorem win_204680000_1000000048088 : Winning 28 0x204680000 0x1000000048088 :=
  nodePacked 11 0 false
    [(0xfffefffd73027777, .force 23 20 (.fork 31 16 27)),
    (0x88910000, .force 25 28 (.force 41 56 (.force 1 61 (.fork 17 29 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_1000000048808 : Winning 28 0x204680000 0x1000000048808 :=
  nodePacked 7 0 false
    [(0xfffefffd73027777, .force 23 20 (.fork 31 16 27)),
    (0x88910000, .force 25 28 (.force 37 52 (.force 49 13 (.fork 17 1 29))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_1000000840208 : Winning 28 0x204680000 0x1000000840208 :=
  nodePacked 63 0 false
    [(0x4000080000001, .force 25 28 (.force 27 24 (.force 29 17 (.force 12 46 (.force 51 38 (.force 15 39 (.force 13 14 (.force 37 49 (.fork 45 41 61))))))))),
    (0x7110060040000006, .force 25 28 (.force 31 16 (.force 29 17 (.force 15 47 (.force 12 46 (.force 38 51 (.fork 14 13 50))))))),
    (0xee0e9fd0911edb0, .force 25 28 (.force 17 29 (.force 1 49 (.force 61 41 (.force 62 60 (.fork 42 0 2)))))),
    (0xa100032020000, .force 31 16 (.force 47 15 (.force 42 0 (.force 32 37 (.force 34 35 (.force 38 46 (.force 2 62 (.force 10 58 (.fork 6 14 54)))))))))]
    [6, 12] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_206411000_421000001040008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_206411000_8021000001040008,
     True.intro⟩

public theorem win_204680000_1000001041008 : Winning 28 0x204680000 0x1000001041008 :=
  nodePacked 36 0 false
    [(0xfffeffed6202edb7, .force 23 20 (.fork 31 16 27)),
    (0x90010000, .force 20 23 (.force 52 4 (.force 37 7 (.force 5 53 (.force 39 38 (.force 41 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))))))),
    (0x8800000, .force 25 28 (.force 17 29 (.force 49 1 (.force 37 13 (.force 5 53 (.force 38 39 (.force 4 55 (.fork 7 6 52))))))))]
    [6, 9, 20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1204680000_1000001041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1204680000_1000001041208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1204680000_1000001141008,
     True.intro⟩

public theorem win_204680000_1000080040018 : Winning 28 0x204680000 0x1000080040018 :=
  nodePacked 37 0 false
    [(0xfffcffdd0991dfe5, .force 25 28 (.force 49 13 (.fork 17 1 29))),
    (0x2000000022002, .force 25 28 (.force 27 24 (.force 41 45 (.force 11 56 (.force 9 57 (.force 8 10 (.fork 59 42 43))))))),
    (0x72000000, .force 53 5 (.force 41 45 (.force 56 11 (.force 61 1 (.force 57 49 (.force 58 59 (.force 42 10 (.force 32 47 (.force 35 34 (.force 44 38 (.fork 40 36 43)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_1000080040208 : Winning 28 0x204680000 0x1000080040208 :=
  nodePacked 38 0 false
    [(0xff0eff8d7b03dd05, .force 6 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36))))),
    (0x700030009020a2, .force 50 14 (.force 4 55 (.force 25 28 (.force 29 17 (.force 12 51 (.force 0 8 (.fork 63 42 46))))))),
    (0x80000000000010, .force 50 14 (.force 23 20 (.force 25 28 (.force 54 6 (.force 12 51 (.force 62 58 (.force 29 17 (.force 63 46 (.fork 42 0 2)))))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2002600402_2010000108021,
     True.intro⟩

public theorem win_204680000_1000080040408 : Winning 28 0x204680000 0x1000080040408 :=
  nodePacked 37 0 false
    [(0xfffcffdd0991dbf5, .force 25 28 (.force 49 13 (.fork 17 1 29))),
    (0x2000072022002, .force 7 52 (.force 23 20 (.force 55 39 (.force 4 38 (.fork 5 6 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_1000080040808 : Winning 28 0x204680000 0x1000080040808 :=
  nodePacked 7 0 false
    [(0xeeecffdd0991d775, .force 25 28 (.force 37 52 (.force 49 13 (.fork 17 1 29)))),
    (0x1102000072022002, .force 52 37 (.force 23 20 (.force 55 39 (.force 38 4 (.fork 54 6 53))))),
    (0x2000000000, .force 23 20 (.force 25 28 (.force 55 39 (.force 38 4 (.force 6 54 (.force 51 12 (.force 63 59 (.force 0 42 (.fork 17 29 34))))))))),
    (0x10000000000000, .force 23 20 (.force 25 28 (.force 55 39 (.force 4 38 (.force 5 6 (.force 37 53 (.force 49 13 (.fork 17 1 29))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_1000080042008 : Winning 28 0x204680000 0x1000080042008 :=
  nodePacked 41 0 false
    [(0xdffcddfd0991dff5, .force 25 28 (.force 1 61 (.fork 17 29 49))),
    (0x2000052020002, .force 56 11 (.force 23 20 (.force 37 45 (.force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53))))))),
    (0x2000200020000000, .force 56 11 (.force 20 23 (.force 28 25 (.force 24 16 (.force 40 8 (.force 0 60 (.fork 42 43 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_1000080048008 : Winning 28 0x204680000 0x1000080048008 :=
  nodePacked 63 0 false
    [(0x1, .force 25 28 (.force 27 24 (.force 20 23 (.force 29 17 (.force 12 46 (.force 51 38 (.force 59 55 (.force 11 43 (.force 56 41 (.force 58 57 (.fork 42 8 10))))))))))),
    (0x7f76bbb949916666, .force 0 42 (.force 25 28 (.force 29 17 (.force 12 46 (.force 4 8 (.fork 38 51 55)))))),
    (0x32001010, .force 20 23 (.force 0 42 (.force 60 40 (.force 61 62 (.force 41 1 (.force 37 45 (.force 53 5 (.force 57 49 (.force 51 54 (.force 59 55 (.fork 56 11 58))))))))))),
    (0x40000000100, .force 25 28 (.force 23 20 (.force 29 17 (.force 12 46 (.force 38 51 (.force 54 6 (.force 55 4 (.force 52 53 (.fork 7 37 39))))))))),
    (0x88404400020000, .force 25 28 (.force 27 24 (.force 42 0 (.force 59 8 (.force 11 43 (.force 56 41 (.fork 58 10 57)))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_206411000_1101000010040008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_206411000_1011000010040008,
     True.intro⟩

public theorem win_204680000_1001000041008 : Winning 28 0x204680000 0x1001000041008 :=
  nodePacked 24 0 false
    [(0xfffeffede093edb7, .fork 25 27 28),
    (0xa000000, .force 16 31 (.fork 20 23 28)),
    (0x10000000, .force 31 16 (.fork 27 23 25))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_205680000_1001000041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_205680000_1001000041208,
     True.intro⟩

public theorem win_204680000_1001001040008 : Winning 28 0x204680000 0x1001001040008 :=
  nodePacked 12 0 false
    [(0xffeeffed6202efe7, .force 23 20 (.fork 31 16 27)),
    (0x10000008900010, .force 16 31 (.force 25 28 (.force 29 17 (.force 51 38 (.force 63 46 (.force 59 55 (.fork 42 0 8))))))),
    (0x80010000, .force 20 23 (.force 25 28 (.force 29 17 (.force 38 51 (.force 63 46 (.force 0 42 (.fork 4 8 55)))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204681000_1001011040008,
     True.intro⟩

public theorem win_204680000_1004080040008 : Winning 28 0x204680000 0x1004080040008 :=
  nodePacked 41 0 false
    [(0xdffcfdbd0991fff5, .force 25 28 (.force 1 61 (.fork 17 29 49))),
    (0x2002000000020002, .force 56 11 (.force 25 28 (.force 57 9 (.force 59 58 (.force 24 27 (.fork 8 40 42)))))),
    (0x72000000, .force 37 45 (.force 23 20 (.force 7 52 (.force 39 55 (.force 53 5 (.force 61 1 (.force 57 49 (.force 56 11 (.force 58 59 (.force 42 10 (.force 43 40 (.fork 47 32 35))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_1020000840008 : Winning 28 0x204680000 0x1020000840008 :=
  nodePacked 63 0 false
    [(0x1, .force 25 28 (.force 27 24 (.force 29 17 (.force 12 46 (.force 51 38 (.force 15 39 (.fork 31 16 47))))))),
    (0x7f76b0b9c911eee6, .force 25 28 (.force 29 17 (.force 12 46 (.force 0 42 (.force 4 8 (.fork 38 51 55)))))),
    (0x88494400000110, .force 25 28 (.force 17 29 (.force 49 1 (.force 31 16 (.force 37 13 (.force 47 15 (.fork 42 0 32))))))),
    (0x32021000, .force 31 16 (.force 47 15 (.force 42 0 (.force 32 37 (.force 34 35 (.force 38 46 (.force 10 58 (.force 6 54 (.fork 14 2 50))))))))),
    (0x40000000000, .force 31 16 (.force 15 47 (.force 25 28 (.force 29 17 (.force 12 46 (.force 14 13 (.fork 38 50 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_1020080040008 : Winning 28 0x204680000 0x1020080040008 :=
  nodePacked 37 0 false
    [(0xfffcfddd0991dff5, .force 25 28 (.force 49 13 (.fork 17 1 29))),
    (0x2000072022002, .force 20 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_1040080040008 : Winning 28 0x204680000 0x1040080040008 :=
  nodePacked 37 0 false
    [(0xfffcfbdd0991dff5, .force 25 28 (.force 49 13 (.fork 17 1 29))),
    (0x2000072022002, .force 7 52 (.force 23 20 (.force 55 39 (.force 5 53 (.fork 4 6 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_1100080040008 : Winning 28 0x204680000 0x1100080040008 :=
  nodePacked 37 0 false
    [(0xeffcefdd0991cff5, .force 25 28 (.force 49 13 (.fork 17 1 29))),
    (0x1002000072023002, .force 20 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_11000080040008 : Winning 28 0x204680000 0x11000080040008 :=
  nodePacked 56 0 false
    [(0xdeecfdfd09917775, .force 25 28 (.force 41 11 (.force 1 61 (.fork 17 29 49)))),
    (0x2002000000028082, .force 11 41 (.force 25 28 (.force 24 27 (.force 8 40 (.force 42 59 (.fork 10 9 58)))))),
    (0x800, .force 25 28 (.force 24 27 (.force 8 40 (.force 59 42 (.force 57 58 (.force 41 9 (.force 1 61 (.fork 17 29 49)))))))),
    (0x72000000, .force 41 11 (.force 61 1 (.force 37 45 (.force 53 5 (.force 57 49 (.force 58 59 (.force 42 10 (.force 32 47 (.force 35 34 (.force 44 38 (.fork 40 36 43))))))))))),
    (0x20000000000, .force 25 28 (.force 24 27 (.force 8 40 (.force 42 59 (.force 58 10 (.force 0 63 (.force 12 4 (.force 51 38 (.fork 17 29 34)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_41000080040008 : Winning 28 0x204680000 0x41000080040008 :=
  nodePacked 37 0 false
    [(0xffbcffdd0991dff5, .force 25 28 (.force 49 13 (.fork 17 1 29))),
    (0x2000072022002, .force 7 52 (.force 23 20 (.force 55 39 (.force 4 38 (.fork 5 6 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_81000080040008 : Winning 28 0x204680000 0x81000080040008 :=
  nodePacked 37 0 false
    [(0xff7cffdd0991dff5, .force 25 28 (.force 49 13 (.fork 17 1 29))),
    (0x2000000022002, .force 25 28 (.force 27 24 (.force 41 45 (.force 11 56 (.force 9 57 (.force 8 10 (.fork 59 42 43))))))),
    (0x72000000, .force 53 5 (.force 41 45 (.force 56 11 (.force 61 1 (.force 57 49 (.force 58 59 (.force 42 10 (.force 32 47 (.force 35 34 (.force 44 38 (.fork 40 36 43)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_101000000840008 : Winning 28 0x204680000 0x101000000840008 :=
  nodePacked 63 0 false
    [(0x1, .force 25 28 (.force 27 24 (.force 29 17 (.force 12 46 (.force 51 38 (.force 15 39 (.fork 31 16 47))))))),
    (0x60060201c0010006, .force 25 28 (.force 24 27 (.force 29 17 (.force 12 46 (.force 51 38 (.force 59 55 (.fork 42 0 8))))))),
    (0xee0f9fc0910fff0, .force 25 28 (.force 17 29 (.force 42 0 (.force 1 49 (.force 61 41 (.fork 62 2 60)))))),
    (0x8000032020000, .force 31 16 (.force 47 15 (.force 42 0 (.force 32 37 (.force 34 35 (.force 38 46 (.force 50 14 (.force 54 6 (.fork 58 10 62))))))))),
    (0x40000000000, .force 25 28 (.force 31 16 (.force 29 17 (.force 15 47 (.force 12 46 (.force 38 51 (.fork 14 13 50)))))))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_206411000_1000001040888,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_206411000_1000001048088,
     True.intro⟩

public theorem win_204680000_101000080040008 : Winning 28 0x204680000 0x101000080040008 :=
  nodePacked 52 0 false
    [(0xfeecffdd09915775, .force 25 28 (.force 37 7 (.force 49 13 (.fork 17 1 29)))),
    (0x200007202a802, .force 23 20 (.force 7 37 (.force 55 39 (.force 38 4 (.fork 54 6 53))))),
    (0x80, .force 25 28 (.force 20 23 (.force 4 36 (.force 55 38 (.force 53 54 (.force 37 5 (.force 49 13 (.fork 17 1 29)))))))),
    (0x2000000000, .force 20 23 (.force 25 28 (.force 29 17 (.force 4 36 (.force 38 55 (.force 12 51 (.force 63 46 (.fork 0 8 42))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_111000000040008 : Winning 28 0x204680000 0x111000000040008 :=
  nodePacked 60 0 false
    [(0xeeeeffed7302ffe7, .force 23 20 (.fork 31 16 27)),
    (0x1008900010, .force 31 16 (.force 28 25 (.force 29 30 (.force 12 44 (.force 63 46 (.force 62 61 (.fork 42 0 2))))))),
    (0x80010000, .force 25 28 (.force 20 23 (.force 29 17 (.force 0 40 (.force 63 42 (.force 61 62 (.force 41 1 (.fork 45 13 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_401000000840008 : Winning 28 0x204680000 0x401000000840008 :=
  nodePacked 63 0 false
    [(0x111, .force 25 28 (.force 27 24 (.force 29 17 (.force 12 46 (.force 51 38 (.force 15 39 (.fork 31 16 47))))))),
    (0x7b76bbb9c911eee6, .force 0 42 (.force 25 28 (.force 29 17 (.force 12 46 (.force 4 8 (.fork 38 51 55)))))),
    (0x8004010001000, .force 31 16 (.force 15 47 (.force 0 42 (.force 5 10 (.force 37 53 (.force 41 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))))))),
    (0x80040400020000, .force 31 16 (.force 28 25 (.force 29 30 (.force 47 15 (.force 46 12 (.force 45 44 (.force 41 37 (.fork 61 1 13)))))))),
    (0x400022000000, .force 31 16 (.force 47 15 (.force 42 0 (.force 32 37 (.force 35 34 (.force 43 39 (.force 41 40 (.force 38 44 (.force 55 4 (.force 11 56 (.fork 59 27 51)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_401000080040008 : Winning 28 0x204680000 0x401000080040008 :=
  nodePacked 63 0 false
    [(0x111, .force 23 20 (.force 25 28 (.force 29 17 (.force 12 46 (.force 51 38 (.force 55 59 (.force 39 7 (.fork 27 15 24)))))))),
    (0x7b76bbb94991eee6, .force 0 42 (.force 25 28 (.force 29 17 (.force 12 46 (.force 4 8 (.fork 38 51 55)))))),
    (0x88404420021000, .force 20 23 (.force 0 42 (.force 60 40 (.force 61 62 (.force 41 1 (.force 37 45 (.force 53 5 (.force 49 57 (.fork 25 13 28))))))))),
    (0x12000000, .force 20 23 (.force 0 42 (.force 60 40 (.force 61 62 (.force 41 1 (.force 37 45 (.force 53 5 (.force 57 49 (.force 52 7 (.fork 54 51 55)))))))))),
    (0x40000000000, .force 25 28 (.force 23 20 (.force 29 17 (.force 12 46 (.force 38 51 (.force 54 6 (.force 55 4 (.force 52 53 (.fork 7 37 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_421000000040008 : Winning 28 0x204680000 0x421000000040008 :=
  nodePacked 63 0 false
    [(0x7bdefffd7302fff7, .force 23 20 (.fork 31 16 27)),
    (0x88910000, .force 0 42 (.force 25 28 (.force 29 17 (.force 12 46 (.force 38 51 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_1011000000040008 : Winning 28 0x204680000 0x1011000000040008 :=
  nodePacked 56 0 false
    [(0x188910001, .force 25 28 (.force 41 11 (.force 1 61 (.fork 17 29 49)))),
    (0xeeeefffc7302fff6, .force 31 16 (.fork 23 20 27))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_1101000000040008 : Winning 28 0x204680000 0x1101000000040008 :=
  nodePacked 52 0 false
    [(0x10088910001, .force 25 28 (.force 37 7 (.force 49 13 (.fork 17 1 29)))),
    (0xeeeefefd7302fff6, .force 23 20 (.fork 31 16 27))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680000_8401000000040008 : Winning 28 0x204680000 0x8401000000040008 :=
  nodePacked 53 0 false
    [(0x7bdefffd7302fff7, .force 23 20 (.fork 31 16 27)),
    (0x88110000, .force 25 28 (.force 37 5 (.force 49 13 (.fork 17 1 29))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_206410200_1000001041048,
     True.intro⟩

public theorem win_204a08000_1222008000000 : Winning 28 0x204a08000 0x1222008000000 :=
  nodePacked 0 1 false
    [(0x7bfed9ddf35f7bde, .force 10 5 (.fork 42 58 63)),
    (0x8400040000000420, .force 16 31 (.force 22 20 (.force 18 30 (.force 17 19 (.force 1 49 (.force 2 3 (.fork 34 50 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204a08000_8000222000040000 : Winning 28 0x204a08000 0x8000222000040000 :=
  nodePacked 38 0 false
    [(0x7f67dd1d73127f0f, .force 55 4 (.force 39 7 (.force 27 51 (.fork 31 16 19)))),
    (0x100080004000f0, .force 14 50 (.force 12 13 (.force 25 51 (.force 27 24 (.fork 31 16 19))))),
    (0x88000088090000, .force 22 20 (.force 6 54 (.force 14 50 (.force 12 13 (.force 3 9 (.force 7 11 (.force 5 4 (.fork 10 0 2))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204a08000_8000222000100000 : Winning 28 0x204a08000 0x8000222000100000 :=
  nodePacked 38 0 false
    [(0x7f67dd0d73067f0f, .force 55 4 (.force 39 7 (.force 27 51 (.fork 31 16 19)))),
    (0x900090004000f0, .force 31 16 (.force 27 19 (.force 14 50 (.force 12 13 (.fork 25 24 51))))),
    (0x8000088090000, .force 55 4 (.force 7 39 (.force 3 11 (.force 18 48 (.force 22 30 (.force 6 54 (.force 12 9 (.fork 14 13 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_205200001_1222008000000 : Winning 28 0x205200001 0x1222008000000 :=
  nodePacked 22 1 false
    [(0xfffedddd6206fffe, .force 16 31 (.fork 20 23 28)),
    (0x90990000, .force 30 18 (.force 42 63 (.force 58 10 (.force 62 2 (.force 50 54 (.fork 14 38 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_205600000_1020000140008 : Winning 28 0x205600000 0x1020000140008 :=
  nodePacked 63 0 false
    [(0x1, .force 16 31 (.force 25 27 (.force 29 17 (.force 12 46 (.force 51 38 (.force 59 55 (.force 42 8 (.force 58 10 (.force 57 56 (.force 60 54 (.fork 62 2 61))))))))))),
    (0x7772b0b9d089e7e2, .force 25 27 (.force 17 29 (.force 0 42 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))),
    (0x8800d0400000814, .force 31 16 (.force 25 27 (.force 29 17 (.force 19 28 (.force 15 47 (.force 12 46 (.force 14 13 (.fork 38 50 51)))))))),
    (0xc404000001000, .force 25 27 (.force 19 28 (.force 17 29 (.force 49 1 (.force 31 16 (.force 37 13 (.force 0 42 (.force 5 53 (.fork 15 10 47))))))))),
    (0x20000, .force 16 31 (.force 25 27 (.force 42 0 (.force 59 8 (.force 51 55 (.force 58 10 (.force 57 56 (.force 60 54 (.fork 62 2 61))))))))),
    (0x2a000000, .force 31 16 (.force 47 15 (.force 42 0 (.force 32 37 (.force 34 35 (.force 38 46 (.force 50 14 (.force 54 6 (.fork 58 10 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206011000_1000001060008 : Winning 28 0x206011000 0x1000001060008 :=
  nodePacked 41 0 false
    [(0xeff0dd9db8f80777, .force 37 45 (.force 13 49 (.force 14 15 (.fork 38 50 51)))),
    (0x100c00404000c880, .force 9 57 (.force 21 31 (.force 1 61 (.force 13 5 (.fork 37 45 49))))),
    (0x2202000002000, .force 9 57 (.force 11 56 (.force 8 10 (.force 59 42 (.force 21 31 (.force 4 0 (.fork 38 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206011000_1000001240008 : Winning 28 0x206011000 0x1000001240008 :=
  nodePacked 41 0 false
    [(0x202000004001, .force 9 57 (.force 11 56 (.force 8 10 (.force 38 51 (.force 35 44 (.force 34 32 (.fork 42 46 59))))))),
    (0x7ff20100f8d0aff6, .force 37 45 (.force 38 51 (.force 50 14 (.force 35 44 (.force 32 34 (.force 47 42 (.fork 39 36 43))))))),
    (0x8000dcdd000a0000, .force 9 57 (.force 11 56 (.force 37 45 (.force 13 49 (.force 15 14 (.force 5 1 (.fork 10 0 8))))))),
    (0x4000000000000, .force 37 45 (.force 49 13 (.force 38 51 (.force 35 44 (.force 39 36 (.force 47 43 (.fork 32 34 42)))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1800201009_1164000000010,
     True.intro⟩

public theorem win_206011000_1000021040008 : Winning 28 0x206011000 0x1000021040008 :=
  nodePacked 42 0 false
    [(0x8800000080200111, .force 58 10 (.force 38 51 (.force 50 14 (.force 34 46 (.force 35 32 (.force 44 41 (.force 28 60 (.force 22 19 (.fork 62 2 54))))))))),
    (0x77fefbfd58daeee6, .force 8 59 (.force 0 4 (.fork 21 31 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206011000_1000081040008 : Winning 28 0x206011000 0x1000081040008 :=
  nodePacked 37 0 false
    [(0x7ff07f9d78fa0777, .force 13 49 (.force 14 15 (.fork 38 50 51))),
    (0x800c80400000c880, .force 49 13 (.force 1 17 (.force 41 45 (.force 61 21 (.fork 57 9 53))))),
    (0x2000000002000, .force 38 51 (.force 50 14 (.force 39 36 (.force 41 45 (.force 35 44 (.force 47 43 (.fork 32 34 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206011000_1004001040008 : Winning 28 0x206011000 0x1004001040008 :=
  nodePacked 41 0 false
    [(0xdffcfdbd58d8eff5, .force 21 31 (.force 1 61 (.fork 17 29 49))),
    (0x2002000020020002, .force 9 57 (.force 11 56 (.force 8 10 (.force 45 37 (.force 0 4 (.force 21 31 (.fork 42 59 63))))))),
    (0x80200000, .force 9 57 (.force 11 56 (.force 37 45 (.force 13 49 (.force 15 14 (.force 5 1 (.fork 10 0 8)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206011000_9000001040008 : Winning 28 0x206011000 0x9000001040008 :=
  nodePacked 49 0 false
    [(0xfff4fff558d0eff5, .force 21 31 (.fork 17 1 29)),
    (0x20002, .force 13 37 (.force 31 21 (.force 15 14 (.force 63 47 (.force 29 46 (.force 30 28 (.fork 45 60 61))))))),
    (0xa0000000, .force 1 17 (.force 37 13 (.force 41 45 (.force 61 21 (.fork 57 9 53)))))]
    [19, 21, 35] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1c00201001_174000000010,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1c00201001_1164000000010,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1c00201001_1e4000000010,
     True.intro⟩

public theorem win_206200001_2000441080 : Winning 28 0x206200001 0x2000441080 :=
  nodePacked 52 1 false
    [(0x7fe6bfd00998ef7e, .force 16 31 (.force 17 29 (.force 34 51 (.fork 32 35 48)))),
    (0x1000190010000, .force 24 27 (.force 42 63 (.force 8 59 (.force 56 40 (.force 11 41 (.fork 10 9 58)))))),
    (0x8008400c60020000, .force 16 31 (.force 48 32 (.force 60 56 (.force 20 40 (.fork 24 27 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200001_10002000441000 : Winning 28 0x206200001 0x10002000441000 :=
  nodePacked 7 1 false
    [(0xeee6ffc05898ef7e, .force 16 31 (.force 32 48 (.force 34 35 (.fork 17 29 51)))),
    (0x108001d81030000, .force 42 63 (.force 10 58 (.force 15 5 (.force 11 3 (.fork 8 9 59))))),
    (0x20000000, .force 16 31 (.force 63 42 (.force 32 48 (.force 34 35 (.force 51 17 (.force 55 59 (.force 39 23 (.fork 27 15 24)))))))),
    (0x1001000000000000, .force 17 29 (.force 1 49 (.force 3 2 (.force 11 15 (.fork 41 56 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206202000_222000011000 : Winning 28 0x206202000 0x222000011000 :=
  nodePacked 0 1 false
    [(0xba0080000000b02, .force 27 24 (.force 17 29 (.force 51 34 (.force 15 39 (.force 10 5 (.fork 42 58 63)))))),
    (0x705691ddd1de40dc, .force 42 63 (.force 8 59 (.force 10 58 (.force 9 11 (.fork 5 1 15))))),
    (0x1000000008420, .force 17 29 (.force 1 49 (.force 2 3 (.force 34 51 (.force 50 18 (.force 38 14 (.fork 42 46 63))))))),
    (0x8400008000000, .force 29 17 (.force 42 63 (.force 10 58 (.force 5 15 (.force 9 1 (.fork 8 11 59)))))),
    (0x400040000000000, .force 27 24 (.force 17 29 (.force 1 49 (.force 5 9 (.force 51 34 (.fork 15 10 39))))))]
    [29, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym163 (by decide +kernel) (by decide +kernel) win_6024488000_1000002264008),
     moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206222001_8000222020011000),
     True.intro⟩

public theorem win_206202000_222000021000 : Winning 28 0x206202000 0x222000021000 :=
  nodePacked 28 0 false
    [(0xffffdddd60cccfff, .force 16 31 (.fork 24 20 27)),
    (0x9100000, .force 31 16 (.force 30 29 (.fork 22 18 19))),
    (0x80000000, .force 24 27 (.force 20 16 (.fork 22 19 23)))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216202000_222000031000,
     True.intro⟩

public theorem win_206202000_222000081000 : Winning 28 0x206202000 0x222000081000 :=
  nodePacked 42 0 false
    [(0xf0fdd1ddd1d5c0dd, .force 10 58 (.force 8 59 (.force 9 11 (.force 1 5 (.fork 17 29 49))))),
    (0x702000020000e22, .force 27 24 (.force 31 16 (.force 63 0 (.force 15 47 (.force 51 39 (.fork 59 8 55)))))),
    (0x800080008020100, .force 10 58 (.force 0 63 (.force 5 15 (.force 1 9 (.force 3 2 (.force 48 18 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206202000_222008001000 : Winning 28 0x206202000 0x222008001000 :=
  nodePacked 0 1 false
    [(0xfff6cd805054cffe, .force 16 31 (.force 32 48 (.force 34 35 (.fork 17 29 51)))),
    (0x1105d81890000, .force 17 29 (.force 1 49 (.force 5 9 (.force 10 15 (.fork 42 58 63))))),
    (0x20000, .force 42 63 (.force 10 58 (.force 5 15 (.force 9 1 (.fork 8 11 59))))),
    (0x8000020000000, .force 16 31 (.force 48 32 (.force 18 3 (.force 19 17 (.fork 22 28 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206202000_222010001000 : Winning 28 0x206202000 0x222010001000 :=
  nodePacked 42 0 false
    [(0x8000000000008001, .force 10 58 (.force 8 59 (.force 9 11 (.force 1 5 (.fork 17 29 49))))),
    (0xb00080008000f22, .force 0 63 (.force 16 31 (.force 32 48 (.force 34 35 (.fork 17 29 51))))),
    (0x60ffc1dde1df40dc, .force 10 58 (.force 8 59 (.force 9 11 (.force 5 1 (.fork 0 15 63))))),
    (0x400000000000000, .force 0 63 (.force 16 31 (.force 48 32 (.force 18 3 (.fork 17 19 29)))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_6014420000_7000000022200000,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_6014420000_d000000022200000,
     True.intro⟩

public theorem win_206202000_222080001000 : Winning 28 0x206202000 0x222080001000 :=
  nodePacked 42 0 false
    [(0xf0fdd1dd51ddc0dd, .force 10 58 (.force 8 59 (.force 9 11 (.force 1 5 (.fork 17 29 49))))),
    (0x622, .force 0 63 (.force 8 59 (.force 24 27 (.force 40 56 (.force 20 60 (.force 28 16 (.fork 22 19 23))))))),
    (0xb00080008000900, .force 17 29 (.force 1 49 (.force 5 9 (.force 10 58 (.fork 0 15 63))))),
    (0x2000020020000, .force 10 58 (.force 8 59 (.force 9 11 (.force 5 1 (.fork 0 15 63)))))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_6014420000_1000008022204000,
     True.intro⟩

public theorem win_206202000_200000002100a : Winning 28 0x206202000 0x200000002100a :=
  nodePacked 0 2 false
    [(0x7bdc7bdc79dc4d94, .force 63 42 (.force 16 31 (.force 48 32 (.force 53 58 (.fork 37 5 15))))),
    (0x21802180018020, .force 24 27 (.force 42 63 (.force 8 59 (.force 56 40 (.force 11 41 (.fork 10 9 58)))))),
    (0x8400040000000000, .force 16 31 (.force 24 27 (.force 20 28 (.force 60 40 (.force 48 32 (.force 56 52 (.force 41 11 (.fork 37 15 45))))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206202001_200000002104a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206202001_200000002120a,
     True.intro⟩

public theorem win_206202000_2000000021082 : Winning 28 0x206202000 0x2000000021082 :=
  nodePacked 42 0 false
    [(0xf2fdf0fdf0ddc07d, .force 8 59 (.force 24 27 (.force 56 40 (.force 11 41 (.fork 10 9 58))))),
    (0x9000b0009000b00, .force 0 63 (.force 16 31 (.force 48 32 (.force 10 58 (.fork 15 5 37))))),
    (0x400000000000400, .force 27 24 (.force 31 16 (.force 63 0 (.force 15 47 (.force 51 39 (.fork 59 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206202000_2000000021102 : Winning 28 0x206202000 0x2000000021102 :=
  nodePacked 0 2 false
    [(0x7bdcfbdc79dc4edc, .force 63 42 (.force 16 31 (.force 48 32 (.force 37 15 (.fork 53 5 58))))),
    (0x8420042000008020, .force 16 31 (.force 24 27 (.force 28 20 (.force 48 32 (.force 18 3 (.fork 22 19 30)))))),
    (0x180010000, .force 42 63 (.force 10 58 (.force 15 5 (.force 48 37 (.force 18 3 (.force 22 30 (.force 2 62 (.force 50 34 (.fork 14 6 38))))))))),
    (0x1000000000000, .force 16 31 (.force 24 27 (.force 20 28 (.force 60 40 (.force 63 42 (.force 61 62 (.force 45 29 (.force 30 15 (.fork 22 18 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206202000_2000000021402 : Winning 28 0x206202000 0x2000000021402 :=
  nodePacked 48 0 false
    [(0x80010001, .force 37 15 (.force 5 53 (.force 41 45 (.force 56 11 (.force 60 52 (.fork 3 18 22)))))),
    (0x7bdcfbdc79dc4bdc, .force 16 31 (.force 0 32 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8420042100008020, .force 24 27 (.force 16 31 (.force 28 20 (.force 18 3 (.fork 22 19 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206202000_2000000031002 : Winning 28 0x206202000 0x2000000031002 :=
  nodePacked 42 0 false
    [(0xf2fdf0fdf0d0c0fd, .force 24 27 (.force 10 58 (.force 8 59 (.force 56 40 (.fork 11 9 41))))),
    (0x900030009000900, .force 10 58 (.force 0 63 (.force 15 5 (.force 48 37 (.force 18 3 (.force 22 30 (.force 2 62 (.force 50 34 (.fork 14 6 38))))))))),
    (0x200, .force 0 63 (.force 8 59 (.force 24 27 (.force 56 40 (.force 11 41 (.force 10 58 (.force 15 5 (.force 3 7 (.fork 48 18 37))))))))),
    (0x80000000000, .force 10 58 (.force 8 59 (.force 11 9 (.force 24 27 (.fork 56 40 41))))),
    (0x400000000000000, .force 0 63 (.force 8 59 (.force 24 27 (.force 56 40 (.force 11 41 (.force 10 9 (.force 15 5 (.force 3 7 (.fork 48 18 37)))))))))]
    [10, 18, 19] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_6014420000_10040010000d0000,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_6014420000_10040004000d0000,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_6014420000_10040000000d0004,
     True.intro⟩

public theorem win_206202000_20000000a1002 : Winning 28 0x206202000 0x20000000a1002 :=
  nodePacked 42 0 false
    [(0x80214021a0008021, .force 8 59 (.force 10 58 (.force 11 9 (.force 56 41 (.fork 24 27 40))))),
    (0x7bdcbbdc59d04bdc, .force 10 58 (.force 0 63 (.force 15 5 (.force 48 37 (.fork 16 31 32))))),
    (0x400000000000400, .force 59 8 (.force 0 63 (.force 16 31 (.force 48 32 (.force 3 18 (.force 15 37 (.force 11 7 (.fork 27 24 43)))))))),
    (0x40000, .force 16 31 (.force 10 58 (.force 0 63 (.force 15 5 (.fork 48 32 37)))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_6014420000_10040000000d0004,
     True.intro⟩

end TicTacToe.Qubic
