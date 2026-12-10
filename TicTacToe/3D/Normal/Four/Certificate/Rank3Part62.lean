module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_1010400000000000 : Winning 30 0x200003 0x1010400000000000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xefe4bff0ffd0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1010800000000000 : Winning 30 0x200003 0x1010800000000000 :=
  nodePacked 48 2 false
    [(0x6bce7bde7bde7bdc, .force 63 42 (.force 53 58 (.force 16 32 (.force 37 5 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1020000040000000 : Winning 30 0x200003 0x1020000040000000 :=
  nodePacked 15 2 false
    [(0x7adc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0xefdfffffbfdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1040000040000000 : Winning 30 0x200003 0x1040000040000000 :=
  nodePacked 15 2 false
    [(0x6d967bde3bde7bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8021842184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [51, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1048000040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1240000040000000,
     True.intro⟩

public theorem win_200003_1040000080000000 : Winning 30 0x200003 0x1040000080000000 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xefb0fff17fd0fff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1040100000000000 : Winning 30 0x200003 0x1040100000000000 :=
  nodePacked 51 2 false
    [(0x6737abbbcdddefec, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8880444022000010, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.fork 39 15 47)))))))]
    [12, 28] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1101000040000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1110000040000000,
     True.intro⟩

public theorem win_200003_1040200000000000 : Winning 30 0x200003 0x1040200000000000 :=
  nodePacked 51 2 false
    [(0x6737dbbb9ddd6eec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 55 59 (.force 38 4 (.fork 41 44 61))))))]
    [15, 30] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1208000040000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1240000040000000,
     True.intro⟩

public theorem win_200003_1040400000000000 : Winning 30 0x200003 0x1040400000000000 :=
  nodePacked 51 2 false
    [(0x6737bbbbddddeeec, .force 63 42 (.force 55 59 (.force 17 34 (.force 38 4 (.fork 25 12 29))))),
    (0x8880000022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x40400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 12 25 (.fork 4 8 55)))))),
    (0x4000000000, .force 3 2 (.force 19 35 (.force 42 63 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1040800000000000 : Winning 30 0x200003 0x1040800000000000 :=
  nodePacked 51 2 false
    [(0x7088a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xefb07771ffd0fff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000014 : Winning 30 0x200003 0x2000000000000014 :=
  nodePacked 5 3 false
    [(0x1bde7bde7b9e3b88, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0xc440, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 48 18 (.fork 32 16 47))))))))))),
    (0xc400840080410000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 15 10 (.fork 48 26 50))))))),
    (0x4000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 50))))))))),
    (0x2100000000, .force 9 13 (.force 10 15 (.force 8 11 (.force 42 63 (.force 25 59 (.force 29 17 (.force 26 58 (.force 31 16 (.force 28 30 (.force 19 22 (.fork 27 23 24))))))))))),
    (0x1000000000000, .force 13 9 (.force 15 10 (.force 63 42 (.force 31 47 (.force 14 12 (.force 26 16 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.force 39 27 (.fork 38 36 50)))))))))))),
    (0x20000000000000, .force 13 9 (.force 15 10 (.force 63 42 (.force 31 47 (.force 14 12 (.force 26 16 (.force 37 48 (.force 49 25 (.force 17 33 (.force 51 34 (.force 39 27 (.fork 38 36 50))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000018 : Winning 30 0x200003 0x2000000000000018 :=
  nodePacked 5 2 false
    [(0x59dc7bdf7bde7bc4, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x4008400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x8400840080010000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x1000000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 63 42 (.force 29 46 (.force 25 17 (.force 31 47 (.force 26 16 (.fork 37 49 53))))))))),
    (0x2000000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 63 42 (.force 29 46 (.force 25 17 (.force 31 47 (.force 26 16 (.fork 37 48 53))))))))),
    (0x220000000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 63 42 (.force 29 46 (.force 25 17 (.force 31 47 (.force 26 16 (.fork 37 48 49)))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_2000020408,
     True.intro⟩

public theorem win_200003_2000000000000024 : Winning 30 0x200003 0x2000000000000024 :=
  nodePacked 17 3 false
    [(0x57f39bbbddd9ce08, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x404022001150, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 42 63 (.force 37 47 (.force 15 26 (.force 7 11 (.force 22 52 (.fork 41 45 60))))))))))),
    (0x800040000000080, .force 49 33 (.force 51 34 (.force 50 48 (.force 25 29 (.force 38 12 (.force 4 55 (.force 26 14 (.force 16 31 (.force 24 27 (.force 28 20 (.fork 19 18 22))))))))))),
    (0x200000002000, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x4000000040000, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))]
    [34, 51, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_2000000000020404,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_20020000000410,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_20040000000410,
     True.intro⟩

public theorem win_200003_2000000000000028 : Winning 30 0x200003 0x2000000000000028 :=
  nodePacked 51 2 false
    [(0x5777fbbbddddee04, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8800040000011d0, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 42 63 (.force 37 47 (.fork 25 13 29))))))),
    (0x20000000, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 53 58 (.force 54 52 (.force 6 22 (.force 57 60 (.force 41 9 (.force 44 35 (.force 36 40 (.fork 37 13 39)))))))))))))))),
    (0x400000000, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 17 29 (.force 49 33 (.force 48 50 (.force 32 16 (.force 53 58 (.force 54 52 (.force 6 22 (.force 57 60 (.force 41 9 (.force 44 35 (.force 36 40 (.fork 37 13 39)))))))))))))))),
    (0x40000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.force 54 52 (.force 6 22 (.force 57 60 (.force 41 9 (.force 44 35 (.force 36 40 (.fork 37 13 39)))))))))))))))),
    (0x8000000000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 12 38 (.force 24 36 (.force 26 27 (.fork 16 31 32))))))))]
    [17, 25] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_2000000000020028,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_2000002000020008,
     True.intro⟩

