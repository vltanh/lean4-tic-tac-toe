module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_2000010040 : Winning 30 0x29 0x2000010040 :=
  nodePacked 63 1 false
    [(0x5000070004700002, .force 23 43 (.force 15 10 (.force 7 11 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))),
    (0x4, .force 43 23 (.force 42 21 (.force 41 40 (.force 10 15 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x2ffff0df7b0eff90, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x80080800000, .force 21 42 (.force 10 15 (.force 1 2 (.force 41 61 (.force 9 13 (.force 25 57 (.force 29 17 (.force 8 11 (.fork 12 4 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000010200 : Winning 30 0x29 0x2000010200 :=
  nodePacked 63 1 false
    [(0x7000060100300006, .force 15 10 (.force 11 7 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))),
    (0xfff71deff0efdd0, .force 1 2 (.force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60))))),
    (0x880000c00000, .force 42 21 (.force 10 15 (.force 2 1 (.force 14 6 (.force 26 58 (.force 38 50 (.force 46 34 (.force 12 29 (.force 8 4 (.fork 25 51 59))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000010400 : Winning 30 0x29 0x2000010400 :=
  nodePacked 21 1 false
    [(0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0xffff8dfff0efbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xc000050000100000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0xc00000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.fork 12 4 6))))))),
    (0x3000020000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2000010402,
     True.intro⟩

public theorem win_29_2000011000 : Winning 30 0x29 0x2000011000 :=
  nodePacked 51 1 false
    [(0x7000700060006, .force 15 10 (.force 7 11 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47)))))),
    (0xfff0ffd0fff0efd0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x80000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.force 15 10 (.force 7 11 (.force 4 6 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))))))),
    (0x800000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 39 27 (.force 55 23 (.force 21 38 (.fork 63 42 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000018000 : Winning 30 0x29 0x2000018000 :=
  nodePacked 21 1 false
    [(0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 25 57 (.fork 29 17 46))))))))),
    (0xffe71defb0e7fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0008c0100d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x2000020000000000, .force 42 63 (.force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))))))]
    [1, 26, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2000018002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2004018000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1002000018000,
     True.intro⟩

public theorem win_29_2400000002 : Winning 30 0x29 0x2400000002 :=
  nodePacked 12 2 false
    [(0xffffffdbffffec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2400000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2400000042,
     True.intro⟩

public theorem win_29_2400000004 : Winning 30 0x29 0x2400000004 :=
  nodePacked 63 1 false
    [(0x77f3775077733312, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x8808b800840c0, .force 42 21 (.force 10 15 (.force 26 58 (.force 43 23 (.force 41 40 (.force 11 56 (.force 8 9 (.fork 59 25 27)))))))),
    (0x800000008008c00, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))))),
    (0x80000800000, .force 21 42 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 22 60 (.force 28 19 (.fork 31 30 47))))))))))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_2022000000000008,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_222000000000008,
     True.intro⟩

