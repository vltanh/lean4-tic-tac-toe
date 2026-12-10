module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200041_1000000002000020 : Winning 30 0x200041 0x1000000002000020 :=
  nodePacked 22 1 false
    [(0x20000003202, .force 23 20 (.force 38 54 (.force 55 4 (.force 39 7 (.force 63 42 (.force 43 3 (.force 47 35 (.force 15 31 (.fork 51 27 59))))))))),
    (0x6537f0bffd0fcc84, .force 63 42 (.force 23 20 (.force 38 54 (.force 3 43 (.force 12 9 (.fork 4 8 55)))))),
    (0x88000000000010, .force 23 20 (.force 63 42 (.force 3 43 (.force 2 1 (.force 14 10 (.force 12 9 (.force 13 15 (.force 46 29 (.force 30 62 (.force 26 18 (.fork 38 50 54))))))))))),
    (0xa00000000000100, .force 20 23 (.force 54 38 (.force 42 63 (.force 62 2 (.force 58 50 (.force 26 10 (.force 16 31 (.force 18 30 (.force 48 32 (.force 3 33 (.force 15 37 (.force 11 7 (.force 12 9 (.force 41 56 (.fork 24 28 36))))))))))))))),
    (0x90000900000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 42 63 (.fork 2 1 62)))))),
    (0x40000000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 2 1 (.force 14 10 (.force 12 9 (.force 13 15 (.force 46 29 (.force 30 62 (.force 26 18 (.force 16 31 (.force 48 32 (.force 38 50 (.force 58 53 (.fork 4 8 55)))))))))))))))]
    [3, 38, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1020000400010,
     moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 12 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_100400700d208_c023008402440)))))),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8001020000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1060000000010,
     True.intro⟩

public theorem win_200041_1000020000000002 : Winning 30 0x200041 0x1000020000000002 :=
  nodePacked 12 2 false
    [(0x777b9bbfd9deea4, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x100, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.force 5 7 (.force 15 10 (.force 13 14 (.fork 37 49 53))))))))),
    (0x6888004402020000, .force 4 8 (.force 5 7 (.force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))),
    (0x400000400000, .force 3 9 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))),
    (0x8000040000000000, .force 3 9 (.force 4 8 (.force 38 55 (.force 22 54 (.force 20 23 (.force 52 36 (.fork 7 5 37)))))))]
    [3, 4] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8004000001010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8004000000012,
     True.intro⟩

public theorem win_200041_1000020000000020 : Winning 30 0x200041 0x1000020000000020 :=
  nodePacked 51 1 false
    [(0x7f7b9bbdd9dee86, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0xe800000000000110, .force 17 34 (.force 25 29 (.force 12 38 (.force 3 9 (.force 1 2 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))))),
    (0x400420021000, .force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.force 23 20 (.force 39 7 (.force 43 3 (.force 15 27 (.fork 47 31 35))))))))),
    (0x2000000, .force 34 17 (.force 42 63 (.force 38 46 (.force 22 54 (.force 23 20 (.force 55 4 (.force 39 7 (.force 27 15 (.force 31 19 (.force 16 26 (.force 32 48 (.fork 37 36 47)))))))))))),
    (0x4000000000, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 3 9 (.force 1 2 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))))))),
    (0x40000000000, .force 17 34 (.force 25 29 (.force 38 12 (.force 22 54 (.force 23 20 (.force 55 4 (.force 39 7 (.force 27 15 (.fork 19 28 31)))))))))]
    [3, 22] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248001_1000020000020008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248001_1000020000420000,
     True.intro⟩

