module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200041_20000000024 : Winning 30 0x200041 0x20000000024 :=
  nodePacked 38 1 false
    [(0x7777b9bbfdddee8a, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x80000000000010, .force 22 54 (.force 20 23 (.force 60 40 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 28 44 (.force 16 24 (.force 32 48 (.force 35 33 (.fork 3 9 19)))))))))))),
    (0x400000000100, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x1000, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.force 60 40 (.force 48 56 (.force 32 16 (.force 42 63 (.fork 37 7 47))))))))),
    (0x40400020000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))),
    (0x8808000002000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000000028 : Winning 30 0x200041 0x20000000028 :=
  nodePacked 22 1 false
    [(0x7737f0bbdd9def86, .force 63 42 (.force 38 54 (.force 55 4 (.force 51 59 (.force 25 12 (.fork 17 29 34)))))),
    (0x888010022021010, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x84400000000, .force 23 20 (.force 42 63 (.force 2 62 (.force 10 14 (.force 26 58 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29))))))))),
    (0x40000000000, .force 23 20 (.force 38 54 (.force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))))),
    (0x8000000000000000, .force 38 54 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000000000400810,
     True.intro⟩

public theorem win_200041_20000000082 : Winning 30 0x200041 0x20000000082 :=
  nodePacked 12 2 false
    [(0x7777f9bbddddee2c, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 23 20 (.fork 3 9 43))))))),
    (0x8888044422020000, .force 8 4 (.force 9 3 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_200000000a0 : Winning 30 0x200041 0x200000000a0 :=
  nodePacked 38 1 false
    [(0x7777f0bbddddef0e, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x888090022021010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40400000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))),
    (0x8000000000000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.fork 3 1 9))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000000102 : Winning 30 0x200041 0x20000000102 :=
  nodePacked 38 2 false
    [(0xff2ffd0fff0ffe0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x80000000000010, .force 42 63 (.force 34 46 (.force 22 54 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x5000b000d000a0, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000000120 : Winning 30 0x200041 0x20000000120 :=
  nodePacked 38 1 false
    [(0x7777f0bbddddee8e, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x888090022021010, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x400000000, .force 22 54 (.force 23 20 (.force 55 4 (.force 7 39 (.force 63 42 (.force 51 59 (.force 25 12 (.force 19 28 (.fork 3 35 43)))))))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9020000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1020040000000010,
     True.intro⟩

public theorem win_200041_20000000202 : Winning 30 0x200041 0x20000000202 :=
  nodePacked 25 2 false
    [(0x7777f9bbddddcc8c, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x880040000000110, .force 17 29 (.force 51 34 (.force 38 12 (.force 22 54 (.force 23 20 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))),
    (0x1000, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.force 23 20 (.force 19 28 (.fork 3 35 43))))))))),
    (0x4400020000, .force 42 63 (.force 8 59 (.force 4 12 (.force 5 7 (.force 15 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))))),
    (0x8000000000000, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.force 38 55 (.force 22 54 (.force 20 23 (.force 28 19 (.fork 60 40 44))))))))),
    (0x8000000000000000, .force 17 29 (.force 51 34 (.force 12 38 (.force 4 8 (.force 5 7 (.force 37 53 (.force 13 49 (.fork 15 10 14))))))))]
    [5, 13, 29] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_281001_1000000010110000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_281001_1000000011100000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_281001_1000000010100100,
     True.intro⟩

public theorem win_200041_20000000220 : Winning 30 0x200041 0x20000000220 :=
  nodePacked 38 1 false
    [(0x7577f0bbddddcd8c, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x888090020021010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8000000400000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51))))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44)))))))]
    [1, 13, 25, 57] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1010000000100010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1010001000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1011000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1110000000000010,
     True.intro⟩