public theorem win_29_2400000010 : Winning 30 0x29 0x2400000010 :=
  nodePacked 41 1 false
    [(0x6, .force 10 15 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 11 56 (.force 9 8 (.force 12 6 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))))))),
    (0xffff0dbff1fffc0, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23))))),
    (0xf000040000200000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 25 57 (.force 26 56 (.force 27 24 (.force 51 39 (.fork 12 6 38))))))))),
    (0x90000c00000, .force 1 2 (.force 9 13 (.force 10 15 (.force 11 8 (.force 21 61 (.force 42 63 (.fork 26 56 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2400000040 : Winning 30 0x29 0x2400000040 :=
  nodePacked 60 1 false
    [(0x6, .force 41 22 (.force 40 20 (.force 10 15 (.force 42 43 (.force 26 58 (.force 11 56 (.force 8 9 (.force 12 4 (.force 44 28 (.force 38 35 (.fork 25 51 59))))))))))),
    (0x2fffd0d9ff0fff90, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x40000d0200900000, .force 1 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 45 30 (.force 61 29 (.fork 41 21 22))))))),
    (0x8000220000600000, .force 1 2 (.force 9 13 (.force 40 20 (.force 10 15 (.force 8 11 (.force 12 4 (.force 44 28 (.force 36 32 (.fork 24 48 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2400000200 : Winning 30 0x29 0x2400000200 :=
  nodePacked 63 1 false
    [(0x5000070000700006, .force 15 10 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x2ffff0dbff0ffdd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x80000800000, .force 1 2 (.force 21 42 (.force 41 61 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2400000400 : Winning 30 0x29 0x2400000400 :=
  nodePacked 63 1 false
    [(0x4, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))))),
    (0x2ffff0dbff0ffbd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x1000090000900000, .force 1 2 (.force 9 13 (.force 21 42 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))),
    (0x200000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))))),
    (0x4000060000400000, .force 1 2 (.force 9 13 (.force 23 43 (.force 6 12 (.force 7 4 (.force 39 55 (.force 15 11 (.force 27 51 (.fork 31 19 47)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_12000000000028,
     True.intro⟩

public theorem win_29_2400001000 : Winning 30 0x29 0x2400001000 :=
  nodePacked 63 1 false
    [(0x7000070000200006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0xffff0dbff1fefd0, .force 2 1 (.force 43 23 (.force 42 21 (.force 22 62 (.fork 41 40 60))))),
    (0x400000, .force 15 10 (.force 47 31 (.force 7 11 (.force 4 6 (.force 23 43 (.force 55 39 (.fork 21 38 42))))))),
    (0x80000800000, .force 1 2 (.force 21 42 (.force 41 61 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2400008000 : Winning 30 0x29 0x2400008000 :=
  nodePacked 21 1 false
    [(0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 25 57 (.fork 29 17 46))))))))),
    (0xffe78db7b0f7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000850080d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))]
    [1, 26, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2400008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2404008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1002400008000,
     True.intro⟩

public theorem win_29_4000000082 : Winning 30 0x29 0x4000000082 :=
  nodePacked 21 2 false
    [(0x7bde7b9f7bde7b54, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4000400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8000, .force 63 42 (.force 23 43 (.force 22 20 (.force 53 37 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x400800080010000, .force 37 53 (.force 15 10 (.force 26 48 (.force 63 42 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45)))))))),
    (0x40000000000, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45))))))))),
    (0x21000000000000, .force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 60 41 45)))))))),
    (0x8000000000000000, .force 15 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_6000000082,
     True.intro⟩

public theorem win_29_4000000084 : Winning 30 0x29 0x4000000084 :=
  nodePacked 21 1 false
    [(0x7bde7b9e7bde7b52, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x401002004008400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))))),
    (0x8000800180010000, .force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25)))))))),
    (0x40000000000, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45))))))))),
    (0x20000000000000, .force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000000090 : Winning 30 0x29 0x4000000090 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0xffff0bfff8fff40, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000000180 : Winning 30 0x29 0x4000000180 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xffff1bfff0ffe50, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000000280 : Winning 30 0x29 0x4000000280 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xffff0bfff8ffd50, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000000480 : Winning 30 0x29 0x4000000480 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x2fffe8b7ff0ffb50, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000150800d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000000880 : Winning 30 0x29 0x4000000880 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xffff1bfff0ff750, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000001080 : Winning 30 0x29 0x4000001080 :=
  nodePacked 21 1 false
    [(0x7bd27b9ef9de2b56, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x42580210401c400, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4002001080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000001080,
     True.intro⟩

public theorem win_29_4000002002 : Winning 30 0x29 0x4000002002 :=
  nodePacked 21 2 false
    [(0x7bde7b9efbde5bd4, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x8401840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000002004 : Winning 30 0x29 0x4000002004 :=
  nodePacked 21 1 false
    [(0x7bde7b9e7bde5bd2, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x8401840184010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000002010 : Winning 30 0x29 0x4000002010 :=
  nodePacked 21 1 false
    [(0x7bde7b9efbde5bc6, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x421802104018400, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000002080 : Winning 30 0x29 0x4000002080 :=
  nodePacked 21 1 false
    [(0x7bde7b9f7bde5b56, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421802084018400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000002100 : Winning 30 0x29 0x4000002100 :=
  nodePacked 21 1 false
    [(0x7000030000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xffff8bfff0fded0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 41 61 (.fork 26 48 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000002200 : Winning 30 0x29 0x4000002200 :=
  nodePacked 21 1 false
    [(0x7000030000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xffff8bfff0fddd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000002400 : Winning 30 0x29 0x4000002400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 15 11 (.force 31 47 (.fork 26 16 48)))))))),
    (0xffff8bfff0fdbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x5000030000d00000, .force 1 2 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 23 20 (.force 45 33 (.force 63 43 (.force 31 47 (.fork 26 16 48))))))))))),
    (0x8000000000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000004002 : Winning 30 0x29 0x4000004002 :=
  nodePacked 63 2 false
    [(0x800080000044, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x7fda3b9b7bde3b90, .force 21 42 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x8400, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 41 60 (.force 7 52 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.fork 33 32 45))))))))))),
    (0x21442400210000, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_1048000000000020,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_248000000000020,
     True.intro⟩

public theorem win_29_4000004004 : Winning 30 0x29 0x4000004004 :=
  nodePacked 6 1 false
    [(0xfffbffbffbff3302, .force 15 10 (.fork 7 4 11)),
    (0x8c00, .force 4 7 (.fork 12 8 9))]
    [4, 7, 26, 50] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1069_2000002282),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2000002012,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2002002002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2002000002002,
     True.intro⟩

