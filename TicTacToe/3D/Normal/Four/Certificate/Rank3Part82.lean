module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200408_4002000000020 : Winning 30 0x200408 0x4002000000020 :=
  nodePacked 0 1 false
    [(0x3010000000500086, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 8 59 (.force 9 11 (.fork 12 4 6)))))))))),
    (0x4febf0dbff8bfb50, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0xb0400040000, .force 2 1 (.force 6 14 (.force 42 63 (.force 22 62 (.force 20 23 (.force 38 54 (.force 58 26 (.force 4 55 (.fork 12 8 9))))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_4042000000020,
     True.intro⟩

public theorem win_200408_8002000000020 : Winning 30 0x200408 0x8002000000020 :=
  nodePacked 63 0 false
    [(0x1, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 31 16 (.force 15 47 (.fork 30 18 45))))))))),
    (0xff7d0ddff0ffbd2, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.fork 42 0 2))))),
    (0x6000200200400004, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 43 23 (.force 41 40 (.fork 11 7 56))))))),
    (0x1000030000100000, .force 43 23 (.force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 11 7 (.force 59 27 (.fork 8 9 25)))))))),
    (0x80000800000, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 11 7 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008001_2000441000,
     True.intro⟩

public theorem win_200408_10002000000020 : Winning 30 0x200408 0x10002000000020 :=
  nodePacked 0 1 false
    [(0x4000000000000006, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0xfeff0dfff8ffb50, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x30000b0000100000, .force 2 1 (.force 14 6 (.force 42 63 (.force 26 58 (.force 38 50 (.force 46 34 (.fork 62 22 30)))))))]
    [7, 22, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_100020000000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_10002000400020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_10042000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_8010002000000020,
     True.intro⟩

public theorem win_200408_20002000000020 : Winning 30 0x200408 0x20002000000020 :=
  nodePacked 0 1 false
    [(0x4fdf70deff0ffbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x30008b0100900000, .force 2 1 (.force 14 6 (.force 42 63 (.force 62 22 (.force 46 30 (.force 38 34 (.fork 26 50 58))))))),
    (0x400000, .force 2 1 (.force 6 14 (.force 9 12 (.force 11 8 (.force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))))))]
    [1, 2, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_20002000000022,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004008028_401040000000480),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_20042000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_8020002000000020,
     True.intro⟩

public theorem win_200408_40002000000020 : Winning 30 0x200408 0x40002000000020 :=
  nodePacked 0 1 false
    [(0x400006, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))))),
    (0x4fbf70deff0ffbd0, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))),
    (0x30008b0100900000, .force 2 1 (.force 14 6 (.force 42 63 (.force 26 58 (.force 38 50 (.force 62 22 (.fork 46 30 34))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_40042000000020,
     True.intro⟩

public theorem win_200408_80002000000020 : Winning 30 0x200408 0x80002000000020 :=
  nodePacked 0 1 false
    [(0x4000000000000006, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0xf7ff1dfff0ffbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x30000a0000900000, .force 2 1 (.force 14 6 (.force 42 63 (.force 26 58 (.force 38 50 (.force 46 34 (.fork 62 22 30))))))),
    (0x400000, .force 1 2 (.force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 8 9 (.force 43 40 (.fork 59 25 27)))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_80042000000020,
     True.intro⟩

public theorem win_200408_100002000000020 : Winning 30 0x200408 0x100002000000020 :=
  nodePacked 22 0 false
    [(0x1, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.force 30 18 (.force 31 16 (.fork 15 45 47))))))))),
    (0x6010020000000006, .force 23 20 (.force 63 43 (.force 42 0 (.force 26 58 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27)))))))),
    (0xeeef1dfff0ffbd0, .force 41 60 (.force 1 61 (.force 23 20 (.force 0 2 (.fork 63 42 43))))),
    (0xc0000800000, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x1001000000000000, .force 23 20 (.force 63 43 (.force 0 42 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9))))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000080010000100,
     True.intro⟩