public theorem win_200003_2000000000000030 : Winning 30 0x200003 0x2000000000000030 :=
  nodePacked 17 2 false
    [(0x4, .force 29 25 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 42 63 (.force 37 47 (.force 41 45 (.force 60 22 (.fork 40 20 43))))))))))),
    (0x80008, .force 25 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 63 (.fork 37 13 47))))))),
    (0xddd4fff1ffd0ff00, .force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35))))),
    (0x223000200010000, .force 25 29 (.force 3 2 (.force 51 34 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 19 28 35))))))),
    (0x40000, .force 29 25 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 2 (.force 42 63 (.force 37 47 (.force 41 45 (.force 60 22 (.fork 40 20 43))))))))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 25 29 (.force 26 31 (.force 63 42 (.force 23 43 (.fork 22 20 30))))))))),
    (0x8000800000000, .force 25 29 (.force 49 33 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_10000000100410,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_1000100410,
     True.intro⟩

public theorem win_200003_2000000000000050 : Winning 30 0x200003 0x2000000000000050 :=
  nodePacked 5 2 false
    [(0x9dc7bde7bde7b8c, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4008400, .force 13 9 (.force 42 63 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 32 16 47)))))))),
    (0xd400840080010000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x1002100000000, .force 9 13 (.force 3 2 (.force 10 15 (.force 8 11 (.force 42 63 (.force 25 59 (.force 41 57 (.force 60 22 (.fork 40 20 43))))))))),
    (0x222000000000000, .force 13 9 (.force 3 2 (.force 15 10 (.force 14 12 (.force 63 42 (.force 23 43 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000060 : Winning 30 0x200003 0x2000000000000060 :=
  nodePacked 4 2 false
    [(0x5f77bbbfddddee8c, .force 12 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x2000100, .force 2 3 (.force 38 55 (.force 42 63 (.force 34 46 (.force 50 18 (.force 26 14 (.force 58 10 (.fork 62 22 54)))))))),
    (0x20021000, .force 3 2 (.force 55 38 (.force 63 42 (.force 23 43 (.force 39 7 (.force 51 59 (.force 27 15 (.fork 19 31 35)))))))),
    (0x40000000000, .force 38 55 (.force 12 8 (.force 25 51 (.force 29 17 (.force 3 2 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44)))))))))),
    (0x8000400000000000, .force 12 8 (.force 2 3 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 18 (.force 26 14 (.force 16 31 (.fork 48 32 49))))))))),
    (0x88000000000000, .force 12 8 (.force 3 2 (.force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44)))))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200013_80020000000220,
     True.intro⟩