public theorem win_29_4000004010 : Winning 30 0x29 0x4000004010 :=
  nodePacked 21 1 false
    [(0x7bda7b9e7bde3bc6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x421802180018400, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004000004010,
     True.intro⟩

public theorem win_29_4000004040 : Winning 30 0x29 0x4000004040 :=
  nodePacked 22 1 false
    [(0x6, .force 10 15 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63))))))))),
    (0xffbb8bfbb0fbf90, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x3000430040900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.fork 42 62 63)))))),
    (0xc000040000200000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45)))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_2002002020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_2002000002020,
     True.intro⟩

public theorem win_29_4000004200 : Winning 30 0x29 0x4000004200 :=
  nodePacked 21 1 false
    [(0x7bda7b9e7bde39d6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x421802180018400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8000040000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004000004200,
     True.intro⟩

public theorem win_29_4000004400 : Winning 30 0x29 0x4000004400 :=
  nodePacked 42 1 false
    [(0x2, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x5080090000d00010, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0x20000000040, .force 2 1 (.force 22 62 (.force 21 63 (.force 37 53 (.force 7 52 (.force 15 11 (.force 32 47 (.fork 48 16 26)))))))),
    (0x2f7bf0bffb0fbb80, .force 63 21 (.force 43 23 (.force 2 1 (.force 41 40 (.fork 22 60 62))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [2, 21, 26, 50] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2002022,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_40002002020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2002002020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2000002002020,
     True.intro⟩

public theorem win_29_4000004800 : Winning 30 0x29 0x4000004800 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 45 33 (.fork 15 10 30))))))),
    (0xffbb0bfbb1fb7d0, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23))))),
    (0x200000, .force 1 2 (.force 9 13 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))))))),
    (0xd0004d0040c00000, .force 10 15 (.force 1 2 (.force 13 9 (.force 21 61 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_4004004010,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_4000004004010,
     True.intro⟩

public theorem win_29_4000008002 : Winning 30 0x29 0x4000008002 :=
  nodePacked 12 2 false
    [(0xffffffbfffff6c04, .force 4 8 (.fork 6 7 9))]
    [4, 6, 7, 8, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000008042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000008082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000008102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000008202,
     True.intro⟩

public theorem win_29_4000008004 : Winning 30 0x29 0x4000008004 :=
  nodePacked 22 1 false
    [(0x6e4e6016fa0e7652, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63)))))))),
    (0x101008105010900, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.force 6 4 (.force 9 12 (.force 13 1 (.force 25 49 (.force 19 28 (.force 17 29 (.fork 51 34 35)))))))))))),
    (0x8000800000000000, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))))]
    [7, 20, 21, 23, 35, 37, 40, 41, 42, 43, 44, 52, 53, 55, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_2000001012,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_2000801002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_2000401002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_2000101002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_2100001002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_6000001002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_82000001002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_42000001002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_22000001002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_12000001002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_802000001002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_80002000001002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_40002000001002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_10002000001002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_8000002000001002,
     True.intro⟩

public theorem win_29_4000008010 : Winning 30 0x29 0x4000008010 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0xfffb1bbff0f7fc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0004c0400d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000008040 : Winning 30 0x29 0x4000008040 :=
  nodePacked 22 1 false
    [(0x600a200242027606, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63)))))))),
    (0xfd5dd9dbd9d0990, .force 1 2 (.force 13 9 (.force 41 60 (.force 21 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))),
    (0x8020002000200000, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))),
    (0x20000000000, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 37 53 (.force 52 7 (.force 60 40 (.force 48 56 (.fork 32 16 47)))))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_8000002000001020,
     True.intro⟩