public theorem win_200041_20000000402 : Winning 30 0x200041 0x20000000402 :=
  nodePacked 38 2 false
    [(0xff2ffd0fff0ffb0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x80000000000010, .force 22 54 (.force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 34 46 (.force 51 17 (.force 50 18 (.force 49 48 (.force 12 25 (.force 28 44 (.force 16 24 (.fork 26 14 31))))))))))))),
    (0x5000b000d000a0, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000000420 : Winning 30 0x200041 0x20000000420 :=
  nodePacked 38 1 false
    [(0x7f77b9bbddddea8e, .force 42 63 (.force 34 46 (.force 4 55 (.force 51 17 (.fork 12 8 25))))),
    (0x80000000000110, .force 22 54 (.force 42 63 (.force 2 62 (.force 34 46 (.force 51 17 (.force 12 25 (.fork 3 1 9))))))),
    (0x1000, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.force 60 40 (.force 48 56 (.force 32 16 (.force 42 63 (.fork 37 7 47))))))))),
    (0x440420020000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))),
    (0x8008000002000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000000802 : Winning 30 0x200041 0x20000000802 :=
  nodePacked 26 2 false
    [(0x4c69000400040004, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 4 7 (.force 38 55 (.force 14 50 (.fork 12 8 13)))))))),
    (0x3312f9bbfbdb3308, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 5 7 15)))))),
    (0x800040000080b0, .force 31 16 (.force 42 63 (.force 10 58 (.force 2 14 (.force 22 62 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))),
    (0x4040000004400, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 7 4 (.force 22 52 (.force 20 23 (.force 18 30 (.force 19 17 (.fork 28 24 25)))))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 5 10 (.force 4 7 (.force 38 55 (.force 14 50 (.fork 12 8 13))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000000820 : Winning 30 0x200041 0x20000000820 :=
  nodePacked 38 1 false
    [(0x7e77b9bbd9dde68e, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x88000002020110, .force 22 54 (.force 42 63 (.force 34 46 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x1000, .force 22 54 (.force 23 20 (.force 55 4 (.force 39 7 (.force 63 42 (.force 51 59 (.force 15 27 (.force 43 3 (.fork 47 31 35))))))))),
    (0x8000400420000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51))))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44)))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1048000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1240000000000010,
     True.intro⟩

public theorem win_200041_20000001002 : Winning 30 0x200041 0x20000001002 :=
  nodePacked 38 2 false
    [(0xff0ffd8fff0fcd0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009022b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000001004 : Winning 30 0x200041 0x20000001004 :=
  nodePacked 5 1 false
    [(0x7bde39dedbde6b9a, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x400, .force 4 7 (.force 37 53 (.force 38 55 (.force 39 36 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 51 27 (.fork 34 17 46)))))))))),
    (0x8000, .force 4 7 (.force 53 37 (.force 55 38 (.force 52 54 (.force 63 42 (.force 48 58 (.force 32 16 (.force 60 56 (.fork 20 36 40))))))))),
    (0x8400c00120010000, .force 7 4 (.force 15 10 (.force 3 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48))))))))),
    (0x4000000, .force 4 7 (.force 37 53 (.force 38 55 (.force 39 36 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 10 (.force 51 27 (.fork 34 17 46)))))))))),
    (0x2000000000, .force 4 7 (.force 10 15 (.force 38 55 (.force 22 54 (.force 23 20 (.force 42 63 (.force 26 58 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29))))))))))),
    (0x40000000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))),
    (0x1000000000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 53 (.force 22 52 (.fork 23 20 43))))))))),
    (0x20000000000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000001008 : Winning 30 0x200041 0x20000001008 :=
  nodePacked 22 1 false
    [(0xff0fdd8dff0fef06, .force 38 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36))))),
    (0xb02032001000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x800000, .force 38 54 (.force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.force 25 29 (.force 19 28 (.force 16 18 (.force 48 32 (.force 50 49 (.fork 26 14 31))))))))))),
    (0x4000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000002000400800,
     True.intro⟩

public theorem win_200041_20000001010 : Winning 30 0x200041 0x20000001010 :=
  nodePacked 26 1 false
    [(0x7bde70de7bde6f8e, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x20092000000020, .force 16 31 (.force 48 32 (.force 42 63 (.force 10 58 (.force 2 14 (.force 22 62 (.force 3 1 (.fork 18 30 33)))))))),
    (0x800180010000, .force 42 63 (.force 10 58 (.force 2 14 (.force 22 62 (.force 30 18 (.force 15 5 (.force 60 45 (.fork 20 23 40)))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 2 (.force 38 50 (.force 22 54 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))))),
    (0x400000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 2 14 (.force 3 1 (.force 42 63 (.force 22 62 (.fork 18 30 33))))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 2 14 (.force 3 1 (.force 42 58 (.force 22 62 (.fork 18 30 33)))))))))]
    [15, 42] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_288001_1000000006020000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_288001_9000000002020000,
     True.intro⟩

