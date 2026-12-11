module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1029_401000004008000 : Winning 29 0x1029 0x401000004008000 :=
  nodePacked 37 1 false
    [(0x8ce88cf88ef0990, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7)),
    (0x40, .force 8 4 (.force 1 2 (.force 13 9 (.force 25 49 (.force 42 59 (.fork 21 53 63)))))),
    (0x200, .force 2 1 (.force 4 8 (.force 7 6 (.force 22 52 (.force 42 62 (.fork 21 53 63)))))),
    (0x8000000000000000, .force 53 21 (.force 6 9 (.fork 4 7 8)))]
    [10, 42, 53] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8400040000000401,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8400040004000001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8420040000000001,
     True.intro⟩

public theorem win_1029_401002000008000 : Winning 29 0x1029 0x401002000008000 :=
  nodePacked 26 1 false
    [(0x8ce8ccf88ef0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7))]
    [6, 9, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8020040000000041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8020040000000041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8420040000000001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8021040000000001,
     True.intro⟩

public theorem win_1029_401040000000400 : Winning 29 0x1029 0x401040000000400 :=
  nodePacked 26 1 false
    [(0x8ce88ef88efe006, .force 6 9 (.fork 4 7 8)),
    (0x7310731073100990, .force 9 6 (.fork 1 13 2))]
    [6, 9, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8020002000000060,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8020002000000060,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8420002000000020,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8021002000000020,
     True.intro⟩

public theorem win_1029_421000000000400 : Winning 29 0x1029 0x421000000000400 :=
  nodePacked 63 1 false
    [(0x8ce88ef88ef8990, .force 1 2 (.fork 9 6 13)),
    (0x7310731073106006, .force 4 8 (.fork 6 9 7)),
    (0x4000040, .force 42 21 (.force 46 29 (.force 38 34 (.force 8 4 (.fork 25 51 59))))),
    (0x200, .force 42 21 (.force 43 23 (.force 41 40 (.force 2 1 (.fork 22 60 62)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006410000_840180008000,
     True.intro⟩

public theorem win_1029_801000000008040 : Winning 29 0x1029 0x801000000008040 :=
  nodePacked 37 1 false
    [(0x7756bb9bdddd6e86, .force 21 53 (.force 63 42 (.force 29 46 (.force 4 8 (.force 25 17 (.fork 38 51 55)))))),
    (0x88404422020110, .force 1 2 (.force 13 9 (.force 21 53 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))))),
    (0x8020040000200000, .force 1 2 (.force 13 9 (.force 4 8 (.force 25 49 (.force 51 38 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 41))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_801000000008200 : Winning 29 0x1029 0x801000000008200 :=
  nodePacked 37 1 false
    [(0xf6020b0000000006, .force 4 8 (.force 7 6 (.force 52 22 (.force 36 20 (.force 38 39 (.fork 21 53 55)))))),
    (0x1dcf0dfff8f6dd0, .force 1 2 (.force 21 53 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))),
    (0x500000, .force 4 8 (.force 21 53 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46)))))),
    (0x20000000200000, .force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 44 28 (.force 40 20 (.force 32 36 (.force 42 47 (.fork 2 1 62))))))))),
    (0x40000000000, .force 1 2 (.force 21 53 (.force 41 61 (.force 22 60 (.force 52 7 (.force 20 23 (.fork 4 8 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_801000004008000 : Winning 29 0x1029 0x801000004008000 :=
  nodePacked 37 1 false
    [(0x2246, .force 4 8 (.force 21 53 (.force 38 55 (.force 39 36 (.force 25 51 (.force 63 42 (.fork 29 17 46))))))),
    (0xf7feffdffbff4d90, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_801002000008000 : Winning 29 0x1029 0x801002000008000 :=
  nodePacked 26 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xf7feffdffbff4d90, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 63 21 (.force 43 23 (.force 46 29 (.force 38 34 (.force 25 51 (.fork 41 40 57))))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000000000000844 : Winning 29 0x1029 0x8000000000000844 :=
  nodePacked 48 1 false
    [(0x6efeeeeeeeeea282, .force 16 32 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60))))),
    (0x1100110110110010, .force 24 36 (.force 15 10 (.force 14 13 (.force 26 37 (.force 38 50 (.fork 25 27 51)))))),
    (0x4100, .force 10 15 (.force 16 32 (.force 24 36 (.force 28 20 (.force 44 60 (.force 18 33 (.force 19 17 (.force 25 22 (.fork 51 35 38))))))))),
    (0x1001000000, .force 33 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.fork 15 10 14)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2022240000000000,
     True.intro⟩

public theorem win_1029_8000000000000a04 : Winning 29 0x1029 0x8000000000000a04 :=
  nodePacked 22 1 false
    [(0x6cfeeceee8aee4c2, .force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))),
    (0x110, .force 10 15 (.force 60 41 (.force 20 40 (.force 21 23 (.force 28 44 (.force 25 19 (.force 17 29 (.fork 51 34 38)))))))),
    (0x1300131117010000, .force 4 8 (.force 10 15 (.force 7 6 (.force 37 52 (.force 21 53 (.force 55 38 (.fork 23 20 39))))))),
    (0x1000000100000, .force 4 8 (.force 10 15 (.force 6 7 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000000080008400 : Winning 29 0x1029 0x8000000080008400 :=
  nodePacked 47 1 false
    [(0xcef0cef0cef0990, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7))]
    [6, 9] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_19828_1000100000681),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19828_1000100000681),
     True.intro⟩

public theorem win_1029_8000004000000210 : Winning 29 0x1029 0x8000004000000210 :=
  nodePacked 21 1 false
    [(0x46, .force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0x7100020000000080, .force 1 2 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 49 17 (.fork 13 14 25))))))),
    (0xedefd9ffbdf2100, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))),
    (0x400cc00, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 22 23 60))))))))),
    (0x21002000000000, .force 1 2 (.force 15 10 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 16 24 (.force 26 31 (.fork 11 7 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000004000000300 : Winning 29 0x1029 0x8000004000000300 :=
  nodePacked 60 1 false
    [(0x6202242240200006, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 7 6 (.fork 15 10 11))))))),
    (0x99cd99dbf9f6090, .force 1 2 (.force 41 22 (.force 21 61 (.force 37 53 (.force 45 33 (.fork 15 10 30)))))),
    (0x40000000008040, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.fork 48 24 56))))))),
    (0x800, .force 10 15 (.force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 6 7 (.fork 2 1 14)))))))),
    (0x400000, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 2 1 (.force 10 15 (.fork 6 7 14)))))))),
    (0x20000000000, .force 20 40 (.force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))))),
    (0x421000000000000, .force 1 2 (.force 41 22 (.force 61 21 (.force 15 10 (.force 11 7 (.force 45 30 (.fork 13 14 29)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_1080040000800080,
     True.intro⟩

public theorem win_1029_8000004000000600 : Winning 29 0x1029 0x8000004000000600 :=
  nodePacked 60 1 false
    [(0x6e6eeeaeeecfe8c6, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x100010000010, .force 1 2 (.force 41 22 (.force 21 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))),
    (0x101011101100000, .force 2 1 (.force 22 41 (.force 42 62 (.force 8 4 (.force 25 59 (.fork 28 19 44)))))),
    (0x90000000200000, .force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_1080040000800080,
     True.intro⟩

public theorem win_1029_8000800000008400 : Winning 29 0x1029 0x8000800000008400 :=
  nodePacked 31 1 false
    [(0xcef0cef0cef6006, .force 6 9 (.fork 4 7 8)),
    (0x7310731073100990, .force 9 6 (.fork 1 13 2))]
    [9, 6] (by decide +kernel)
    ⟨moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19488_1000100000861),
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_19488_1000100000861),
     True.intro⟩

public theorem win_1029_8001000000000042 : Winning 29 0x1029 0x8001000000000042 :=
  nodePacked 25 2 false
    [(0x80008800800cd94, .force 51 38 (.force 17 34 (.force 21 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x73d6f03ff1ff2200, .force 8 4 (.force 15 10 (.force 11 7 (.force 59 42 (.force 27 43 (.fork 51 38 39)))))),
    (0x30004000000, .force 8 4 (.force 15 10 (.force 11 7 (.force 51 38 (.force 27 39 (.fork 59 42 43)))))),
    (0x4000000000, .force 8 4 (.force 10 15 (.force 9 11 (.force 41 57 (.force 22 60 (.force 19 28 (.force 42 59 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 26 30 58))))))))))),
    (0x40000000000, .force 15 10 (.force 7 11 (.force 51 38 (.force 19 35 (.force 22 28 (.force 37 52 (.fork 13 14 49))))))),
    (0x8000000000000, .force 8 4 (.force 10 15 (.force 9 11 (.force 41 57 (.force 60 22 (.force 40 20 (.fork 42 43 59)))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_1048000000000480,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_1208000000000480,
     True.intro⟩

public theorem win_1029_8001000000000280 : Winning 29 0x1029 0x8001000000000280 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 35 19 (.force 33 32 (.force 41 44 (.fork 37 45 53)))))))),
    (0x88810c802880010, .force 15 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))),
    (0x356ed37fd57e040, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x100, .force 1 2 (.force 10 15 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 44 28 (.force 32 36 (.fork 37 47 53))))))))),
    (0xc00, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 44 28 (.force 38 35 (.fork 4 8 55))))))),
    (0x20000000000, .force 4 8 (.force 2 1 (.force 10 15 (.force 14 6 (.force 38 55 (.force 26 50 (.force 31 16 (.force 42 58 (.force 53 37 (.force 34 46 (.fork 51 17 25))))))))))),
    (0x400000000000000, .force 53 37 (.force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_8021000000000280,
     True.intro⟩

public theorem win_1029_8001000000008040 : Winning 29 0x1029 0x8001000000008040 :=
  nodePacked 25 1 false
    [(0x6, .force 51 38 (.force 17 34 (.force 21 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x7b903b9979b90990, .force 1 2 (.force 13 9 (.force 51 38 (.force 17 34 (.fork 49 33 37))))),
    (0x46404600066600, .force 2 1 (.force 8 4 (.force 42 59 (.force 22 62 (.force 28 19 (.fork 60 41 44)))))),
    (0x40000400000, .force 4 8 (.force 1 2 (.force 9 13 (.force 41 57 (.force 21 61 (.fork 38 51 55)))))),
    (0x8000000000000, .force 8 4 (.force 1 2 (.force 9 13 (.force 41 57 (.force 60 22 (.force 40 20 (.fork 42 43 59)))))))]
    [26, 31, 37, 47, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_1008000002001400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_1008000010001400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_1008004000001400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_1008100000001400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_1048000000001400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_1208000000001400,
     True.intro⟩

public theorem win_1029_8001000004008000 : Winning 29 0x1029 0x8001000004008000 :=
  nodePacked 37 1 false
    [(0x8ce0ccf08ef0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7)),
    (0x40, .force 1 2 (.force 13 9 (.force 25 49 (.force 51 38 (.force 17 34 (.fork 21 29 53)))))),
    (0x200, .force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 20 40 (.fork 21 23 53)))))),
    (0x400000000000000, .force 53 21 (.force 6 9 (.fork 4 7 8)))]
    [31, 47, 53] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8001040100000001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8001040000010001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8021040000000001,
     True.intro⟩