public theorem win_200041_1000020000001000 : Winning 30 0x200041 0x1000020000001000 :=
  nodePacked 38 1 false
    [(0xed07ed8fef0fef0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x20002000000020, .force 22 54 (.force 23 20 (.force 55 4 (.force 39 7 (.force 63 42 (.force 51 59 (.force 15 27 (.force 47 31 (.fork 43 3 35))))))))),
    (0x80, .force 22 54 (.force 20 23 (.force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.force 25 29 (.force 28 19 (.force 16 24 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 49 13 50))))))))))))),
    (0x258001000100000, .force 4 55 (.force 63 42 (.force 5 7 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))))]
    [4, 22, 23, 28, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000022000000020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000022000000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000022000000004,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000022200000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000222000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000022000000400,
     True.intro⟩

public theorem win_200041_2000000002000002 : Winning 30 0x200041 0x2000000002000002 :=
  nodePacked 38 2 false
    [(0xdf2fff0ffd0fff0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x800080000000b0, .force 22 54 (.force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 34 46 (.force 50 18 (.fork 14 10 26)))))))),
    (0x50003000500000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))),
    (0x800000, .force 22 54 (.force 4 55 (.force 7 5 (.force 52 37 (.force 20 36 (.force 12 8 (.force 60 40 (.fork 3 9 41))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2000000002000020 : Winning 30 0x200041 0x2000000002000020 :=
  nodePacked 22 1 false
    [(0x5000000000000006, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x8000020000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0xffff0fffd0fff90, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.fork 3 1 41))))),
    (0x90000900000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 42 63 (.fork 2 1 62)))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2000020000000002 : Winning 30 0x200041 0x2000020000000002 :=
  nodePacked 12 2 false
    [(0x5f77b0bfddddeeac, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 23 20 (.fork 3 9 43))))))),
    (0x80884d4022020000, .force 8 4 (.force 9 3 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2000020000000020 : Winning 30 0x200041 0x2000020000000020 :=
  nodePacked 38 1 false
    [(0x5777b9bfddddee8e, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x88000002001110, .force 22 54 (.force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))))),
    (0x440020020000, .force 4 55 (.force 12 8 (.force 25 51 (.force 22 54 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))),
    (0x8800000000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2000020000001000 : Winning 30 0x200041 0x2000020000001000 :=
  nodePacked 38 1 false
    [(0xdf0ffd8fff0fef0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x800000000000b0, .force 22 54 (.force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 3 1 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))))),
    (0x70003000500000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))),
    (0x800000, .force 55 4 (.force 54 22 (.force 53 52 (.force 37 5 (.force 36 39 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_4000000002000002 : Winning 30 0x200041 0x4000000002000002 :=
  nodePacked 38 2 false
    [(0xbb2bff0ffd0fff0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x800000000000b0, .force 22 54 (.force 20 23 (.force 60 40 (.force 63 42 (.force 41 3 (.force 44 35 (.force 28 12 (.force 16 24 (.force 48 32 (.force 26 31 (.fork 56 11 52))))))))))),
    (0x50003000500000, .force 42 63 (.force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.fork 26 50 58)))))),
    (0x800000, .force 22 54 (.force 4 55 (.force 7 5 (.force 52 37 (.force 20 36 (.force 12 8 (.force 60 40 (.fork 3 9 41)))))))),
    (0x8000000000, .force 22 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36))))),
    (0x4000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 15 10 (.force 48 26 (.fork 36 24 39))))))),
    (0x400000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 15 10 (.force 14 13 (.fork 26 48 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_4000000002000020 : Winning 30 0x200041 0x4000000002000020 :=
  nodePacked 22 1 false
    [(0x3000000000000006, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x20000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x7fff1fffd0ffe90, .force 23 20 (.force 63 42 (.force 3 43 (.force 41 60 (.fork 1 2 61))))),
    (0x100, .force 20 23 (.force 38 54 (.force 60 40 (.force 3 41 (.force 2 1 (.force 14 10 (.force 50 26 (.force 34 18 (.fork 42 46 63))))))))),
    (0x8000080000900000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 41 60 61)))))),
    (0x800040000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_4000020000000002 : Winning 30 0x200041 0x4000020000000002 :=
  nodePacked 12 2 false
    [(0x3775b9bdddddeeac, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 23 20 (.fork 3 9 43))))))),
    (0x888a444222020000, .force 8 4 (.force 9 3 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_4000020000000020 : Winning 30 0x200041 0x4000020000000020 :=
  nodePacked 38 1 false
    [(0x3777b9bfddddee8e, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80000000000010, .force 22 54 (.force 20 23 (.force 60 40 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 28 44 (.force 16 24 (.force 32 48 (.force 35 33 (.fork 3 9 19)))))))))))),
    (0x400000000100, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x1000, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.force 60 40 (.force 48 56 (.force 32 16 (.force 42 63 (.fork 37 7 47))))))))),
    (0x40020020000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))),
    (0x8808000002000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_4000020000001000 : Winning 30 0x200041 0x4000020000001000 :=
  nodePacked 26 1 false
    [(0x3bde79de7bde0f9e, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x20000000000020, .force 16 31 (.force 48 32 (.force 42 63 (.force 10 58 (.force 2 14 (.force 3 1 (.force 18 33 (.force 17 19 (.fork 34 50 51))))))))),
    (0x400000000006000, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.fork 37 48 53))))),
    (0x8000, .force 31 16 (.force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 54 22 (.force 55 4 (.force 53 52 (.force 37 5 (.force 36 39 (.force 32 47 (.force 40 44 (.force 60 20 (.force 51 57 (.fork 34 17 46))))))))))))))),
    (0x802180010000, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 54 22 (.force 4 55 (.fork 5 7 15))))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 4 7 (.force 38 55 (.force 14 50 (.force 2 10 (.force 3 1 (.force 18 33 (.fork 22 30 54))))))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 7 4 (.force 3 11 (.force 37 53 (.force 22 52 (.fork 23 20 43))))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 5 10 (.force 4 7 (.force 38 55 (.force 22 54 (.force 18 30 (.force 17 19 (.force 51 34 (.fork 50 14 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_8000000002000002 : Winning 30 0x200041 0x8000000002000002 :=
  nodePacked 5 2 false
    [(0x6b0ef4dffd0f7304, .force 7 4 (.force 15 10 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.fork 3 11 41))))))),
    (0x14500b0000500008, .force 4 7 (.force 12 8 (.force 15 10 (.force 14 13 (.force 38 55 (.force 26 50 (.fork 37 48 53))))))),
    (0x400, .force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 3 41 (.force 15 11 (.force 30 45 (.fork 26 18 48))))))))),
    (0x20000000000800, .force 4 7 (.force 12 8 (.force 9 3 (.force 15 10 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37))))))))),
    (0x1000000008000, .force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.force 33 32 (.fork 37 45 53))))))))))),
    (0x80000000800000, .force 7 4 (.force 15 10 (.force 3 11 (.force 9 12 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60))))))))),
    (0x2000000000, .force 4 7 (.force 8 12 (.force 10 15 (.force 11 9 (.force 14 2 (.force 38 55 (.force 22 54 (.force 26 50 (.force 41 56 (.force 60 3 (.fork 20 23 40)))))))))))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_8000000002000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_8000000002000082,
     True.intro⟩

public theorem win_200041_8000000002000020 : Winning 30 0x200041 0x8000000002000020 :=
  nodePacked 22 1 false
    [(0x2200020000000e06, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x898004000001110, .force 20 23 (.force 60 40 (.force 3 41 (.force 2 1 (.force 10 14 (.force 42 62 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))))),
    (0x4507f9bffd9fe080, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 41 60 61)))))),
    (0x60000000000000, .force 20 23 (.force 60 40 (.force 3 41 (.force 9 12 (.force 2 1 (.force 42 62 (.force 10 14 (.force 11 8 (.force 15 7 (.force 30 45 (.fork 26 18 58)))))))))))]
    [3, 42, 60] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1040000400010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8001040000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1060000000010,
     True.intro⟩