public theorem win_200003_2000000000000090 : Winning 30 0x200003 0x2000000000000090 :=
  nodePacked 5 2 false
    [(0x5ddc7bdf7bde7b4c, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x8000840000000400, .force 13 9 (.force 3 2 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))),
    (0x1002084018000, .force 9 13 (.force 3 2 (.force 12 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 41 57 (.force 23 43 (.fork 22 20 60))))))))),
    (0x2000000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 63 42 (.force 29 46 (.force 25 17 (.force 31 47 (.force 26 16 (.fork 37 48 53))))))))),
    (0x220000000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 63 42 (.force 29 46 (.force 25 17 (.force 31 47 (.force 26 16 (.fork 37 48 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000000000000a0 : Winning 30 0x200003 0x20000000000000a0 :=
  nodePacked 4 2 false
    [(0x5777bbbbddddee4c, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0x2001100, .force 2 3 (.force 38 55 (.force 42 63 (.force 46 34 (.force 62 22 (.force 14 30 (.force 26 50 (.fork 10 6 58)))))))),
    (0x8808440420020000, .force 12 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))),
    (0x80004000000000, .force 12 8 (.force 3 2 (.force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000104 : Winning 30 0x200003 0x2000000000000104 :=
  nodePacked 17 3 false
    [(0x57739bbbddd9cee8, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880000000000010, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 51 34 (.force 12 38 (.fork 15 10 14))))))),
    (0x604022043000, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53)))))))),
    (0x4000400000000, .force 49 33 (.force 25 29 (.force 42 63 (.force 13 37 (.force 9 5 (.force 41 57 (.force 40 43 (.force 60 20 (.force 3 22 (.force 12 6 (.force 38 51 (.fork 44 28 35)))))))))))),
    (0x40000000000, .force 49 33 (.force 51 34 (.force 50 48 (.force 25 29 (.force 38 12 (.force 4 55 (.force 26 14 (.force 16 31 (.force 24 27 (.force 28 20 (.fork 19 18 22))))))))))),
    (0x8000000000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 12 6 (.force 44 28 (.force 36 32 (.force 24 48 (.force 26 27 (.force 31 16 (.force 11 56 (.fork 15 7 14)))))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000110 : Winning 30 0x200003 0x2000000000000110 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xdff4fff0ffd0fee0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000120 : Winning 30 0x200003 0x2000000000000120 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xdff4fff0ffd0fed0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 59 55 (.force 3 2 (.force 43 23 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000210 : Winning 30 0x200003 0x2000000000000210 :=
  nodePacked 48 2 false
    [(0x5bdefbde7bde7dcc, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8420042084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 18 33 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000220 : Winning 30 0x200003 0x2000000000000220 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xdff4fff0ffd0fdd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000404 : Winning 30 0x200003 0x2000000000000404 :=
  nodePacked 25 3 false
    [(0x777fbbbddddaaa8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x10, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 51 34 (.force 63 42 (.force 55 59 (.force 38 12 (.force 35 44 (.force 3 19 (.force 23 43 (.fork 22 20 60))))))))))))),
    (0x5000000000000100, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x1000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 35 44 (.force 3 19 (.force 23 43 (.fork 22 20 60))))))))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 40 43 (.force 60 20 (.fork 3 6 22)))))))))))),
    (0x4400000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 42 63 (.force 8 59 (.force 12 4 (.force 40 43 (.force 60 20 (.fork 3 6 22))))))))))),
    (0x800040000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 51 34 (.force 50 48 (.force 38 12 (.force 4 55 (.force 26 14 (.force 6 7 (.force 16 31 (.force 22 54 (.fork 19 18 28))))))))))))),
    (0x88000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 12 6 (.force 14 15 (.fork 8 4 59)))))))))))),
    (0x8000000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 51 34 (.force 12 38 (.force 8 4 (.force 14 15 (.force 42 59 (.force 40 43 (.force 60 20 (.fork 3 6 22)))))))))))))]
    [6, 14, 17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_a0000000000402,
     True.intro⟩

public theorem win_200003_2000000000000408 : Winning 30 0x200003 0x2000000000000408 :=
  nodePacked 25 2 false
    [(0x777f3bbdd5deae4, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x880004000000110, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 63 (.fork 37 13 47))))))),
    (0x1000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 51 34 (.force 48 50 (.force 32 16 (.force 63 42 (.force 59 55 (.force 58 53 (.fork 57 41 56))))))))))),
    (0xd000080000800000, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 12 38 (.force 24 36 (.force 26 27 (.fork 37 13 15))))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.fork 37 13 47))))))))),
    (0x400000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 29 (.force 49 33 (.force 48 50 (.force 32 16 (.fork 37 13 47))))))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 51 34 (.force 48 50 (.force 38 12 (.force 4 55 (.force 5 9 (.force 6 7 (.force 22 54 (.force 23 20 (.force 19 28 (.fork 16 18 32)))))))))))))]
    [17, 51] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80002000000402,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80022000000400,
     True.intro⟩