public theorem win_1029_8001000080008000 : Winning 29 0x1029 0x8001000080008000 :=
  nodePacked 47 1 false
    [(0x8ce0ccf08ef0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7))]
    [6, 9, 26, 37, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19028_8001000100000041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_19028_8001000100000041,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19028_8001040100000001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19028_8001000100200001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19028_8021000100000001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19028_8401000100000001,
     True.intro⟩

public theorem win_1029_8001002000008000 : Winning 29 0x1029 0x8001002000008000 :=
  nodePacked 26 1 false
    [(0x8ce0ccf08ef0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7))]
    [6, 9, 31, 47, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8001040000000041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8001040000000041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8001040000010001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8001040100000001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8401040000000001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8021040000000001,
     True.intro⟩

public theorem win_1029_8001800000008000 : Winning 29 0x1029 0x8001800000008000 :=
  nodePacked 31 1 false
    [(0x8ce0ccf08ef0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7))]
    [6, 9, 26, 37, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_19408_8001000100000041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_8001000100000041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_8001000100200001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_8001040100000001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_8401000100000001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_8021000100000001,
     True.intro⟩

public theorem win_1029_8021000000000040 : Winning 29 0x1029 0x8021000000000040 :=
  nodePacked 58 1 false
    [(0x6004, .force 10 15 (.force 8 4 (.force 11 9 (.force 26 42 (.force 56 41 (.force 40 24 (.force 60 20 (.force 57 59 (.force 51 54 (.force 34 17 (.force 35 19 (.force 32 33 (.fork 44 28 36))))))))))))),
    (0x7bdeffffffff0990, .force 1 2 (.force 13 9 (.fork 15 10 14)))]
    [1, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182600000_842010800000,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182600000_842010080000,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182620000_842020090000),
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182600000_842004080000,
     True.intro⟩

public theorem win_1029_8021000000000400 : Winning 29 0x1029 0x8021000000000400 :=
  nodePacked 58 1 false
    [(0x8ce8cef8cef8990, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7))]
    [9, 6] (by decide +kernel)
    ⟨moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182620000_842020090000),
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182620000_842020090000),
     True.intro⟩