public theorem win_200408_200002000000020 : Winning 30 0x200408 0x200002000000020 :=
  nodePacked 0 1 false
    [(0x6, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0x4dff70deff0ffbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x30008b0100900000, .force 2 1 (.force 14 6 (.force 42 63 (.force 26 58 (.force 38 50 (.force 46 34 (.fork 62 22 30))))))),
    (0x400000, .force 1 2 (.force 41 61 (.force 42 63 (.force 26 58 (.force 43 40 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_200042000000020,
     True.intro⟩

public theorem win_200408_400002000000020 : Winning 30 0x200408 0x400002000000020 :=
  nodePacked 22 0 false
    [(0x10000000002, .force 23 20 (.force 63 43 (.force 60 41 (.force 42 0 (.fork 62 2 61))))),
    (0x4bfff0dfff0ffbd0, .force 41 60 (.force 23 20 (.force 1 61 (.force 63 43 (.fork 0 2 42))))),
    (0xc0000800000, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x2000020000000000, .force 23 20 (.force 63 43 (.force 42 0 (.force 2 62 (.force 6 14 (.force 12 9 (.force 46 29 (.fork 38 34 54)))))))),
    (0x1000000000000000, .force 23 20 (.force 63 43 (.force 0 42 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9))))))))]
    [0, 2, 20] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000812000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000810020000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_281001_1000000810000100,
     True.intro⟩

public theorem win_200408_800002000000020 : Winning 30 0x200408 0x800002000000020 :=
  nodePacked 0 1 false
    [(0x4000000000000006, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0x7fff1dfff0ffbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x30000a0000900000, .force 2 1 (.force 14 6 (.force 42 63 (.force 26 58 (.force 38 50 (.force 46 34 (.fork 62 22 30))))))),
    (0x400000, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 2 1 (.fork 34 50 51))))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 11 52)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_800042000000020,
     True.intro⟩

public theorem win_200408_1000002000000020 : Winning 30 0x200408 0x1000002000000020 :=
  nodePacked 63 0 false
    [(0x6376725e73467356, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 7 11 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))))),
    (0xc0100808c098880, .force 0 42 (.force 23 43 (.force 2 1 (.force 6 14 (.force 22 20 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))),
    (0x10000100000, .force 43 23 (.force 0 42 (.force 2 1 (.force 6 14 (.force 9 12 (.force 11 8 (.force 15 7 (.force 47 31 (.force 39 35 (.fork 27 51 59)))))))))),
    (0x88080000800000, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 11 7 (.force 8 9 (.force 25 59 (.force 24 27 (.fork 56 40 41))))))))),
    (0x800100000000, .force 23 43 (.force 42 0 (.force 26 58 (.force 16 31 (.force 20 22 (.force 24 28 (.force 25 27 (.force 59 8 (.force 51 55 (.force 29 17 (.fork 12 38 46)))))))))))]
    [0, 42] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008001_8001000000440000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008001_8000002000440000,
     True.intro⟩

public theorem win_200408_2000002000000020 : Winning 30 0x200408 0x2000002000000020 :=
  nodePacked 15 0 false
    [(0x57e7735775172000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))))))),
    (0x80888888a880000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 42 63 (.force 22 62 (.force 60 41 (.force 26 58 (.fork 30 18 45))))))))))]
    [0, 1, 2, 4, 6, 7, 8, 9, 11, 12, 14, 22, 42, 52, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2000002000000021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2000002000000022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2000002000000024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2000002000000030,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208488_2000002000000860),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_20000020000000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2000002000000120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2000002000000220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2000002000000820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2000002000001020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2000002000004020,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208488_2000002000400820),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2000042000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_2010002000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208408_a000002000000020,
     True.intro⟩

public theorem win_200408_4000002000000020 : Winning 30 0x200408 0x4000002000000020 :=
  nodePacked 0 1 false
    [(0x400006, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))))),
    (0xfeff0dfff8ffb50, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x3000000000000080, .force 2 1 (.force 6 14 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))),
    (0x100b0000100000, .force 2 1 (.force 14 6 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 50 38 (.fork 18 33 34))))))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_4000042000000020,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040b_c000002000000024),
     True.intro⟩