public theorem win_200041_20000001020 : Winning 30 0x200041 0x20000001020 :=
  nodePacked 38 1 false
    [(0xabbb9bbdb9ba39a, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x7504400424044c04, .force 22 54 (.force 23 20 (.force 55 4 (.force 39 7 (.force 63 42 (.force 51 59 (.force 15 27 (.force 43 3 (.fork 47 31 35)))))))))]
    [22, 42, 54, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000002000000018,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000002000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000002000000810,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000042000000010,
     True.intro⟩

public theorem win_200041_20000001080 : Winning 30 0x200041 0x20000001080 :=
  nodePacked 38 1 false
    [(0xabbb9bbdb9ba33a, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x4400000004004804, .force 22 54 (.force 23 20 (.force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.force 25 29 (.force 19 28 (.fork 3 35 43))))))))),
    (0x2104400420040400, .force 63 42 (.force 54 22 (.force 55 4 (.force 53 52 (.force 37 5 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))))),
    (0x1000000000000000, .force 22 54 (.force 20 23 (.force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.force 25 29 (.force 28 19 (.force 16 24 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 49 13 50)))))))))))))]
    [22, 42, 54, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000002000000048,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000002000000040,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000002000000840,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000042000000040,
     True.intro⟩

public theorem win_200041_20000001100 : Winning 30 0x200041 0x20000001100 :=
  nodePacked 38 1 false
    [(0xff0ffd8fff0fee0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000001200 : Winning 30 0x200041 0x20000001200 :=
  nodePacked 38 1 false
    [(0xfd2efd0ffc0fed0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9100b0019000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1011002000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1110002000000000,
     True.intro⟩

public theorem win_200041_20000001400 : Winning 30 0x200041 0x20000001400 :=
  nodePacked 38 1 false
    [(0xff0ffd8fff0feb0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x300030000000a0, .force 22 54 (.force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.force 25 29 (.force 19 28 (.force 3 35 (.fork 23 20 43))))))))),
    (0x900000, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.force 54 22 (.force 60 57 (.force 62 61 (.force 58 50 (.fork 53 48 52))))))))),
    (0x400000, .force 4 55 (.force 5 7 (.force 37 53 (.force 39 36 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 51 27 (.fork 34 17 46))))))))))]
    [4, 54, 55] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1080002000000020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1080002000000800,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1080002000000400,
     True.intro⟩

public theorem win_200041_20000001800 : Winning 30 0x200041 0x20000001800 :=
  nodePacked 26 1 false
    [(0x7bde70de7bde679e, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x20000000000020, .force 16 31 (.force 48 32 (.force 42 63 (.force 10 58 (.force 2 14 (.force 22 62 (.force 3 1 (.fork 18 30 33)))))))),
    (0x8000, .force 31 16 (.force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 55 4 (.force 54 22 (.force 53 52 (.force 37 5 (.force 36 39 (.force 32 47 (.force 40 44 (.force 60 20 (.force 51 57 (.fork 34 17 46))))))))))))))),
    (0x892180010000, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 5 7 15)))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 7 4 (.force 22 52 (.force 20 23 (.force 18 30 (.force 19 17 (.fork 28 24 25)))))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))))),
    (0x400000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 2 14 (.force 3 1 (.force 42 63 (.force 22 62 (.fork 18 30 33))))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 2 14 (.force 3 1 (.force 42 58 (.force 22 62 (.fork 18 30 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000002002 : Winning 30 0x200041 0x20000002002 :=
  nodePacked 5 2 false
    [(0x7bde79defbde5b9c, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x421802104018400, .force 42 63 (.force 4 7 (.force 12 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))),
    (0x8000040000000000, .force 4 7 (.force 12 8 (.force 15 10 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000002020 : Winning 30 0x200041 0x20000002020 :=
  nodePacked 38 1 false
    [(0x7f77b9bbddddcc8c, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x88000022021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8000400400000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51))))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44)))))))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000001000100010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1010001000000010,
     True.intro⟩