public theorem win_200041_8000020000000002 : Winning 30 0x200041 0x8000020000000002 :=
  nodePacked 4 2 false
    [(0x7727dd8dff0fdd0c, .force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x20000000a0, .force 12 8 (.force 38 55 (.force 22 54 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.force 14 10 (.fork 50 18 26))))))))),
    (0x200200002200, .force 38 55 (.force 22 54 (.force 20 23 (.force 52 36 (.fork 7 5 37))))),
    (0x8d0001000100000, .force 5 7 (.force 12 8 (.force 9 3 (.force 15 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))))),
    (0x8004000c00000, .force 5 7 (.force 12 8 (.force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_8000020000000020 : Winning 30 0x200041 0x8000020000000020 :=
  nodePacked 38 1 false
    [(0x6606e02eee0eee06, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x101199111910088, .force 22 54 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.force 14 10 (.fork 50 18 26))))))))),
    (0x30000000000000, .force 4 55 (.force 54 22 (.force 12 8 (.force 51 25 (.force 57 60 (.force 3 9 (.force 19 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))))))]
    [4, 8, 12, 22, 42, 51, 54, 55, 59, 60] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000040000000030,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1020040000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000042000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000040000000018,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000040000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000040004000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000040000000810,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000040000000410,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1400040000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000060000000010,
     True.intro⟩

public theorem win_200041_8000020000001000 : Winning 30 0x200041 0x8000020000001000 :=
  nodePacked 38 1 false
    [(0x77279d8ddf0fef0e, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x200200500000, .force 4 55 (.force 5 7 (.force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.force 39 36 (.force 51 27 (.fork 34 17 46)))))))))),
    (0x3000000000, .force 22 54 (.force 23 20 (.force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))))),
    (0x10000000000000, .force 4 55 (.force 5 7 (.force 15 10 (.force 54 22 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.force 39 36 (.force 51 27 (.fork 34 17 46)))))))))))]
    [4, 5, 7, 23, 29, 46, 51, 54, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000042000000020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000042000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000042000000040,
     moveForcesPacked 22 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208089_1000042000000804),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000042100000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000842000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000042004000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000042000000800,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000042000000400,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1400042000000000,
     True.intro⟩

public theorem win_200408_2000000021 : Winning 30 0x200408 0x2000000021 :=
  nodePacked 22 1 false
    [(0xbfe50542a0a7bd2, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 31 16 (.force 15 47 (.fork 30 18 45))))))))),
    (0x8089d1058000, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 58 26 (.force 48 53 (.force 56 52 (.force 57 59 (.fork 54 50 51)))))))))),
    (0x1000000000000, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 30 18 (.force 46 14 (.force 29 12 (.fork 31 16 28))))))))))]
    [2, 20, 23, 26, 33, 40, 41, 42, 43, 45, 58, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000012020000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000012000100,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000012000010,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000012000008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_3000000012000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1800000012000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_9000000012000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1008000012000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1080000012000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_5000000012000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000812000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000040012000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000400012000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000412000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000004012000000,
     True.intro⟩

public theorem win_200408_2000000022 : Winning 30 0x200408 0x2000000022 :=
  nodePacked 63 0 false
    [(0x1, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 31 16 (.force 15 47 (.fork 30 18 45))))))))),
    (0x7000030000500004, .force 23 43 (.force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 7 11 (.force 39 55 (.fork 27 19 51)))))))),
    (0xffff0dfff0fd9d0, .force 23 43 (.force 42 0 (.force 22 20 (.force 62 2 (.fork 60 41 61))))),
    (0x80000800000, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 11 7 (.force 9 8 (.force 41 56 (.force 22 60 (.force 2 62 (.fork 6 12 14))))))))))]
    [9, 13, 42] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008001_470000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008001_4d0000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008001_2000450000,
     True.intro⟩

public theorem win_200408_2000000024 : Winning 30 0x200408 0x2000000024 :=
  nodePacked 42 0 false
    [(0x7000030000502202, .force 63 0 (.force 26 58 (.force 23 43 (.force 31 16 (.force 15 47 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))))),
    (0xffff0dfff0fd9d0, .force 63 0 (.force 43 23 (.force 41 40 (.force 61 1 (.fork 60 22 62))))),
    (0x80000800000, .force 26 58 (.force 31 16 (.force 63 0 (.force 15 47 (.force 11 7 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000028_40000008480,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000028_1040000000480,
     True.intro⟩

public theorem win_200408_2000000030 : Winning 30 0x200408 0x2000000030 :=
  nodePacked 0 1 false
    [(0x6, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0x4feff0dfff8ffb00, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x100b0000100000, .force 2 1 (.force 42 63 (.force 22 62 (.force 26 58 (.force 18 30 (.force 50 34 (.fork 14 6 38))))))),
    (0x3000000000400000, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [6, 7, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_2000000070,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_20000000b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_42000000030,
     True.intro⟩

public theorem win_200408_2000000060 : Winning 30 0x200408 0x2000000060 :=
  nodePacked 42 0 false
    [(0x7000030000500006, .force 63 0 (.force 23 43 (.force 26 58 (.force 31 16 (.force 15 47 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))))),
    (0xffff0dfff8ffb00, .force 0 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x80000000000, .force 0 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [0, 4, 7, 63] (by decide +kernel)
    ⟨moveForcesPacked 26 58 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004200028_20040000008440),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000028_40000004440,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000028_40000000444,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000028_1040000000440,
     True.intro⟩

public theorem win_200408_20000000a0 : Winning 30 0x200408 0x20000000a0 :=
  nodePacked 22 0 false
    [(0x1, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 30 18 (.force 31 16 (.fork 15 45 47))))))))),
    (0x6000020000000006, .force 23 20 (.force 63 43 (.force 42 0 (.force 26 58 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29)))))))),
    (0xffff1dfff0ffb00, .force 41 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43))))),
    (0xc0000800000, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x1000000000000000, .force 23 20 (.force 63 43 (.force 0 42 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 42 62 (.force 26 58 (.force 18 30 (.force 16 31 (.fork 48 32 33)))))))))]
    [4, 6, 20] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000011100000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000010110000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000010100100,
     True.intro⟩