public theorem win_29_4000008080 : Winning 30 0x29 0x4000008080 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 63 42 (.force 23 43 (.force 22 20 (.force 53 37 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0xfffb1bbff0f7f50, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0004c0400d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000008100 : Winning 30 0x29 0x4000008100 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0xfffd1bfbf0f7ed0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0000c0040d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x220000000000, .force 1 2 (.force 13 9 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000008200 : Winning 30 0x29 0x4000008200 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0xfff78bf7f0f7dd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xc000850080d00000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x1000020000000000, .force 1 2 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000008400 : Winning 30 0x29 0x4000008400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.force 51 59 (.force 34 17 (.force 35 19 (.force 33 32 (.fork 41 45 60))))))))))),
    (0xfff78bf7f0f7bd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000850080d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 20 23 (.force 52 7 (.force 60 40 (.force 48 56 (.fork 32 16 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400000a000 : Winning 30 0x29 0x400000a000 :=
  nodePacked 12 1 false
    [(0xffffffbfffff4c06, .force 4 8 (.fork 6 7 9))]
    [4, 6, 7, 8, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000a010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000a040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000a080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000a100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000a200,
     True.intro⟩

public theorem win_29_400000c000 : Winning 30 0x29 0x400000c000 :=
  nodePacked 12 1 false
    [(0xfffbffbffbff2c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 50] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_400000c042),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000c200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400400c000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400400000c000,
     True.intro⟩

public theorem win_29_4000018000 : Winning 30 0x29 0x4000018000 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 33 45 (.force 48 18 (.force 56 52 (.force 24 8 (.force 36 12 (.fork 32 44 47))))))))))),
    (0xfffd0bfbf1e7fd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23))))),
    (0x200000, .force 1 2 (.force 9 13 (.force 12 6 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 33 49 (.force 45 37 (.force 18 48 (.force 26 30 (.force 24 27 (.force 56 11 (.fork 8 4 40))))))))))))))),
    (0xc0000d0000c00000, .force 1 2 (.force 13 9 (.force 21 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0x1000200040000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 25 57 (.force 42 59 (.fork 21 61 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000048000 : Winning 30 0x29 0x4000048000 :=
  nodePacked 21 1 false
    [(0x2, .force 53 37 (.force 63 42 (.force 23 43 (.force 20 22 (.force 40 60 (.force 48 58 (.force 32 16 (.force 36 44 (.force 12 24 (.fork 4 8 52)))))))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 41 60 (.force 1 61 (.force 9 13 (.fork 6 4 12))))))))),
    (0xfff78bf7f0b7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000850080d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 20 23 (.force 52 7 (.force 60 40 (.force 48 56 (.fork 32 16 47))))))))),
    (0x2000000000000000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 41 60 (.force 1 2 (.force 9 13 (.fork 6 4 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000088000 : Winning 30 0x29 0x4000088000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0xfffd1bfbf077fd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0000c0040d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x220000000000, .force 1 2 (.force 13 9 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000108000 : Winning 30 0x29 0x4000108000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 29 25 (.force 12 46 (.force 6 9 (.fork 4 7 8))))))))))),
    (0xdddddd9fddcd5dd0, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x202200022022200, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 52 7 (.force 60 41 (.force 48 56 (.fork 32 16 47)))))))),
    (0x20022000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000408000 : Winning 30 0x29 0x4000408000 :=
  nodePacked 48 1 false
    [(0xffb2ffb0edb07f90, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x12080000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x900000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 21 53 (.fork 41 45 61))))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 6, 16, 17, 18, 33, 34, 51, 54] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000004400002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000004400004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000004440000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000004400010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000004400020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000004400040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000004400200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000004400400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000004408000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000044400000,
     True.intro⟩