public theorem win_200041_20000003000 : Winning 30 0x200041 0x20000003000 :=
  nodePacked 5 1 false
    [(0x7fde70cf7ade4b9e, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x400, .force 7 4 (.force 37 53 (.force 22 52 (.force 42 63 (.force 2 62 (.force 3 1 (.force 15 11 (.force 32 47 (.fork 48 16 26))))))))),
    (0x21893081010000, .force 4 7 (.force 10 15 (.force 14 2 (.force 38 55 (.force 26 50 (.fork 42 58 63)))))),
    (0x4000000, .force 7 4 (.force 37 53 (.force 22 52 (.force 42 63 (.force 2 62 (.force 3 1 (.fork 15 10 11))))))),
    (0x40000000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))),
    (0x8000000000000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 2 1 (.force 37 53 (.force 22 52 (.force 42 62 (.force 32 47 (.fork 48 16 26)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_2000000b000,
     True.intro⟩

public theorem win_200041_20000004002 : Winning 30 0x200041 0x20000004002 :=
  nodePacked 12 2 false
    [(0xef2fdd8dff0fac04, .force 9 3 (.force 4 8 (.force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))))),
    (0x10d0205200d00008, .force 4 8 (.force 5 7 (.force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))),
    (0x20000003b0, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 20 23 (.force 28 19 (.fork 60 40 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000004020 : Winning 30 0x200041 0x20000004020 :=
  nodePacked 12 1 false
    [(0x7777f9bbddddae8e, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x880000000000110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 23 20 (.fork 3 9 43))))))),
    (0x422020000, .force 42 63 (.force 4 8 (.force 38 55 (.force 22 54 (.force 2 62 (.fork 3 1 9)))))),
    (0x8004000000000, .force 8 4 (.force 9 3 (.force 10 11 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 24 36 (.fork 25 27 59))))))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 22 54 (.force 20 23 (.force 28 19 (.fork 60 40 44))))))),
    (0x8000000000000000, .force 4 8 (.force 38 55 (.force 22 54 (.force 20 23 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000005000 : Winning 30 0x200041 0x20000005000 :=
  nodePacked 15 1 false
    [(0x7bde79cf7ade2b9e, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 7 4 (.force 3 11 (.force 22 52 (.fork 23 20 43))))))))),
    (0x800085010000, .force 5 10 (.force 7 4 (.force 37 53 (.force 22 52 (.force 42 63 (.force 2 62 (.fork 3 1 11))))))),
    (0x8400001000000000, .force 5 10 (.force 7 4 (.force 3 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48))))))))),
    (0x1002000000000, .force 5 10 (.force 7 4 (.force 3 11 (.force 2 1 (.force 42 63 (.force 22 62 (.force 23 20 (.force 38 54 (.force 39 55 (.force 51 27 (.fork 34 17 46))))))))))),
    (0x40000000000, .force 5 10 (.force 7 4 (.force 3 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))),
    (0x20000000000000, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 10 (.force 7 4 (.force 3 11 (.force 22 52 (.fork 23 20 43)))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208041_20000005020,
     True.intro⟩

public theorem win_200041_20000008002 : Winning 30 0x200041 0x20000008002 :=
  nodePacked 38 2 false
    [(0xff2ffd0fff0f7f0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 2 62 (.force 34 46 (.force 14 10 (.fork 50 18 26)))))),
    (0x5000b000d000a0, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000008020 : Winning 30 0x200041 0x20000008020 :=
  nodePacked 38 1 false
    [(0x777739bb7ddd6e8e, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x888000002021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8000c00480000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51))))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000009000 : Winning 30 0x200041 0x20000009000 :=
  nodePacked 38 1 false
    [(0xff0ffd8fff0f0f0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00010009000b0, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x2000000000, .force 42 63 (.force 22 54 (.force 2 62 (.force 4 55 (.force 3 1 (.force 20 23 (.force 52 36 (.force 60 40 (.force 48 56 (.force 33 18 (.force 32 16 (.fork 34 35 46))))))))))))]
    [13, 14, 22, 54] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000007000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_100000e000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000006000000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000006000000800,
     True.intro⟩