public theorem win_1029_8080004000000010 : Winning 29 0x1029 0x8080004000000010 :=
  nodePacked 21 1 false
    [(0x2246, .force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0x7777ffbfffdfcd80, .force 1 2 (.fork 9 6 13))]
    [51, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_8088004000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_8880004000000010,
     True.intro⟩

public theorem win_1029_8401000000000040 : Winning 29 0x1029 0x8401000000000040 :=
  nodePacked 53 1 false
    [(0x4406, .force 4 8 (.force 21 37 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 35 19 (.force 33 32 (.force 41 44 (.force 40 43 (.fork 60 20 22))))))))))),
    (0x7bdeffffffff0990, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0x2200, .force 4 8 (.force 1 2 (.force 21 37 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))),
    (0x8000, .force 4 8 (.force 1 2 (.force 13 9 (.force 37 21 (.force 25 49 (.force 51 38 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 41)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8401000000000400 : Winning 29 0x1029 0x8401000000000400 :=
  nodePacked 53 1 false
    [(0x8ce88ef88ef8990, .force 1 2 (.fork 9 6 13)),
    (0x7310731073106006, .force 4 8 (.fork 6 9 7)),
    (0x40, .force 21 37 (.force 4 8 (.force 38 55 (.force 51 25 (.force 35 19 (.force 34 17 (.force 33 32 (.force 41 44 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))))))),
    (0x200, .force 21 37 (.force 1 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 40 20 (.force 36 32 (.force 38 35 (.force 42 43 (.force 34 46 (.fork 51 17 25)))))))))))]
    [26, 42] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_102610000_842080008000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_102610000_8000842080000000,
     True.intro⟩

public theorem win_1029_8401000000008000 : Winning 29 0x1029 0x8401000000008000 :=
  nodePacked 53 1 false
    [(0x8ce0ccf08ef0d90, .force 1 2 (.fork 9 6 13)),
    (0x7310731073106006, .force 4 8 (.fork 6 9 7)),
    (0x4000040, .force 37 21 (.force 4 8 (.force 1 2 (.force 13 9 (.force 25 49 (.force 51 38 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 41))))))))))),
    (0x200, .force 37 21 (.force 1 2 (.force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 49 13 (.force 17 33 (.fork 51 34 38)))))))))))]
    [31, 37, 47] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_102610000_842004000400,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_102610000_1842004000000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_102610000_400842004000000,
     True.intro⟩