public theorem win_29_4000808000 : Winning 30 0x29 0x4000808000 :=
  nodePacked 21 1 false
    [(0x6, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 29 25 (.force 12 46 (.force 6 9 (.fork 4 7 8))))))))))),
    (0xfff70bf7f0f7fd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0008d0080500000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x2000020000000000, .force 1 2 (.force 13 9 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4001008000 : Winning 30 0x29 0x4001008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0xfffb1bbfe0f7fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0004c0400d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4002008000 : Winning 30 0x29 0x4002008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xffffffbffdff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4002008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4002008200,
     True.intro⟩

public theorem win_29_4004008000 : Winning 30 0x29 0x4004008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfffaff9ffbff0d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 14, 37, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4004008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4004008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400400c000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_6004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1004004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4004004008000,
     True.intro⟩

public theorem win_29_4008008000 : Winning 30 0x29 0x4008008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfff7ff3ff7ff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 39, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4008008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4008008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_c008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8004008008000,
     True.intro⟩

public theorem win_29_4010008000 : Winning 30 0x29 0x4010008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0xfff70bf6f8f7fd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0008d0080500000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4020008000 : Winning 30 0x29 0x4020008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x4fffb0bbdf0f7fd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x90004d0400d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4040000002 : Winning 30 0x29 0x4040000002 :=
  nodePacked 21 2 false
    [(0x7bde7b9ebbde7bd4, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 41 45 60))))))))))),
    (0x8401840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4040000004 : Winning 30 0x29 0x4040000004 :=
  nodePacked 21 1 false
    [(0x7bde7b9e3bde7bd2, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x8400, .force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.force 7 52 (.force 41 60 (.force 45 33 (.force 1 61 (.force 9 13 (.fork 6 4 12)))))))))),
    (0x8401840184010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4040000010 : Winning 30 0x29 0x4040000010 :=
  nodePacked 21 1 false
    [(0x7bde7b9ebbde7bc6, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x421802104018400, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4040000040 : Winning 30 0x29 0x4040000040 :=
  nodePacked 22 1 false
    [(0xc0001d0800b00002, .force 41 60 (.force 15 10 (.force 7 11 (.force 37 52 (.force 33 45 (.fork 48 18 26)))))),
    (0x4, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0x2fffe0b7bf0fff90, .force 60 41 (.force 20 40 (.force 21 23 (.force 42 63 (.fork 2 1 62))))),
    (0x1000020000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4040000200 : Winning 30 0x29 0x4040000200 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xffff0bfbf8ffdd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4040000400 : Winning 30 0x29 0x4040000400 :=
  nodePacked 21 1 false
    [(0x2000000000004046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0xffff0bfbf8fbb90, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4040001000 : Winning 30 0x29 0x4040001000 :=
  nodePacked 51 1 false
    [(0x5000700070006, .force 35 19 (.force 15 10 (.force 7 11 (.force 39 27 (.force 43 47 (.fork 23 55 63)))))),
    (0xfff2ffb0bff0efd0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 15 10 (.force 17 34 (.force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63))))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