public theorem win_200041_20000010002 : Winning 30 0x200041 0x20000010002 :=
  nodePacked 38 2 false
    [(0x7777b9bbfddceeac, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8808440402021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000010020 : Winning 30 0x200041 0x20000010020 :=
  nodePacked 38 1 false
    [(0x7777b9bbfddcee8e, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x888000002021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8000400400000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51))))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000011000 : Winning 30 0x200041 0x20000011000 :=
  nodePacked 22 1 false
    [(0xff0ffd8fff0eef0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 30 45 (.fork 26 18 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000020002 : Winning 30 0x200041 0x20000020002 :=
  nodePacked 5 2 false
    [(0x7bdc79dcfbdc7b9c, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x800000008400, .force 4 7 (.force 12 8 (.force 38 55 (.force 22 54 (.force 23 20 (.force 63 42 (.fork 3 9 43))))))),
    (0x421002104010000, .force 4 7 (.force 10 15 (.force 2 14 (.force 38 55 (.force 42 63 (.fork 22 54 62)))))),
    (0x8000040000000000, .force 4 7 (.force 12 8 (.force 15 10 (.force 13 14 (.force 37 53 (.force 38 55 (.fork 25 49 51)))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_20200020002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_2020000020002,
     True.intro⟩

public theorem win_200041_20000020020 : Winning 30 0x200041 0x20000020020 :=
  nodePacked 22 1 false
    [(0xebbb9bbfb99b39a, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x7104400404044c04, .force 23 20 (.force 38 54 (.force 4 55 (.force 12 8 (.force 63 42 (.fork 3 9 43)))))),
    (0x40004000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 3 1 (.force 14 10 (.force 12 9 (.force 13 15 (.force 8 4 (.force 25 59 (.fork 28 19 44))))))))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))),
    (0x8000000000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000021000 : Winning 30 0x200041 0x20000021000 :=
  nodePacked 38 1 false
    [(0xff0ffd8fff0def0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000040002 : Winning 30 0x200041 0x20000040002 :=
  nodePacked 12 2 false
    [(0x7777f9bbddd9eeac, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 23 20 (.fork 3 9 43))))))),
    (0x8888044422020000, .force 8 4 (.force 9 3 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000040020 : Winning 30 0x200041 0x20000040020 :=
  nodePacked 38 1 false
    [(0x7777b9bbfdd9ee8e, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x80000000000110, .force 22 54 (.force 42 63 (.force 2 62 (.force 34 46 (.force 51 17 (.force 12 25 (.fork 3 1 9))))))),
    (0x2001000, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.force 60 40 (.force 48 56 (.force 32 16 (.force 42 63 (.fork 37 7 47))))))))),
    (0x808400400020000, .force 22 54 (.force 23 20 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 63 42 43)))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))),
    (0x8000000000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000041000 : Winning 30 0x200041 0x20000041000 :=
  nodePacked 22 1 false
    [(0xff0ffd8fff0bef0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xe0004000000010, .force 42 63 (.force 2 62 (.force 3 1 (.force 10 14 (.force 15 5 (.force 7 11 (.force 20 23 (.force 37 52 (.fork 26 48 58))))))))),
    (0x100000000000a0, .force 23 20 (.force 42 63 (.force 2 62 (.force 3 1 (.force 10 14 (.force 26 58 (.force 31 16 (.force 19 27 (.force 51 35 (.force 17 34 (.fork 25 28 29))))))))))),
    (0x3000900000, .force 42 63 (.force 2 62 (.force 10 14 (.force 38 54 (.force 4 55 (.fork 5 7 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000080002 : Winning 30 0x200041 0x20000080002 :=
  nodePacked 38 2 false
    [(0x7777b9bbfdd5eeac, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 34 46 (.fork 50 18 26)))))),
    (0x8808440402021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000080020 : Winning 30 0x200041 0x20000080020 :=
  nodePacked 38 1 false
    [(0x7777b9bbfdd5ee8e, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x888000002021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8000400400000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x40000000000, .force 22 54 (.force 23 20 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.force 25 51 (.force 29 17 (.fork 63 43 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000081000 : Winning 30 0x200041 0x20000081000 :=
  nodePacked 38 1 false
    [(0xff2fdd8dff07ef0e, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x902032009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000100002 : Winning 30 0x200041 0x20000100002 :=
  nodePacked 38 2 false
    [(0x7777b9bbfdcdeeac, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x888000002021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8000440400000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 39 36 (.force 15 10 (.force 51 27 (.fork 12 8 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000100020 : Winning 30 0x200041 0x20000100020 :=
  nodePacked 38 1 false
    [(0x7777b9bfddcdee8e, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888000022021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000000, .force 4 55 (.force 12 8 (.force 25 51 (.force 22 54 (.force 17 29 (.force 19 28 (.force 16 18 (.force 48 32 (.force 24 36 (.fork 26 27 31)))))))))),
    (0x400000000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 63 (.force 2 62 (.fork 3 1 9)))))))),
    (0x8000000000000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.fork 3 1 9))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000101000 : Winning 30 0x200041 0x20000101000 :=
  nodePacked 38 1 false
    [(0x7b7bf93bfb4b2302, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))),
    (0x40000000004, .force 4 55 (.force 5 7 (.force 37 53 (.force 39 36 (.force 15 10 (.force 51 27 (.force 17 34 (.force 25 29 (.force 49 13 (.fork 48 26 50)))))))))),
    (0x800080008080b8, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x4c00, .force 55 4 (.force 54 22 (.force 63 42 (.force 51 59 (.force 17 34 (.force 60 57 (.force 62 61 (.force 58 50 (.fork 53 48 52))))))))),
    (0x404000404040000, .force 22 54 (.force 4 55 (.force 5 7 (.force 10 15 (.force 42 63 (.fork 2 14 62)))))),
    (0x8000000000000000, .force 4 55 (.force 5 7 (.force 54 22 (.force 37 53 (.force 39 36 (.force 15 10 (.force 48 26 (.force 51 27 (.force 17 34 (.force 49 50 (.fork 25 13 29)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000400002 : Winning 30 0x200041 0x20000400002 :=
  nodePacked 26 2 false
    [(0x6bfe79de7b9e7b94, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x802180018020, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.force 12 8 (.force 34 46 (.fork 51 17 25)))))))),
    (0x40000000400, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 4 7 (.force 12 8 (.force 24 36 (.force 25 27 (.fork 38 51 55))))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 4 7 (.force 12 8 (.force 14 13 (.fork 38 50 55)))))))),
    (0x8400000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 12 8 13))))))))]
    [3, 60] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_288001_1000000000500008,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_288001_1000020000100008,
     True.intro⟩

public theorem win_200041_20000400020 : Winning 30 0x200041 0x20000400020 :=
  nodePacked 3 1 false
    [(0x7577f9bbdd9dcc84, .force 42 63 (.force 12 9 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))),
    (0xa88004402020010, .force 2 1 (.force 9 12 (.force 10 14 (.force 11 8 (.force 15 7 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))))))),
    (0x20001100, .force 2 1 (.force 10 14 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))))))),
    (0x2000, .force 42 63 (.force 1 2 (.force 12 9 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))))]
    [1, 9, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_20000400022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_20000400220,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20024d_60000401022)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_8000020000400020,
     True.intro⟩