public theorem win_200408_2000000120 : Winning 30 0x200408 0x2000000120 :=
  nodePacked 22 0 false
    [(0x1, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 30 18 (.force 31 16 (.fork 15 45 47))))))))),
    (0x6000020000000006, .force 23 20 (.force 63 43 (.force 42 0 (.force 26 58 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27)))))))),
    (0xffff1dfff0ffad0, .force 41 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43))))),
    (0xc0000800000, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x1000000000000000, .force 23 20 (.force 63 43 (.force 0 42 (.force 2 1 (.force 6 14 (.force 38 54 (.force 55 4 (.force 7 39 (.force 51 59 (.force 25 12 (.fork 19 28 35))))))))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 14 6 (.force 42 62 (.force 26 58 (.force 18 30 (.fork 50 34 38)))))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000018000100,
     True.intro⟩

public theorem win_200408_2000000220 : Winning 30 0x200408 0x2000000220 :=
  nodePacked 1 0 false
    [(0xffff1dfff0ff9d0, .force 0 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x7000020000500000, .force 0 2 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 33 18 (.force 17 49 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 24 27 36))))))))))),
    (0x800000, .force 0 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x40000000000, .force 2 0 (.force 6 14 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.force 51 19 (.force 55 4 (.force 63 59 (.fork 23 20 43)))))))))),
    (0x80000000000, .force 0 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52))))))))),
    (0x8000000000000000, .force 0 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [0, 2] (by decide +kernel)
    ⟨moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204210001_1000080460000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040a_2000000224,
     True.intro⟩

public theorem win_200408_2000000820 : Winning 30 0x200408 0x2000000820 :=
  nodePacked 0 1 false
    [(0x7000000000400006, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))))),
    (0xffff1dfff0ff3d0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xa0000900000, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 2 1 (.force 22 62 (.fork 18 30 33))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 57 9 (.fork 51 34 54)))))))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_42000000820,
     True.intro⟩

public theorem win_200408_2000001020 : Winning 30 0x200408 0x2000001020 :=
  nodePacked 63 0 false
    [(0x1, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 31 16 (.force 15 47 (.fork 30 18 45))))))))),
    (0xfffd0ddff0febd2, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.fork 42 0 2))))),
    (0x6000200200400004, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 43 23 (.force 41 40 (.fork 11 7 56))))))),
    (0x1000030000100000, .force 43 23 (.force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 11 7 (.force 59 27 (.fork 8 9 25)))))))),
    (0x80000800000, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 11 7 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008001_8002000440000,
     True.intro⟩

public theorem win_200408_2000002020 : Winning 30 0x200408 0x2000002020 :=
  nodePacked 0 1 false
    [(0x6000080000000004, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0xffdd1dfdd0fdbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x1000020000500000, .force 1 2 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 33 18 (.force 17 49 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 9 6 11))))))))))),
    (0x800000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x200020000000, .force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [1, 25, 42, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_2000002022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_2002002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_42000002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_2002000002020,
     True.intro⟩

public theorem win_200408_2000004020 : Winning 30 0x200408 0x2000004020 :=
  nodePacked 0 1 false
    [(0x7000000000400006, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))))),
    (0xffff1dfff0fbbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xa0000900000, .force 2 1 (.force 42 63 (.force 22 62 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_42000004020,
     True.intro⟩

public theorem win_200408_2000008020 : Winning 30 0x200408 0x2000008020 :=
  nodePacked 22 0 false
    [(0x1, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29)))))))))),
    (0xffed1ddfb0f7bd2, .force 23 20 (.force 63 43 (.force 60 41 (.force 42 0 (.fork 62 2 61))))),
    (0x6000220200000004, .force 23 20 (.force 63 43 (.force 42 0 (.force 26 58 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29)))))))),
    (0xc0000800000, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x1000000000000000, .force 23 20 (.force 63 43 (.force 0 42 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9))))))))]
    [20, 26, 48] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000010400100,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000010400008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000020010400000,
     True.intro⟩

public theorem win_200408_2000010020 : Winning 30 0x200408 0x2000010020 :=
  nodePacked 0 1 false
    [(0x4fff71deff0efbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x30008a0100d00000, .force 2 1 (.force 14 6 (.force 42 63 (.force 26 58 (.force 38 50 (.force 4 55 (.force 12 8 (.force 34 46 (.fork 51 17 25))))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 11 56 (.force 8 9 (.force 4 12 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46)))))))))))))]
    [1, 2, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_2000010022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_2000010024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_42000010020,
     True.intro⟩

public theorem win_200408_2000020020 : Winning 30 0x200408 0x2000020020 :=
  nodePacked 22 0 false
    [(0x1, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 31 16 (.force 15 47 (.fork 30 18 45))))))))),
    (0x6000020000000006, .force 23 20 (.force 63 43 (.force 42 0 (.force 26 58 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29)))))))),
    (0xffff1dfff0dfbd0, .force 41 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43))))),
    (0xc0000800000, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x1000000000000000, .force 23 20 (.force 63 43 (.force 0 42 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9))))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000010002100,
     True.intro⟩