public theorem win_200003_2000000000000410 : Winning 30 0x200003 0x2000000000000410 :=
  nodePacked 48 2 false
    [(0x5bdefbde7bde7bcc, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8420042084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 18 33 (.force 53 58 (.force 26 30 (.fork 37 5 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000420 : Winning 30 0x200003 0x2000000000000420 :=
  nodePacked 51 2 false
    [(0xf77bbbbfdddeacc, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xd080444002001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000440 : Winning 30 0x200003 0x2000000000000440 :=
  nodePacked 25 2 false
    [(0x5b77bbbfd9ddaaa8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8480444004001110, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x20004000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 34 17 (.force 50 18 (.force 48 49 (.force 16 32 (.force 24 36 (.fork 26 27 31))))))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22)))))))))]
    [2, 17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_90000000000402,
     True.intro⟩

public theorem win_200003_2000000000000480 : Winning 30 0x200003 0x2000000000000480 :=
  nodePacked 51 2 false
    [(0xf77bbbbfdddea6c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xd080444002001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000500 : Winning 30 0x200003 0x2000000000000500 :=
  nodePacked 25 2 false
    [(0x57779bbbddddc0ec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x8200420022000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 19 28 (.force 31 27 (.force 15 47 (.force 11 7 (.fork 26 16 56))))))))))]
    [9, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80000000800480,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80008000800400,
     True.intro⟩

public theorem win_200003_2000000000000600 : Winning 30 0x200003 0x2000000000000600 :=
  nodePacked 25 2 false
    [(0x5b77bbbfd9dde0ec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8480444004001010, .force 3 2 (.force 17 29 (.force 33 49 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000020020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 19 28 (.force 31 27 (.force 15 47 (.force 11 7 (.fork 26 16 56))))))))))]
    [8, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80000000800480,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80008000000480,
     True.intro⟩

public theorem win_200003_2000000000000810 : Winning 30 0x200003 0x2000000000000810 :=
  nodePacked 48 2 false
    [(0x5bde7bde7bde77cc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000820 : Winning 30 0x200003 0x2000000000000820 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xdff4fff0ffd0f7d0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000c00 : Winning 30 0x200003 0x2000000000000c00 :=
  nodePacked 25 2 false
    [(0x5b77bbbfd9dde0ec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8480444004001010, .force 3 2 (.force 17 29 (.force 33 49 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x20020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 38 12 (.fork 55 4 59)))))))),
    (0x8000000000000, .force 29 17 (.force 3 2 (.force 63 42 (.force 12 46 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 9 6 57))))))))]
    [8, 9] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80008000800400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80008000000480,
     True.intro⟩