public theorem win_200041_20000401000 : Winning 30 0x200041 0x20000401000 :=
  nodePacked 3 1 false
    [(0x7bdeb9de5b9e0990, .force 2 1 (.force 10 14 (.force 15 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))))),
    (0x220, .force 2 1 (.force 10 14 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))))))),
    (0x421402124010000, .force 2 1 (.force 10 14 (.force 15 5 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))))))]
    [1, 2, 10, 13, 14, 15, 31, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_20000401002,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004008048_1020000401080),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_20000401400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_20000403000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_20000405000,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201b01_4002008418)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_20080401000,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20004d_60000401002),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_8000020000401000,
     True.intro⟩

public theorem win_200041_20000800002 : Winning 30 0x200041 0x20000800002 :=
  nodePacked 38 2 false
    [(0x7777f0bbdd5defac, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x888010022021010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0xc0400000000, .force 4 55 (.force 7 5 (.force 12 8 (.force 25 51 (.force 22 54 (.force 52 37 (.force 20 36 (.force 28 19 (.fork 60 40 44))))))))),
    (0x8000000000000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000800020 : Winning 30 0x200041 0x20000800020 :=
  nodePacked 38 1 false
    [(0x7777f0bbdd5def8e, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x888010022021010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40400000000, .force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.force 25 51 (.force 17 29 (.force 33 49 (.force 22 54 (.force 19 28 (.fork 18 16 48)))))))))),
    (0x80000000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))),
    (0x8000000000000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.fork 3 1 9))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000801000 : Winning 30 0x200041 0x20000801000 :=
  nodePacked 26 1 false
    [(0x7bde70de73566f9e, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x20000000000020, .force 16 31 (.force 48 32 (.force 42 63 (.force 10 58 (.force 2 14 (.force 22 62 (.force 3 1 (.fork 18 30 33)))))))),
    (0x8000, .force 31 16 (.force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 55 4 (.force 54 22 (.force 53 52 (.force 37 5 (.force 36 39 (.force 32 47 (.force 40 44 (.force 60 20 (.force 51 57 (.fork 34 17 46))))))))))))))),
    (0x812188090000, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 5 7 15)))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 7 4 (.force 22 52 (.force 18 30 (.force 3 33 (.force 2 1 (.force 14 10 (.fork 50 34 38))))))))))),
    (0x80000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 2 14 (.force 3 1 (.fork 42 58 63))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 7 4 (.force 3 11 (.force 2 1 (.force 37 53 (.force 22 52 (.force 18 30 (.force 50 34 (.fork 38 14 54)))))))))))),
    (0x400000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 2 14 (.force 3 1 (.force 42 63 (.force 22 62 (.fork 18 30 33))))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 2 14 (.force 3 1 (.force 42 58 (.force 22 62 (.fork 18 30 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20001000002 : Winning 30 0x200041 0x20001000002 :=
  nodePacked 38 2 false
    [(0xff0ffd8ffe0fdd0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 2 62 (.force 34 46 (.force 14 10 (.fork 50 18 26)))))),
    (0x70003000d022a0, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20001000020 : Winning 30 0x200041 0x20001000020 :=
  nodePacked 38 1 false
    [(0x7f77b9bbdcddee8e, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x88000020021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x2000000, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 34 46 (.fork 50 18 26)))))),
    (0x440400000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))),
    (0x8000000000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.fork 3 1 9)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20001001000 : Winning 30 0x200041 0x20001001000 :=
  nodePacked 38 1 false
    [(0xff0efd8ffe0fef0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00020009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [36, 48] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1002002000002000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1002002002000000,
     True.intro⟩

public theorem win_200041_20002000002 : Winning 30 0x200041 0x20002000002 :=
  nodePacked 5 2 false
    [(0x79de79def9de799c, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x400, .force 4 7 (.force 12 8 (.force 9 3 (.force 37 53 (.force 38 55 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 36 24 39))))))))),
    (0x8000, .force 4 7 (.force 8 12 (.force 38 55 (.force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))))),
    (0x421002104010000, .force 4 7 (.force 10 15 (.force 2 14 (.force 38 55 (.force 42 63 (.fork 22 54 62)))))),
    (0x40000000000, .force 4 7 (.force 15 10 (.force 37 53 (.force 26 48 (.force 38 55 (.force 14 50 (.fork 12 8 13))))))),
    (0x8000800000000000, .force 4 7 (.force 12 8 (.force 15 10 (.force 14 13 (.force 37 53 (.force 38 55 (.fork 26 48 50)))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_20002000202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_200020002000002,
     True.intro⟩

public theorem win_200041_20002000020 : Winning 30 0x200041 0x20002000020 :=
  nodePacked 22 1 false
    [(0xe40ee02eec0eec0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x99019d011901190, .force 42 63 (.force 2 62 (.force 10 14 (.force 26 58 (.force 3 1 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))),
    (0x1021000100010000, .force 23 20 (.force 38 54 (.force 55 4 (.force 39 7 (.force 63 42 (.force 43 3 (.force 47 35 (.force 15 31 (.fork 51 27 59))))))))),
    (0x40000000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 3 1 (.force 10 14 (.force 9 12 (.force 11 8 (.force 15 7 (.force 30 45 (.fork 26 18 58)))))))))))]
    [9, 42, 57] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1011000000000010,
     moveForcesPacked 38 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208089_9001000000000810),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1101000000000010,
     True.intro⟩

public theorem win_200041_20002001000 : Winning 30 0x200041 0x20002001000 :=
  nodePacked 38 1 false
    [(0xfd0ffd8ffd0fed0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1011002000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1101002000000000,
     True.intro⟩

public theorem win_200041_20004000002 : Winning 30 0x200041 0x20004000002 :=
  nodePacked 12 2 false
    [(0x7677f9bbd9dde6ac, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x80000000000110, .force 3 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))),
    (0x8808040422020000, .force 9 3 (.force 4 8 (.force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))))),
    (0x4000000000, .force 4 8 (.force 5 7 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_4004004010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_4004004000010,
     True.intro⟩

public theorem win_200041_20004000020 : Winning 30 0x200041 0x20004000020 :=
  nodePacked 38 1 false
    [(0x7677b9bfd9dde68e, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80000000000110, .force 22 54 (.force 42 63 (.force 2 62 (.force 34 46 (.force 51 17 (.force 12 25 (.fork 3 1 9))))))),
    (0x1000, .force 22 54 (.force 23 20 (.force 55 4 (.force 39 7 (.force 63 42 (.force 51 59 (.force 15 27 (.force 47 31 (.fork 43 3 35))))))))),
    (0x808400020020000, .force 22 54 (.force 23 20 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 63 42 43)))))),
    (0x2000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 42 63 (.force 2 62 (.fork 3 1 9))))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))),
    (0x8000000000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1048000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1208000000000010,
     True.intro⟩

public theorem win_200041_20004001000 : Winning 30 0x200041 0x20004001000 :=
  nodePacked 38 1 false
    [(0xfe0ffd8ffb0fe70e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x10, .force 22 54 (.force 20 23 (.force 60 40 (.force 42 63 (.force 62 2 (.force 46 34 (.force 30 14 (.force 15 45 (.force 5 10 (.force 37 53 (.force 52 7 (.force 32 47 (.fork 48 16 56))))))))))))),
    (0x200000000000a0, .force 22 54 (.force 23 20 (.force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.force 25 29 (.force 19 28 (.fork 3 35 43))))))))),
    (0x3000900000, .force 42 63 (.force 22 54 (.force 2 62 (.force 10 14 (.force 4 55 (.fork 5 7 15)))))),
    (0x400000, .force 4 55 (.force 5 7 (.force 37 53 (.force 39 36 (.force 15 10 (.force 51 27 (.force 34 17 (.fork 42 46 63)))))))),
    (0x10000000000000, .force 4 55 (.force 5 7 (.force 22 54 (.force 53 37 (.force 42 63 (.force 2 62 (.fork 10 14 15))))))),
    (0x80000000000000, .force 22 54 (.force 42 63 (.force 2 62 (.force 1 3 (.force 10 14 (.force 5 15 (.force 13 9 (.force 7 4 (.fork 37 52 53)))))))))]
    [11, 54, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1048002000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1008002000000800,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1208002000000000,
     True.intro⟩

public theorem win_200041_20008000002 : Winning 30 0x200041 0x20008000002 :=
  nodePacked 38 2 false
    [(0x7777b9bbf5ddeeac, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 34 46 (.fork 50 18 26)))))),
    (0x8808440402021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20008000020 : Winning 30 0x200041 0x20008000020 :=
  nodePacked 38 1 false
    [(0x7777b9bbf5ddee8e, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x888000000021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8000000002000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x440400000000, .force 22 54 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20008001000 : Winning 30 0x200041 0x20008001000 :=
  nodePacked 38 1 false
    [(0xff2fdd8df70fef0e, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x902032009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