public theorem win_200408_8000002000000020 : Winning 30 0x200408 0x8000002000000020 :=
  nodePacked 12 0 false
    [(0xca708869c878990, .force 6 9 (.force 2 14 (.force 1 0 (.force 41 61 (.force 22 60 (.force 62 42 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0x6110611061186006, .force 9 6 (.force 8 11 (.force 4 0 (.force 38 55 (.force 25 51 (.force 59 42 (.force 41 57 (.force 44 35 (.fork 60 28 22))))))))),
    (0x840100000000, .force 9 6 (.force 8 11 (.force 4 0 (.force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 20 23 (.force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.fork 50 14 49)))))))))))))),
    (0x40000000000000, .force 9 6 (.force 8 11 (.force 4 0 (.force 38 55 (.force 25 51 (.force 59 42 (.force 41 57 (.force 60 22 (.fork 44 28 35))))))))),
    (0x200000000000000, .force 6 9 (.force 2 14 (.force 1 0 (.force 41 61 (.force 22 60 (.force 62 42 (.force 38 54 (.force 51 25 (.fork 35 19 44)))))))))]
    [0, 6, 9, 22, 25, 35, 44, 38, 41, 51, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201408_8000002000000021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201408_8000002000000060,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201408_8000002000000060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201408_8000002000400020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201408_8000002000400020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201408_8000002800000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201408_8000002800000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201408_8000006000000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201408_8000006000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201408_8008002000000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201408_8008002000000020,
     True.intro⟩

public theorem win_2004000080_a000008 : Winning 30 0x2004000080 0xa000008 :=
  nodePacked 42 0 false
    [(0x8029808100218021, .force 22 52 (.force 2 62 (.force 18 30 (.force 50 34 (.force 10 58 (.fork 14 6 38)))))),
    (0x7bd67b5ef1de7b56, .force 58 10 (.force 32 47 (.force 48 15 (.force 63 53 (.fork 0 16 21))))),
    (0x400000000000400, .force 47 32 (.force 22 52 (.force 62 2 (.force 15 48 (.force 63 31 (.force 60 61 (.fork 30 18 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000080_a000800 : Winning 30 0x2004000080 0xa000800 :=
  nodePacked 42 0 false
    [(0x8021800180208021, .force 22 52 (.force 2 62 (.force 18 30 (.force 50 34 (.force 10 58 (.fork 14 6 38)))))),
    (0x73de73de71df735e, .force 10 58 (.force 15 48 (.force 0 5 (.force 47 32 (.fork 63 21 31))))),
    (0x400000000000400, .force 15 48 (.force 47 32 (.force 22 52 (.force 30 18 (.force 60 45 (.force 62 2 (.fork 63 31 61)))))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004200800_c000800080,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004200800_8000c000000080,
     True.intro⟩

public theorem win_2004000080_4a000000 : Winning 30 0x2004000080 0x4a000000 :=
  nodePacked 21 0 false
    [(0x8001840180018401, .force 5 53 (.force 4 6 (.force 22 52 (.force 23 20 (.fork 55 38 39))))),
    (0x7fde7bde31de7b5e, .force 31 16 (.force 5 53 (.force 15 48 (.force 63 47 (.fork 0 10 42))))),
    (0x20000000000020, .force 15 48 (.force 3 11 (.force 22 52 (.force 31 16 (.force 63 47 (.fork 23 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000080_2000a000000 : Winning 30 0x2004000080 0x2000a000000 :=
  nodePacked 38 0 false
    [(0xfd0ffd0ff11ffd0f, .force 22 52 (.force 6 54 (.force 4 5 (.force 39 36 (.fork 55 21 23))))),
    (0xa0009000a00030, .force 50 14 (.force 22 52 (.force 18 30 (.force 2 34 (.force 62 42 (.fork 54 6 58)))))),
    (0x50000000400040, .force 50 14 (.force 39 36 (.force 48 15 (.force 51 49 (.force 55 23 (.force 63 59 (.force 53 58 (.fork 21 4 5))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2004200080_e0000000400,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2004200080_70000000400,
     True.intro⟩

public theorem win_2004000080_20000a000000 : Winning 30 0x2004000080 0x20000a000000 :=
  nodePacked 21 0 false
    [(0xff0fdf1ff10fff0f, .force 5 53 (.force 4 6 (.force 22 52 (.force 23 20 (.fork 55 38 39))))),
    (0xd000c000d00050, .force 5 53 (.force 15 48 (.force 0 10 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 15 48 (.force 3 11 (.force 22 52 (.force 31 16 (.force 63 47 (.fork 23 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000080_1000000a000000 : Winning 30 0x2004000080 0x1000000a000000 :=
  nodePacked 38 0 false
    [(0x11, .force 15 48 (.force 3 11 (.force 14 50 (.force 12 13 (.force 6 9 (.force 22 54 (.force 30 18 (.fork 60 41 45)))))))),
    (0x1b0b0a000000ba0a, .force 39 36 (.force 55 23 (.force 4 21 (.force 6 5 (.force 22 54 (.force 30 18 (.force 14 50 (.force 62 46 (.fork 2 10 42))))))))),
    (0x4000400044464, .force 39 36 (.force 23 55 (.force 15 48 (.force 3 11 (.force 43 63 (.force 35 47 (.force 41 44 (.force 45 33 (.fork 60 22 30))))))))),
    (0xe4e0f59bf1fb0100, .force 15 48 (.force 3 11 (.force 14 50 (.force 12 13 (.force 6 9 (.force 10 2 (.fork 5 0 4)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000080_100000000a000000 : Winning 30 0x2004000080 0x100000000a000000 :=
  nodePacked 21 0 false
    [(0x8101840180018401, .force 5 53 (.force 4 6 (.force 38 55 (.force 52 22 (.fork 36 20 39))))),
    (0x6ece7bde71de7b5e, .force 31 16 (.force 5 53 (.force 15 48 (.force 63 47 (.fork 0 10 42))))),
    (0x20, .force 16 31 (.force 22 52 (.force 23 20 (.force 39 55 (.force 48 15 (.force 0 32 (.force 63 42 (.force 3 43 (.fork 18 30 33))))))))),
    (0x10000000000000, .force 16 31 (.force 48 15 (.force 0 32 (.force 53 5 (.fork 63 42 58))))),
    (0x20000000000000, .force 15 48 (.force 3 11 (.force 31 16 (.force 63 47 (.force 0 42 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