public theorem win_200003_2000000000001010 : Winning 30 0x200003 0x2000000000001010 :=
  nodePacked 15 2 false
    [(0x5fde7bde7bde6bcc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x21002104010420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8000840080000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000001020 : Winning 30 0x200003 0x2000000000001020 :=
  nodePacked 17 2 false
    [(0x4, .force 25 29 (.force 49 33 (.force 51 34 (.force 63 42 (.force 55 59 (.force 50 48 (.force 38 4 (.force 26 14 (.force 31 16 (.force 15 47 (.fork 27 24 39))))))))))),
    (0x80008, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 63 (.force 37 47 (.fork 25 13 29))))))),
    (0xdff0fff0ffd0efd0, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x10000, .force 25 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 63 42 (.force 23 43 (.fork 22 20 28))))))),
    (0x7000300040000, .force 25 29 (.force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 51 34 35))))))),
    (0x8000c00000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 18 16 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000001400 : Winning 30 0x200003 0x2000000000001400 :=
  nodePacked 48 2 false
    [(0x5bde7bde7bde6bdc, .force 16 32 (.force 26 31 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 53 58 (.force 26 30 (.fork 37 5 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000002004 : Winning 30 0x200003 0x2000000000002004 :=
  nodePacked 48 3 false
    [(0xfde5bdedbde5bd8, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0x5000000000000400, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x20800000000000, .force 16 32 (.force 26 31 (.force 42 63 (.force 15 37 (.fork 10 5 58)))))]
    [5, 15, 16, 26, 29, 32, 37, 42, 45, 63] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_90000000100100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_1090000000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_90000000000102,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_90020000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_90000000000104,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_90000000400100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_90040000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d0000000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_8090000000000100,
     True.intro⟩

public theorem win_200003_2000000000002010 : Winning 30 0x200003 0x2000000000002010 :=
  nodePacked 48 2 false
    [(0x5bde5bde5bde5fcc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 33 18 45))))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000000010000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d0000000010000,
     True.intro⟩

public theorem win_200003_2000000000002020 : Winning 30 0x200003 0x2000000000002020 :=
  nodePacked 29 2 false
    [(0x5f77bbbfddddcecc, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080444000001110, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000002400 : Winning 30 0x200003 0x2000000000002400 :=
  nodePacked 29 2 false
    [(0x5b77bbbfd9ddcaec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8480444004001110, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000004004 : Winning 30 0x200003 0x2000000000004004 :=
  nodePacked 25 3 false
    [(0x773fbbbd9ddaaa8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x10, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 51 34 (.force 63 42 (.force 55 59 (.force 38 12 (.force 35 44 (.force 3 19 (.force 23 43 (.fork 22 20 60))))))))))))),
    (0x5000000004000100, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x1000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 35 44 (.force 3 19 (.force 23 43 (.fork 22 20 60))))))))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 13 37 (.force 5 9 (.force 10 15 (.force 26 58 (.force 24 27 (.fork 48 36 50)))))))))))),
    (0x400000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 10 15 (.force 26 58 (.force 24 27 (.fork 48 36 50)))))))))))),
    (0xc004000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 10 15 (.force 42 63 (.force 59 8 (.force 26 58 (.force 31 16 (.force 27 24 (.force 23 19 (.force 20 22 (.force 43 11 (.fork 40 41 60)))))))))))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 51 34 (.force 38 12 (.force 4 55 (.force 15 10 (.force 6 7 (.force 22 54 (.force 23 20 (.force 19 28 (.fork 27 31 39))))))))))))),
    (0x80000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 51 34 (.force 12 38 (.force 8 4 (.force 10 15 (.fork 42 59 63))))))))),
    (0x800000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 51 34 (.force 12 38 (.force 8 4 (.force 10 15 (.force 42 63 (.force 26 58 (.force 24 27 (.fork 48 36 50)))))))))))),
    (0x8000000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 51 34 (.force 12 38 (.force 8 4 (.force 10 15 (.force 42 59 (.force 26 58 (.force 24 27 (.fork 48 36 50))))))))))))]
    [6, 10, 17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_70000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_60000000000402,
     True.intro⟩

public theorem win_200003_2000000000004008 : Winning 30 0x200003 0x2000000000004008 :=
  nodePacked 51 2 false
    [(0x5777fbbbddddaee4, .force 63 42 (.force 55 59 (.force 17 34 (.force 38 4 (.fork 25 12 29))))),
    (0x880000022001110, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26)))))))),
    (0x400000000, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 17 29 (.force 49 33 (.force 48 50 (.force 53 58 (.fork 37 5 13))))))))),
    (0x4000000000, .force 17 34 (.force 49 33 (.force 25 29 (.force 13 37 (.force 5 9 (.force 10 15 (.force 42 63 (.force 48 50 (.force 26 58 (.fork 16 31 32)))))))))),
    (0x8000040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 13 37 (.force 5 9 (.force 15 10 (.force 27 39 (.force 26 24 (.fork 16 31 32))))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_2004000000000028,
     True.intro⟩

public theorem win_200003_2000000000004010 : Winning 30 0x200003 0x2000000000004010 :=
  nodePacked 48 2 false
    [(0x5bde7bde7bde3fcc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 33 18 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000004020 : Winning 30 0x200003 0x2000000000004020 :=
  nodePacked 51 2 false
    [(0x57779bbbdddd8fcc, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8880644022003010, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 55 59 (.force 27 31 (.fork 39 7 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000004040 : Winning 30 0x200003 0x2000000000004040 :=
  nodePacked 25 2 false
    [(0x1f77bbbf9dddaaa8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc080444040001110, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x20000400, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 34 17 (.force 50 18 (.force 48 49 (.force 16 32 (.force 24 36 (.fork 26 27 31))))))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22)))))))))]
    [2, 17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_70000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_50000000000402,
     True.intro⟩

public theorem win_200003_2000000000004080 : Winning 30 0x200003 0x2000000000004080 :=
  nodePacked 51 2 false
    [(0x3000b000d044c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xdff4fff0ffd0bb30, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000004100 : Winning 30 0x200003 0x2000000000004100 :=
  nodePacked 51 2 false
    [(0x3000b000d044c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xdff4fff0ffd0bab0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 59 55 (.force 3 2 (.force 43 23 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000004200 : Winning 30 0x200003 0x2000000000004200 :=
  nodePacked 51 2 false
    [(0x5777fbbbddddacec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 55 59 (.fork 39 7 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000004400 : Winning 30 0x200003 0x2000000000004400 :=
  nodePacked 25 2 false
    [(0x57779bbbdddd0ba8, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000009010, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x40, .force 2 3 (.force 17 29 (.force 49 33 (.force 63 42 (.force 51 34 (.force 55 59 (.fork 38 4 12))))))),
    (0x200020022000, .force 42 63 (.force 8 59 (.force 12 4 (.force 3 2 (.force 6 9 (.force 51 38 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))))),
    (0x8000400000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0000000000400,
     True.intro⟩

public theorem win_200003_2000000000004800 : Winning 30 0x200003 0x2000000000004800 :=
  nodePacked 51 2 false
    [(0x3000b000d044c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xdff4fff0ffd0b3b0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 55 59 (.fork 39 7 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000005000 : Winning 30 0x200003 0x2000000000005000 :=
  nodePacked 15 2 false
    [(0x5fde7bce7ade2bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x21003105010020, .force 63 42 (.force 47 31 (.force 3 2 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x400, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 11 56 (.fork 3 2 7))))))))))),
    (0x8000840080000000, .force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000006000 : Winning 30 0x200003 0x2000000000006000 :=
  nodePacked 12 2 false
    [(0x5f779bbfdddd8eec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x80000000000110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 38 54 (.fork 25 17 51)))))))),
    (0x8008440002020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))),
    (0x4000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000000800880,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80008000000880,
     True.intro⟩

public theorem win_200003_2000000000008010 : Winning 30 0x200003 0x2000000000008010 :=
  nodePacked 17 2 false
    [(0x400000004, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 42 63 (.force 8 59 (.force 40 43 (.force 60 20 (.force 11 10 (.fork 56 24 26))))))))))),
    (0x80008, .force 25 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 63 (.fork 37 13 47))))))),
    (0xdff0fff0ffd07fe0, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x8000800010000, .force 29 25 (.force 33 49 (.force 3 2 (.force 48 18 (.force 63 42 (.force 53 58 (.force 12 46 (.force 9 6 (.fork 5 13 37))))))))),
    (0x7000300040000, .force 25 29 (.force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 51 34 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000008400 : Winning 30 0x200003 0x2000000000008400 :=
  nodePacked 51 2 false
    [(0x3000b000d404c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xdff4fff0ffd03bb0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000000000c000 : Winning 30 0x200003 0x200000000000c000 :=
  nodePacked 12 2 false
    [(0x5777bbbbfddd2eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x80000000000110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 38 54 (.fork 25 17 51)))))))),
    (0x8808440402020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))),
    (0x4000000000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 33 (.fork 13 5 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000010010 : Winning 30 0x200003 0x2000000000010010 :=
  nodePacked 5 2 false
    [(0xddd0fdd0f9dc50cc, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 15 10 (.fork 48 26 50))))))),
    (0xd000f02022300, .force 37 53 (.force 3 2 (.force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 7 11 52))))))),
    (0x2004008c00, .force 3 2 (.force 9 13 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))))),
    (0x20000000000, .force 53 37 (.force 9 13 (.force 3 2 (.force 12 6 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49))))))))),
    (0x222000000000000, .force 13 9 (.force 3 2 (.force 15 10 (.force 63 42 (.force 23 43 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000010020 : Winning 30 0x200003 0x2000000000010020 :=
  nodePacked 51 2 false
    [(0x5777dbbbdddccfcc, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0x204422023010, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59))))))),
    (0x8880040000000000, .force 3 2 (.force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000010040 : Winning 30 0x200003 0x2000000000010040 :=
  nodePacked 51 2 false
    [(0x5777fbbbdddcee0c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x88800440000011b0, .force 3 2 (.force 19 35 (.force 17 34 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x422020000, .force 63 42 (.force 59 55 (.force 3 2 (.force 43 23 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000010080 : Winning 30 0x200003 0x2000000000010080 :=
  nodePacked 25 2 false
    [(0x5777dbbbdddccf6c, .force 17 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0x8800044000001010, .force 3 2 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x200020022000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))))),
    (0x88000400000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000010100 : Winning 30 0x200003 0x2000000000010100 :=
  nodePacked 17 2 false
    [(0x5777dbbbdddcceec, .force 25 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0x8004400001010, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))))),
    (0x200022002000, .force 49 33 (.force 3 2 (.force 51 34 (.force 63 42 (.force 59 55 (.force 35 19 (.force 43 23 (.force 27 11 (.fork 39 15 47))))))))),
    (0x8880040000000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 3 2 (.force 12 6 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000010200 : Winning 30 0x200003 0x2000000000010200 :=
  nodePacked 51 2 false
    [(0x5777fbbbdddcecec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x4422021110, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59))))))),
    (0x8880040000000000, .force 3 2 (.force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000010400 : Winning 30 0x200003 0x2000000000010400 :=
  nodePacked 51 2 false
    [(0x5377fbbbd9dceaec, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0x8c80044004001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x422020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000010800 : Winning 30 0x200003 0x2000000000010800 :=
  nodePacked 51 2 false
    [(0x5777dbbbdddcc7ec, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0x204422023010, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59))))))),
    (0x8880040000000000, .force 17 34 (.force 49 33 (.force 25 29 (.force 13 37 (.force 9 5 (.force 3 2 (.fork 12 6 38)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