public theorem win_200408_2000040020 : Winning 30 0x200408 0x2000040020 :=
  nodePacked 63 0 false
    [(0x1, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 31 16 (.force 15 47 (.force 7 11 (.force 39 55 (.fork 27 19 51))))))))))),
    (0x3000030000500006, .force 23 43 (.force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 7 11 (.force 39 55 (.fork 27 19 51)))))))),
    (0x4ffff0dfff0bfbd0, .force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.fork 0 2 42))))),
    (0x80000800000, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 11 7 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008001_12000440000,
     True.intro⟩

public theorem win_200408_2000080020 : Winning 30 0x200408 0x2000080020 :=
  nodePacked 63 0 false
    [(0x1, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 31 16 (.force 15 47 (.fork 30 18 45))))))))),
    (0xffff0dfff07fbd2, .force 23 43 (.force 42 0 (.force 22 20 (.force 62 2 (.fork 60 41 61))))),
    (0x6000000000400004, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 43 23 (.force 41 40 (.fork 11 7 56))))))),
    (0x1000030000100000, .force 43 23 (.force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 11 7 (.force 59 27 (.fork 8 9 25)))))))),
    (0x80000800000, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 11 7 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008001_2000440100,
     True.intro⟩

public theorem win_200408_2000100020 : Winning 30 0x200408 0x2000100020 :=
  nodePacked 0 1 false
    [(0x4000000000400006, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 8 59 (.force 9 11 (.fork 12 4 6)))))))))),
    (0x444044400062d0, .force 42 63 (.force 1 2 (.force 26 58 (.force 16 31 (.force 41 61 (.force 48 32 (.force 56 11 (.fork 60 22 52)))))))),
    (0x3b9abb9bbb8f9900, .force 42 63 (.force 2 1 (.force 14 6 (.force 26 58 (.force 38 50 (.force 46 34 (.fork 62 22 30))))))),
    (0x421000004000000, .force 2 1 (.force 6 14 (.force 9 12 (.force 8 11 (.force 42 63 (.force 22 62 (.force 25 59 (.fork 41 57 60))))))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_42000100020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_8000002000100020,
     True.intro⟩

public theorem win_200408_2000400020 : Winning 30 0x200408 0x2000400020 :=
  nodePacked 0 1 false
    [(0x4000000000000006, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))))),
    (0xace70de7b8e7350, .force 42 63 (.force 1 2 (.force 26 58 (.force 16 31 (.force 48 32 (.force 41 61 (.force 40 43 (.force 60 20 (.fork 56 11 52))))))))),
    (0x31008b0180118800, .force 2 1 (.force 14 6 (.force 42 63 (.force 26 58 (.force 38 50 (.force 4 55 (.force 12 8 (.force 34 46 (.fork 51 17 25))))))))),
    (0x4000000, .force 2 1 (.force 6 14 (.force 9 12 (.force 11 8 (.force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 17 34 (.force 19 35 (.force 18 16 (.force 25 29 (.force 57 41 (.force 58 56 (.fork 48 33 53))))))))))))))),
    (0x421000000000000, .force 2 1 (.force 6 14 (.force 9 12 (.force 11 8 (.force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 26 31 (.fork 41 56 57))))))))))))))]
    [7, 42, 52, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_20004000a0,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040d_42000400022),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_10002000400020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_8000002000400020,
     True.intro⟩

public theorem win_200408_2000800020 : Winning 30 0x200408 0x2000800020 :=
  nodePacked 0 1 false
    [(0x2, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 2 62 (.force 14 6 (.fork 50 34 38))))))))),
    (0x4, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 28 25 (.force 20 24 (.fork 60 40 41)))))))))),
    (0xffff0dfff0ffbd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x30000b0000100000, .force 2 1 (.force 14 6 (.force 42 63 (.force 26 58 (.force 38 50 (.force 46 34 (.fork 62 22 30))))))),
    (0x400000, .force 1 2 (.force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 8 9 (.force 43 40 (.fork 59 25 27)))))))),
    (0x4000000000000000, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 2 1 (.force 14 6 (.fork 50 34 38))))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_42000800020,
     True.intro⟩

public theorem win_200408_2001000020 : Winning 30 0x200408 0x2001000020 :=
  nodePacked 63 0 false
    [(0x1, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 15 45 47)))))))))),
    (0x7000020000400002, .force 23 43 (.force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 7 11 (.force 39 55 (.fork 27 19 51)))))))),
    (0x800100100004, .force 43 23 (.force 42 0 (.force 41 40 (.force 60 22 (.fork 61 1 62))))),
    (0xfff71defe0ffbd0, .force 0 42 (.force 1 2 (.force 41 61 (.force 22 60 (.fork 23 20 43))))),
    (0x80000800000, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 11 7 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008001_200002000440000,
     True.intro⟩

public theorem win_200408_2002000020 : Winning 30 0x200408 0x2002000020 :=
  nodePacked 26 0 false
    [(0xbfdf0dff90fdbd2, .force 42 58 (.force 63 0 (.force 23 43 (.force 22 20 (.force 62 2 (.fork 60 41 61)))))),
    (0x7000000000400004, .force 31 16 (.force 42 58 (.force 63 0 (.force 15 47 (.force 7 11 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))))),
    (0xb0000900000, .force 42 58 (.force 0 63 (.force 2 1 (.force 22 62 (.force 18 30 (.force 50 34 (.fork 14 6 38)))))))]
    [0, 13, 42, 49, 58, 63] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281008_1000000012008000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281008_1000000050008000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281008_1008000010008000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281008_1000200010008000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281008_1000000810008000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281008_1000004010008000,
     True.intro⟩

public theorem win_200408_2004000020 : Winning 30 0x200408 0x2004000020 :=
  nodePacked 22 0 false
    [(0xefed1ddfb0f73d2, .force 23 20 (.force 63 43 (.force 60 41 (.force 42 0 (.fork 62 2 61))))),
    (0x1002c0200800800, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x20000000000, .force 23 20 (.force 63 43 (.force 42 0 (.force 2 62 (.force 6 14 (.force 12 9 (.force 38 54 (.fork 46 29 34)))))))),
    (0x7000000000000000, .force 23 20 (.force 63 43 (.force 0 42 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9))))))))]
    [0, 2, 15, 20, 48] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000012000008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000010020008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000010400008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000010000108,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000020010000008,
     True.intro⟩