public theorem win_1049_4000a80 : Winning 29 0x1049 0x4000a80 :=
  nodePacked 41 1 false
    [(0xedb7edb7f9b7e036, .force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25)))),
    (0x400400, .force 8 4 (.force 1 2 (.force 21 61 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))),
    (0x248104802080000, .force 1 2 (.force 21 61 (.force 63 42 (.force 22 60 (.fork 23 20 43))))),
    (0x1000000000000000, .force 1 2 (.force 21 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208409_40000001b0,
     True.intro⟩

public theorem win_1049_4008280 : Winning 29 0x1049 0x4008280 :=
  nodePacked 22 1 false
    [(0xedb6ed97f0b76d36, .force 38 54 (.force 51 25 (.force 35 19 (.fork 41 44 60)))),
    (0x24810480b080000, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43))))),
    (0x1000020000000000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.fork 38 51 54)))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208029_4002001410,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208029_8000002001410,
     True.intro⟩

public theorem win_1049_4200210 : Winning 29 0x1049 0x4200210 :=
  nodePacked 38 1 false
    [(0xedb7edbf6996eda6, .force 22 54 (.force 25 51 (.force 28 19 (.fork 60 41 44)))),
    (0x208000000080000, .force 2 1 (.force 22 54 (.force 42 62 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 60))))))),
    (0x1040100010400000, .force 51 25 (.force 17 34 (.force 19 35 (.force 1 2 (.force 33 49 (.fork 18 16 48)))))),
    (0x2000000, .force 2 1 (.force 22 54 (.force 42 62 (.force 46 34 (.force 41 60 (.force 43 40 (.fork 63 23 29))))))),
    (0x20000000000, .force 1 2 (.force 54 22 (.force 51 25 (.force 57 60 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48))))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208029_24800000402,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208029_124000000402,
     True.intro⟩