public theorem win_200408_2008000020 : Winning 30 0x200408 0x2008000020 :=
  nodePacked 63 0 false
    [(0x1, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 31 16 (.force 15 47 (.fork 30 18 45))))))))),
    (0x7000000000100006, .force 43 23 (.force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 11 7 (.fork 41 40 56))))))),
    (0xfff71def70ffbd0, .force 0 42 (.force 1 2 (.force 41 61 (.force 22 60 (.fork 23 20 43))))),
    (0x400000, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 43 23 (.force 41 40 (.fork 11 7 56))))))),
    (0x80000800000, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 11 7 (.force 41 56 (.force 61 1 (.fork 60 22 62)))))))),
    (0x820100000000, .force 23 43 (.force 42 0 (.force 26 58 (.force 22 20 (.force 2 62 (.force 14 6 (.force 18 30 (.fork 50 34 38))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008001_2000440200,
     True.intro⟩

public theorem win_200408_2010000020 : Winning 30 0x200408 0x2010000020 :=
  nodePacked 63 0 false
    [(0x1, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 30 18 (.force 46 14 (.force 12 29 (.force 6 9 (.fork 38 34 54))))))))))),
    (0x7000030000080002, .force 43 23 (.force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 11 7 (.force 59 27 (.fork 8 9 25)))))))),
    (0xfeff0dfed17fb54, .force 43 23 (.force 42 0 (.force 41 40 (.force 60 22 (.fork 61 1 62))))),
    (0x10000000400080, .force 43 23 (.force 42 0 (.force 41 40 (.force 1 61 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x80002800000, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 11 7 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008001_800002000440000,
     True.intro⟩

public theorem win_200408_2020000020 : Winning 30 0x200408 0x2020000020 :=
  nodePacked 15 0 false
    [(0x77e7335705172000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))))))),
    (0x8008848080000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47))))))))))),
    (0x90000000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 41 60 (.force 44 35 (.force 55 4 (.force 56 26 (.force 57 25 (.fork 59 51 58)))))))))))))))]
    [0, 1, 2, 4, 6, 7, 8, 9, 11, 12, 14, 22, 23, 25, 42, 43, 46, 47, 52, 59, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2020000021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2020000022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2020000024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2020000030,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208488_2020000860),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_20200000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2020000120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2020000220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2020000820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2020001020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2020004020,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208488_2020400820),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2020800020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2022000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_42020000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_82020000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_402020000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_802020000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_10002020000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_800002020000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_8000002020000020,
     True.intro⟩

public theorem win_200408_2040000020 : Winning 30 0x200408 0x2040000020 :=
  nodePacked 63 0 false
    [(0x1, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 31 16 (.force 15 47 (.force 7 11 (.force 39 55 (.fork 27 19 51))))))))))),
    (0xffff0dfbf0ffbd2, .force 23 43 (.force 42 0 (.force 22 20 (.force 62 2 (.fork 60 41 61))))),
    (0x7000030000500004, .force 23 43 (.force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 7 11 (.force 39 55 (.fork 27 19 51)))))))),
    (0x80000800000, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 11 7 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008001_82000440000,
     True.intro⟩

public theorem win_200408_2080000020 : Winning 30 0x200408 0x2080000020 :=
  nodePacked 22 0 false
    [(0x1, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 30 18 (.force 46 14 (.force 12 29 (.force 6 9 (.fork 38 34 54))))))))))),
    (0x2000020000000002, .force 23 20 (.force 63 43 (.force 42 0 (.force 26 58 (.force 18 30 (.force 2 62 (.force 14 6 (.fork 50 34 38)))))))),
    (0x4, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 0 (.force 26 58 (.force 30 18 (.force 46 14 (.force 12 29 (.force 6 9 (.fork 38 34 54))))))))))),
    (0xffff1df7f0ffbd0, .force 41 60 (.force 1 61 (.force 23 20 (.force 0 2 (.fork 63 42 43))))),
    (0xc0000800000, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x5000000000000000, .force 23 20 (.force 63 43 (.force 0 42 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9))))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000010000140,
     True.intro⟩

public theorem win_200408_2100000020 : Winning 30 0x200408 0x2100000020 :=
  nodePacked 42 0 false
    [(0x4000000000400006, .force 26 58 (.force 63 0 (.force 43 23 (.force 41 40 (.force 11 56 (.force 59 27 (.fork 8 9 25))))))),
    (0xffff0deff8ffbd0, .force 0 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x30000b0000100000, .force 0 63 (.force 2 1 (.force 14 6 (.force 26 58 (.force 38 50 (.force 46 34 (.fork 62 22 30)))))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000028_840000008400,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000028_1840000000400,
     True.intro⟩

public theorem win_200408_2200000020 : Winning 30 0x200408 0x2200000020 :=
  nodePacked 15 0 false
    [(0xa8899dd9b9d2000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 42 63 (.force 22 62 (.force 26 58 (.fork 41 56 60))))))))),
    (0x7565400064000000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))))))]
    [0, 1, 2, 4, 6, 7, 8, 9, 11, 12, 14, 17, 22, 41, 42, 45, 49, 52, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2200000021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2200000022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2200000024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2200000030,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208488_2200000860),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_22000000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2200000120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2200000220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2200000820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2200001020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2200004020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2200020020,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208488_2200400820),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_22200000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_42200000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_202200000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2002200000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_10002200000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_8000002200000020,
     True.intro⟩

public theorem win_200408_2400000020 : Winning 30 0x200408 0x2400000020 :=
  nodePacked 22 0 false
    [(0x1, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 31 16 (.force 15 47 (.fork 30 18 45))))))))),
    (0x20000000002, .force 23 20 (.force 63 43 (.force 42 0 (.force 26 58 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29)))))))),
    (0x4, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.fork 30 18 45))))))))),
    (0xffbf1dbff0bfbd0, .force 41 60 (.force 1 61 (.force 23 20 (.force 0 2 (.fork 63 42 43))))),
    (0x40c0000840000, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x7000000000000000, .force 23 20 (.force 63 43 (.force 0 42 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9))))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1002000010000100,
     True.intro⟩

public theorem win_200408_2800000020 : Winning 30 0x200408 0x2800000020 :=
  nodePacked 22 0 false
    [(0x1, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 30 18 (.force 31 16 (.fork 15 45 47))))))))),
    (0x20000000002, .force 23 20 (.force 63 43 (.force 42 0 (.force 26 58 (.force 18 30 (.force 31 16 (.force 2 62 (.force 14 6 (.fork 50 34 38))))))))),
    (0x4, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 0 (.force 26 58 (.force 30 18 (.force 31 16 (.fork 15 45 47))))))))),
    (0xffff1d7ff0ffbd0, .force 41 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43))))),
    (0x80000800000, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 9 12 (.force 8 11 (.force 25 57 (.fork 42 59 62)))))))),
    (0x40000000000, .force 20 23 (.force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 9 12 (.force 25 57 (.force 28 19 (.force 16 24 (.force 31 26 (.fork 29 17 30))))))))))),
    (0x7000000000000000, .force 23 20 (.force 63 43 (.force 0 42 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9))))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1020000010000100,
     True.intro⟩

public theorem win_200408_3000000020 : Winning 30 0x200408 0x3000000020 :=
  nodePacked 0 1 false
    [(0x7000000000400006, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 8 59 (.force 9 11 (.fork 12 4 6)))))))))),
    (0xffff00fff8ffbd0, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xb0000100000, .force 2 1 (.force 6 14 (.force 42 63 (.force 22 62 (.force 38 54 (.force 4 55 (.fork 12 8 9))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [38, 39, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_7000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_b000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_43000000020,
     True.intro⟩

public theorem win_200408_6000000020 : Winning 30 0x200408 0x6000000020 :=
  nodePacked 0 1 false
    [(0x7000000000400006, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 24 27 36)))))))))),
    (0xffff00fff8ffbd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xb0000100000, .force 2 1 (.force 42 63 (.force 22 62 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [36, 39, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_7000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_e000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_46000000020,
     True.intro⟩

public theorem win_200408_a000000020 : Winning 30 0x200408 0xa000000020 :=
  nodePacked 0 1 false
    [(0x7000000000400006, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))))),
    (0xffff10fff0ffbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xa0000900000, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 2 1 (.force 22 62 (.fork 18 30 33))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [36, 38, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_b000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_e000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_4a000000020,
     True.intro⟩

public theorem win_200408_12000000020 : Winning 30 0x200408 0x12000000020 :=
  nodePacked 42 0 false
    [(0xfffd0ddff0ffbd2, .force 63 0 (.force 23 43 (.force 22 20 (.force 60 41 (.fork 62 2 61))))),
    (0x4000000000400004, .force 26 58 (.force 31 16 (.force 63 0 (.force 15 47 (.force 7 11 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))))),
    (0x30002a0200900000, .force 0 63 (.force 2 1 (.force 14 6 (.force 26 58 (.force 38 50 (.force 62 22 (.fork 46 30 34)))))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000028_240000008400,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000028_1240000000400,
     True.intro⟩

public theorem win_200408_22000000020 : Winning 30 0x200408 0x22000000020 :=
  nodePacked 15 0 false
    [(0x77e7401575172000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))))))),
    (0x80899c80a880000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 42 63 (.force 22 62 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))))))),
    (0x80000000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 26 58 (.force 30 18 (.fork 60 40 45)))))))))))]
    [0, 1, 2, 4, 6, 7, 8, 9, 11, 12, 14, 22, 33, 42, 45, 52, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_22000000021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_22000000022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_22000000024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_22000000030,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_22000000060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_220000000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_22000000120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_22000000220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_22000000820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_22000001020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_22000004020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_22000400020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_22200000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_62000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_222000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_10022000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_8000022000000020,
     True.intro⟩

public theorem win_200408_42000000020 : Winning 30 0x200408 0x42000000020 :=
  nodePacked 41 0 false
    [(0x7b56896fd878890, .force 1 61 (.force 2 0 (.force 6 14 (.force 22 60 (.force 12 9 (.force 38 54 (.force 51 25 (.fork 35 19 44)))))))),
    (0xc040000000000100, .force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 60 22 (.force 44 28 (.force 38 35 (.force 55 4 (.force 25 51 (.force 17 29 (.force 33 49 (.force 48 18 (.force 24 36 (.force 26 27 (.fork 56 11 52))))))))))))))),
    (0x2000000002200, .force 1 61 (.force 2 0 (.force 6 14 (.force 22 60 (.force 38 54 (.force 35 44 (.force 51 19 (.force 55 4 (.force 63 59 (.fork 23 20 43)))))))))),
    (0x100000, .force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 17 29 (.force 33 49 (.force 4 55 (.force 48 18 (.force 24 36 (.force 26 27 (.fork 56 11 52))))))))))))))),
    (0x800014800000000, .force 1 61 (.force 2 0 (.force 6 14 (.force 9 12 (.force 25 57 (.force 29 17 (.force 22 60 (.force 20 23 (.force 28 19 (.force 31 30 (.fork 16 24 26))))))))))),
    (0x100000000000, .force 1 61 (.force 2 0 (.force 6 14 (.force 9 12 (.force 25 57 (.force 29 17 (.force 22 60 (.force 28 19 (.force 31 30 (.force 16 26 (.fork 20 23 24)))))))))))]
    [0, 1, 2, 6, 12, 14, 19, 22, 25, 32, 47, 51, 60, 61] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200001_1002000440000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200001_2000450000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200001_2100440000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200001_2400440000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200001_8002000440000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200001_2800440000,
     moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004408200_1024080000040),
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200001_42000440000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200001_2002440000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200001_10002000440000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200001_2000440080,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200001_2000441000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200001_8000002000440000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200001_2080440000,
     True.intro⟩