public theorem win_1049_4200300 : Winning 29 0x1049 0x4200300 :=
  nodePacked 10 1 false
    [(0x2, .force 14 2 (.fork 15 5 13)),
    (0xffffffff7bdea8b0, .fork 2 1 14)]
    [2, 14, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1069_42000000212,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1069_42000000282,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1069_42100000202,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1069_842000000202,
     True.intro⟩

public theorem win_1049_10080202 : Winning 29 0x1049 0x10080202 :=
  nodePacked 22 2 false
    [(0x7f0ff3bfee06c084, .force 4 8 (.force 38 54 (.force 21 55 (.force 23 20 (.fork 63 42 43))))),
    (0x40000000d10, .force 38 54 (.force 41 60 (.force 35 44 (.force 51 25 (.force 34 17 (.force 33 32 (.force 18 48 (.force 26 30 (.fork 50 2 14))))))))),
    (0x80e0004000810000, .force 4 8 (.force 60 41 (.force 20 40 (.force 52 36 (.fork 7 5 37))))),
    (0x10080001300000, .force 4 8 (.force 5 7 (.force 10 15 (.force 2 14 (.force 38 54 (.force 42 62 (.force 51 25 (.fork 34 17 46))))))))]
    [5, 13] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208029_80010444,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208029_80014404,
     True.intro⟩

public theorem win_1049_10080204 : Winning 29 0x1049 0x10080204 :=
  nodePacked 22 1 false
    [(0xecefe0ceeca7e002, .force 60 41 (.force 20 40 (.force 4 8 (.force 52 36 (.fork 7 5 37))))),
    (0x10003000100db0, .force 41 60 (.force 38 54 (.force 51 25 (.force 34 17 (.force 42 46 (.force 43 40 (.fork 63 21 23))))))),
    (0x13001f0103000000, .force 38 54 (.force 4 8 (.force 7 5 (.force 21 55 (.force 52 37 (.fork 20 23 36))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_10080210 : Winning 29 0x1049 0x10080210 :=
  nodePacked 22 1 false
    [(0x40000000006, .force 38 54 (.force 41 60 (.force 35 44 (.force 51 25 (.force 34 17 (.force 33 32 (.force 37 45 (.force 36 39 (.fork 48 18 24))))))))),
    (0x4ffff1ffef07eda0, .force 1 2 (.force 41 60 (.force 21 61 (.force 63 42 (.fork 23 20 43))))),
    (0xb0000a0000b00000, .force 2 1 (.force 38 54 (.force 42 62 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_10080220 : Winning 29 0x1049 0x10080220 :=
  nodePacked 22 1 false
    [(0x8000040000000004, .force 60 41 (.force 4 8 (.force 38 54 (.force 21 55 (.fork 20 23 40))))),
    (0x4ffff1ffef07ed90, .force 1 2 (.force 41 60 (.force 21 61 (.force 63 42 (.fork 23 20 43))))),
    (0x20000a0000b00000, .force 8 4 (.force 38 54 (.force 25 51 (.force 42 59 (.fork 2 1 62))))),
    (0x1000000000000000, .force 38 54 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 2 1 62)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208029_80010444,
     True.intro⟩

public theorem win_1049_10080280 : Winning 29 0x1049 0x10080280 :=
  nodePacked 22 1 false
    [(0x40000000006, .force 4 8 (.force 60 41 (.force 38 54 (.force 21 55 (.fork 20 23 40))))),
    (0x4ffff1ffef07ed30, .force 41 60 (.force 1 2 (.force 21 61 (.force 63 42 (.fork 23 20 43))))),
    (0xb0000a0000b00000, .force 8 4 (.force 2 1 (.force 42 62 (.force 25 59 (.fork 38 51 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_10080300 : Winning 29 0x1049 0x10080300 :=
  nodePacked 22 1 false
    [(0x6, .force 41 60 (.force 38 54 (.force 51 25 (.force 34 17 (.force 42 46 (.force 43 40 (.fork 63 21 23))))))),
    (0x47fff1ffed07e0b0, .force 1 2 (.force 41 60 (.force 21 61 (.force 63 42 (.fork 23 20 43))))),
    (0xb8000a0000b00000, .force 2 1 (.force 38 54 (.force 42 62 (.force 34 46 (.fork 51 17 25))))),
    (0x40002000000, .force 2 1 (.force 10 14 (.force 5 15 (.force 7 4 (.force 37 52 (.force 21 53 (.force 20 23 (.fork 60 40 41))))))))]
    [10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208029_80010e00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208029_80010d00,
     True.intro⟩

public theorem win_1049_10080600 : Winning 29 0x1049 0x10080600 :=
  nodePacked 22 1 false
    [(0x40000000006, .force 8 4 (.force 38 54 (.force 25 51 (.force 60 41 (.force 40 20 (.force 24 56 (.force 26 27 (.force 18 30 (.fork 48 33 36))))))))),
    (0x4848004002002030, .force 1 2 (.force 41 60 (.force 21 61 (.force 63 42 (.fork 23 20 43))))),
    (0xb7b7fbbfedb7c880, .force 8 4 (.force 2 1 (.force 42 62 (.force 25 59 (.fork 38 51 54)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208029_80010e00,
     True.intro⟩

public theorem win_1049_10084200 : Winning 29 0x1049 0x10084200 :=
  nodePacked 22 1 false
    [(0x40000000006, .force 4 8 (.force 38 54 (.force 21 55 (.force 60 41 (.fork 20 23 40))))),
    (0x4ffff1ffef07adb0, .force 41 60 (.force 1 2 (.force 21 61 (.force 63 42 (.fork 23 20 43))))),
    (0xb0000a0000b00000, .force 8 4 (.force 2 1 (.force 42 62 (.force 25 59 (.fork 38 51 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_10088200 : Winning 29 0x1049 0x10088200 :=
  nodePacked 22 1 false
    [(0x40000000006, .force 4 8 (.force 38 54 (.force 21 55 (.force 60 41 (.fork 20 23 40))))),
    (0x4fffd1ffaf076db0, .force 41 60 (.force 1 2 (.force 21 61 (.force 63 42 (.fork 23 20 43))))),
    (0xb0002a0040b00000, .force 8 4 (.force 2 1 (.force 42 62 (.force 25 59 (.fork 38 51 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_10480200 : Winning 29 0x1049 0x10480200 :=
  nodePacked 25 1 false
    [(0xe4a6, .force 8 4 (.force 42 59 (.force 21 63 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 51 38 (.force 17 34 (.force 21 29 (.force 1 2 (.force 61 41 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))),
    (0xffffffffedb70800, .force 2 1 (.force 4 8 (.force 10 14 (.fork 5 7 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_12080200 : Winning 29 0x1049 0x12080200 :=
  nodePacked 22 1 false
    [(0x6, .force 4 8 (.force 38 54 (.force 21 55 (.force 23 20 (.fork 63 42 43))))),
    (0x20000000000e5b0, .force 41 60 (.force 1 2 (.force 21 61 (.force 23 20 (.fork 63 42 43))))),
    (0xfdfffdffedb70800, .force 2 1 (.force 10 14 (.force 5 15 (.fork 4 7 8))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208029_40084010400,
     True.intro⟩

public theorem win_1049_810000202 : Winning 29 0x1049 0x810000202 :=
  nodePacked 38 2 false
    [(0x57f7b9b3cddfcc84, .force 8 4 (.force 25 51 (.force 42 59 (.force 63 21 (.fork 46 29 34))))),
    (0x110, .force 22 54 (.force 60 41 (.force 20 40 (.force 21 23 (.force 42 63 (.force 34 46 (.fork 51 17 25))))))),
    (0x20000200000, .force 4 8 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.force 42 58 (.force 34 46 (.fork 51 17 25)))))))),
    (0xa808440422000000, .force 4 8 (.force 22 54 (.force 21 55 (.force 20 23 (.fork 60 40 41)))))]
    [5, 13] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208029_180000e00,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208029_180000d00,
     True.intro⟩

public theorem win_1049_810000204 : Winning 29 0x1049 0x810000204 :=
  nodePacked 22 1 false
    [(0x7f0ff3b7ee0ee0a2, .force 38 54 (.force 4 8 (.force 21 55 (.force 23 20 (.fork 63 42 43))))),
    (0x10000000000d10, .force 41 60 (.force 38 54 (.force 51 25 (.force 34 17 (.force 42 46 (.force 43 40 (.fork 63 21 23))))))),
    (0x80e00c4001b10000, .force 4 8 (.force 7 5 (.force 37 52 (.force 41 60 (.force 33 45 (.force 48 18 (.fork 15 11 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_810000220 : Winning 29 0x1049 0x810000220 :=
  nodePacked 38 1 false
    [(0x30c0020000400c04, .force 8 4 (.force 25 51 (.force 42 59 (.force 63 21 (.fork 46 29 34))))),
    (0x200110, .force 1 2 (.force 22 54 (.force 41 60 (.force 51 25 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.fork 48 18 24))))))))),
    (0xcf3ffdb7ef9fe080, .force 1 2 (.force 4 8 (.force 21 55 (.force 41 61 (.fork 22 54 60)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208029_180000e00,
     True.intro⟩

public theorem win_1049_810000280 : Winning 29 0x1049 0x810000280 :=
  nodePacked 22 1 false
    [(0x40000000006, .force 4 8 (.force 60 41 (.force 38 54 (.force 21 55 (.fork 20 23 40))))),
    (0x4ffff1f7ef0fed30, .force 41 60 (.force 1 2 (.force 21 61 (.force 63 42 (.fork 23 20 43))))),
    (0xb0000a0000b00000, .force 8 4 (.force 2 1 (.force 42 62 (.force 25 59 (.fork 38 51 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_810008200 : Winning 29 0x1049 0x810008200 :=
  nodePacked 22 1 false
    [(0x40000000006, .force 4 8 (.force 38 54 (.force 21 55 (.force 20 23 (.fork 60 40 41))))),
    (0x4fffd1f7af0f6db0, .force 41 60 (.force 1 2 (.force 21 61 (.force 63 42 (.fork 23 20 43))))),
    (0xb0002a0040b00000, .force 8 4 (.force 2 1 (.force 42 62 (.force 25 59 (.fork 38 51 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_2004000202 : Winning 29 0x1049 0x2004000202 :=
  nodePacked 5 2 false
    [(0xfffeffdffbff6c04, .fork 4 7 8),
    (0x100, .force 7 4 (.fork 15 10 11)),
    (0x1000000000000, .force 15 10 (.fork 4 7 8))]
    [4, 7, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1069_2004000212,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1069_2004000282,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1069_2004008202,
     True.intro⟩

public theorem win_1049_2004000204 : Winning 29 0x1049 0x2004000204 :=
  nodePacked 60 1 false
    [(0xeeb6cd95e9b765b2, .force 28 44 (.force 22 41 (.force 25 19 (.fork 38 51 54)))),
    (0x48224a02480800, .force 40 20 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x100100010000000, .force 4 8 (.force 40 20 (.force 41 22 (.force 42 43 (.force 21 63 (.force 38 55 (.force 34 46 (.fork 51 17 25))))))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_18004000001020,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_18000002001020,
     True.intro⟩

public theorem win_1049_2004000280 : Winning 29 0x1049 0x2004000280 :=
  nodePacked 22 1 false
    [(0xedb6ed9fe9b76d36, .force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44)))),
    (0x248104012080000, .force 41 60 (.force 1 2 (.force 21 61 (.force 23 20 (.fork 63 42 43))))),
    (0x1000020000000000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.fork 38 51 54)))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208029_4002001410,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208029_8004002000410,
     True.intro⟩

public theorem win_1049_2004008200 : Winning 29 0x1049 0x2004008200 :=
  nodePacked 48 1 false
    [(0x8aee000eaaee08a6, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x7510ff5011106510, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 2 1 (.force 18 33 (.force 34 50 (.force 8 4 (.force 24 36 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 17 19 51))))))))),
    (0x8000000000, .force 1 2 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))),
    (0x40000000, .force 8 4 (.force 24 36 (.force 16 32 (.force 20 28 (.fork 40 56 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_100000080202 : Winning 29 0x1049 0x100000080202 :=
  nodePacked 38 2 false
    [(0x7777abbbddd7cc84, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x80000000000110, .force 22 54 (.force 41 60 (.force 51 25 (.force 34 17 (.force 42 46 (.force 43 40 (.fork 63 21 23))))))),
    (0x200000, .force 4 8 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.force 42 58 (.force 34 46 (.fork 51 17 25)))))))),
    (0x8808440422000000, .force 4 8 (.force 22 54 (.force 21 55 (.force 20 23 (.fork 60 40 41)))))]
    [5, 13] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208029_800000010e00,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208029_800000010d00,
     True.intro⟩

public theorem win_1049_100000080204 : Winning 29 0x1049 0x100000080204 :=
  nodePacked 38 1 false
    [(0x77f7abbbddd7eca2, .force 8 4 (.force 25 51 (.force 42 59 (.force 63 21 (.fork 46 29 34))))),
    (0x110, .force 25 51 (.force 22 54 (.force 60 41 (.force 20 40 (.force 21 23 (.force 29 17 (.fork 63 42 46))))))),
    (0x200000, .force 22 54 (.force 25 51 (.force 60 41 (.force 20 40 (.force 4 8 (.force 7 5 (.fork 52 36 37))))))),
    (0x8808440422000000, .force 4 8 (.force 22 54 (.force 21 55 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_100000080220 : Winning 29 0x1049 0x100000080220 :=
  nodePacked 38 1 false
    [(0x30c0020000400c04, .force 8 4 (.force 25 51 (.force 42 59 (.force 63 21 (.fork 46 29 34))))),
    (0x200110, .force 1 2 (.force 22 54 (.force 41 60 (.force 51 25 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.fork 48 18 24))))))))),
    (0xcf3fedbfff97e080, .force 1 2 (.force 4 8 (.force 21 55 (.force 41 61 (.fork 22 54 60)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208029_800000010e00,
     True.intro⟩

public theorem win_1049_100000088200 : Winning 29 0x1049 0x100000088200 :=
  nodePacked 21 1 false
    [(0x30000b0000d00006, .force 42 63 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x4fffe0ffff076db0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x8000040000000000, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_1002004000200 : Winning 29 0x1049 0x1002004000200 :=
  nodePacked 15 1 false
    [(0x8aee0000fbff0990, .force 2 1 (.fork 10 5 14)),
    (0x7510ffdf00006006, .force 4 8 (.fork 5 10 7))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_9029_8004002000440,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_9029_8004002000440,
     True.intro⟩

public theorem win_1049_2002000004200 : Winning 29 0x1049 0x2002000004200 :=
  nodePacked 25 1 false
    [(0xedb0ed9fedb7adb6, .force 38 51 (.force 22 54 (.force 28 19 (.fork 60 41 44)))),
    (0x1245120010480000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.fork 51 34 38))))),
    (0x8004000000000, .force 8 4 (.force 2 1 (.force 42 59 (.force 22 62 (.force 28 19 (.fork 60 41 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_800000000c200 : Winning 29 0x1049 0x800000000c200 :=
  nodePacked 60 1 false
    [(0xeef6ee6ee6ee2ca6, .force 40 20 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x101111111110110, .force 22 41 (.force 38 54 (.force 2 1 (.force 42 62 (.force 46 34 (.fork 63 21 29))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_10124000000040,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_10024800000040,
     True.intro⟩

public theorem win_1049_8000000200600 : Winning 29 0x1049 0x8000000200600 :=
  nodePacked 60 1 false
    [(0xee76eeaeee0ee8a6, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x10, .force 22 41 (.force 38 54 (.force 40 20 (.force 44 28 (.force 36 32 (.force 37 39 (.force 52 7 (.fork 48 24 56)))))))),
    (0x1011101110000, .force 22 41 (.force 38 54 (.force 8 4 (.force 28 44 (.force 25 19 (.force 42 59 (.fork 2 1 62))))))),
    (0x180004000c00000, .force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x10000000, .force 22 41 (.force 38 54 (.force 40 20 (.force 8 4 (.force 24 56 (.force 36 48 (.force 32 44 (.force 37 39 (.force 42 47 (.fork 2 1 62)))))))))),
    (0x100000000000, .force 22 41 (.force 38 54 (.force 40 20 (.force 8 4 (.force 56 24 (.force 52 48 (.force 7 37 (.force 15 11 (.force 45 30 (.force 13 14 (.force 2 1 (.force 61 29 (.fork 62 42 63)))))))))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_8010020000100010,
     True.intro⟩

public theorem win_1049_8000000208200 : Winning 29 0x1049 0x8000000208200 :=
  nodePacked 60 1 false
    [(0xeee6ee6fe6ce60a6, .force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x110, .force 22 41 (.force 38 54 (.force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.force 25 19 (.force 26 27 (.force 39 37 (.force 50 14 (.force 18 30 (.fork 2 1 34)))))))))))),
    (0x110011001100c00, .force 22 41 (.force 38 54 (.force 8 4 (.force 28 44 (.force 25 19 (.force 42 59 (.fork 2 1 62))))))),
    (0x1100010010000, .force 22 41 (.force 4 8 (.force 20 40 (.force 7 5 (.fork 52 36 37)))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_8010124000000000,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_8010024800000000,
     True.intro⟩

public theorem win_1049_8000000800204 : Winning 29 0x1049 0x8000000800204 :=
  nodePacked 60 1 false
    [(0xefe0eeeeee6eeca2, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x110, .force 22 41 (.force 38 54 (.force 40 20 (.force 44 28 (.force 36 32 (.force 37 39 (.force 7 52 (.force 15 11 (.force 10 5 (.fork 48 24 26)))))))))),
    (0x7100111010000, .force 22 41 (.force 4 8 (.force 7 5 (.force 52 37 (.fork 20 36 40))))),
    (0x10011000100000, .force 22 41 (.force 38 54 (.force 8 4 (.force 28 44 (.force 25 19 (.force 42 59 (.force 46 34 (.fork 63 21 29))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_8040000000204 : Winning 29 0x1049 0x8040000000204 :=
  nodePacked 60 1 false
    [(0xaef66aceeeaeeca2, .force 40 20 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x110, .force 44 28 (.force 22 41 (.force 40 20 (.force 38 54 (.force 36 32 (.force 37 39 (.force 52 7 (.fork 48 24 56)))))))),
    (0x4101903111010000, .force 22 41 (.force 38 54 (.force 4 8 (.force 21 55 (.fork 20 23 40))))),
    (0x100000, .force 22 41 (.force 38 54 (.force 4 8 (.force 7 5 (.force 55 21 (.force 39 23 (.fork 37 36 52)))))))]
    [22, 40] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_10020000008021,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_10020000010021,
     True.intro⟩

public theorem win_1049_8040000000220 : Winning 29 0x1049 0x8040000000220 :=
  nodePacked 60 1 false
    [(0xeee6eaeeeeefcc84, .force 8 4 (.force 40 20 (.force 44 28 (.force 24 56 (.fork 36 32 48))))),
    (0x110, .force 22 41 (.force 38 54 (.force 40 20 (.force 44 28 (.force 36 32 (.force 37 39 (.force 52 7 (.fork 48 24 56)))))))),
    (0x100010002000, .force 1 2 (.force 22 41 (.force 38 54 (.force 4 8 (.force 21 55 (.fork 20 23 40)))))),
    (0x111011101100000, .force 44 28 (.force 4 8 (.force 41 22 (.force 38 35 (.force 21 55 (.fork 1 2 61))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_b0020000000001,
     True.intro⟩

end TicTacToe.Qubic