public theorem win_200408_82000000020 : Winning 30 0x200408 0x82000000020 :=
  nodePacked 42 0 false
    [(0x4000000000402206, .force 0 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 24 27 36)))))))))),
    (0xffff0dfff0fd9d0, .force 0 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x3000030000900000, .force 0 63 (.force 2 1 (.force 14 6 (.force 26 58 (.force 38 50 (.force 46 34 (.fork 62 22 30)))))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000028_40200008400,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000028_1040200000400,
     True.intro⟩

public theorem win_200408_102000000020 : Winning 30 0x200408 0x102000000020 :=
  nodePacked 41 0 false
    [(0x1, .force 61 1 (.force 60 22 (.force 63 62 (.force 43 23 (.force 42 40 (.force 26 58 (.force 11 56 (.force 31 16 (.fork 15 7 47))))))))),
    (0x100004, .force 61 1 (.force 60 22 (.force 63 62 (.force 42 0 (.fork 43 23 40))))),
    (0x4fefe0dfff8ffb50, .force 60 22 (.force 1 61 (.force 0 2 (.force 42 63 (.fork 40 20 43))))),
    (0x8010010000000080, .force 1 61 (.force 2 0 (.force 6 14 (.force 9 12 (.force 8 11 (.force 25 57 (.force 42 59 (.fork 22 60 62)))))))),
    (0x400000, .force 1 61 (.force 0 2 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0xc0000000000, .force 1 61 (.force 2 0 (.force 6 14 (.force 9 12 (.force 25 57 (.force 29 17 (.force 22 60 (.force 28 19 (.force 31 30 (.force 16 26 (.fork 20 23 24))))))))))),
    (0x2000000000000000, .force 22 60 (.force 23 20 (.force 63 43 (.force 0 42 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))))]
    [1, 60] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200001_80000000450000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200001_8080000000440000,
     True.intro⟩

public theorem win_200408_202000000020 : Winning 30 0x200408 0x202000000020 :=
  nodePacked 0 1 false
    [(0x4fff50dcff0ffbd0, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))),
    (0x3000890100d00000, .force 2 1 (.force 14 6 (.force 42 63 (.force 26 58 (.force 38 50 (.force 4 55 (.force 12 8 (.force 51 25 (.fork 34 17 46))))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [1, 2, 33, 41, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_202000000022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_202000000024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_202200000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_222000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_242000000020,
     True.intro⟩

public theorem win_200408_402000000020 : Winning 30 0x200408 0x402000000020 :=
  nodePacked 0 1 false
    [(0x6, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0xfffb1dfff0ffbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x30000a0000900000, .force 2 1 (.force 14 6 (.force 42 63 (.force 26 58 (.force 50 38 (.force 18 34 (.fork 22 30 62))))))),
    (0x4000000000400000, .force 2 1 (.force 14 6 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 50 34 38)))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_442000000020,
     True.intro⟩

public theorem win_200408_802000000020 : Winning 30 0x200408 0x802000000020 :=
  nodePacked 42 0 false
    [(0x4000000000400082, .force 26 58 (.force 63 0 (.force 43 23 (.force 41 40 (.force 11 56 (.force 59 27 (.fork 8 9 25))))))),
    (0xfef70dfff1ffb54, .force 63 0 (.force 43 23 (.force 41 40 (.force 60 22 (.fork 61 1 62))))),
    (0x30100b0000800000, .force 0 63 (.force 2 1 (.force 14 6 (.force 26 58 (.force 38 50 (.force 46 34 (.fork 62 22 30)))))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000028_40100008400,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000028_1040100000400,
     True.intro⟩

public theorem win_200408_1002000000020 : Winning 30 0x200408 0x1002000000020 :=
  nodePacked 22 0 false
    [(0x1, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 30 18 (.force 46 14 (.force 29 12 (.fork 31 16 28)))))))))),
    (0x10020000000002, .force 23 20 (.force 63 43 (.force 42 0 (.force 26 58 (.force 18 30 (.force 16 31 (.force 2 62 (.force 14 6 (.fork 50 34 38))))))))),
    (0x4, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 0 (.force 26 58 (.force 30 18 (.force 46 14 (.force 29 12 (.fork 31 16 28)))))))))),
    (0x4eee71defb0f7bd0, .force 23 20 (.force 63 43 (.force 0 42 (.force 41 60 (.fork 1 2 61))))),
    (0x8c0000800000, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x8000000100000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))),
    (0x3100000000000000, .force 23 20 (.force 63 43 (.force 0 42 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9))))))))]
    [15, 20, 26] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000020010400000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000020010000100,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000020010000008,
     True.intro⟩

public theorem win_200408_2002000000020 : Winning 30 0x200408 0x2002000000020 :=
  nodePacked 0 1 false
    [(0x400006, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))))),
    (0x4ffd70defd0fdbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x30008b0100900000, .force 2 1 (.force 14 6 (.force 42 63 (.force 26 58 (.force 38 50 (.force 46 34 (.fork 62 22 30))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [13, 25, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_2002000002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_2002002000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_2042000000020,
     True.intro⟩

end TicTacToe.Qubic
