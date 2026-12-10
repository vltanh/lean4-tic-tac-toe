module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200019_8010002000000080 : Winning 29 0x200019 0x8010002000000080 :=
  nodePacked 22 1 false
    [(0x3000020000000006, .force 12 8 (.force 6 9 (.fork 38 54 55))),
    (0x4feffddfff9fff60, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8010002000001000 : Winning 29 0x200019 0x8010002000001000 :=
  nodePacked 22 1 false
    [(0x6fefbcdfdf0fefe6, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 2 1 (.force 38 55 (.force 54 6 (.force 62 42 (.force 50 58 (.force 18 34 (.fork 26 14 30)))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_8010002020001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_8010402000001000,
     True.intro⟩

public theorem win_200019_8010800000008000 : Winning 29 0x200019 0x8010800000008000 :=
  nodePacked 31 1 false
    [(0x8000000000006, .force 16 26 (.force 12 8 (.force 48 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 60 40 41))))))),
    (0x7fe27bd07bd07fe0, .force 16 26 (.force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))),
    (0x5042f040f0000, .force 12 8 (.force 6 9 (.force 1 2 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8021000000000080 : Winning 29 0x200019 0x8021000000000080 :=
  nodePacked 58 1 false
    [(0x2000000000000006, .force 12 8 (.force 38 55 (.force 51 25 (.force 35 19 (.force 6 9 (.force 41 44 (.fork 22 54 60))))))),
    (0x5306e937ed17ee60, .force 38 55 (.force 12 8 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 1 2 61)))))),
    (0x1100, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46))))))))),
    (0x818128802880000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.force 42 26 (.force 22 62 (.fork 38 54 55))))))),
    (0x40010400000, .force 12 8 (.force 1 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0xc0004000000000, .force 8 12 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 10 (.fork 56 11 24))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8021000000800000 : Winning 29 0x200019 0x8021000000800000 :=
  nodePacked 58 1 false
    [(0xe026, .force 12 8 (.force 38 55 (.force 51 25 (.force 35 19 (.force 6 9 (.force 41 44 (.fork 22 54 60))))))),
    (0x1740, .force 1 2 (.force 38 55 (.force 41 61 (.force 60 22 (.force 35 44 (.force 51 19 (.force 34 17 (.force 40 20 (.fork 42 43 46))))))))),
    (0x80, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.force 42 26 (.force 22 62 (.fork 38 54 55))))))),
    (0x7bdeffffff5f0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8021080000000000 : Winning 29 0x200019 0x8021080000000000 :=
  nodePacked 58 1 false
    [(0xe0a6, .force 38 55 (.force 12 8 (.force 51 25 (.force 35 19 (.force 6 9 (.force 41 44 (.fork 22 54 60))))))),
    (0x1740, .force 1 2 (.force 38 55 (.force 41 61 (.force 60 22 (.force 35 44 (.force 51 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 20 40 (.fork 36 39 52))))))))))),
    (0x7bdef7ffffdf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8030000000001000 : Winning 29 0x200019 0x8030000000001000 :=
  nodePacked 48 1 false
    [(0x7f0e3bde5bde6306, .force 16 32 (.force 26 31 (.force 15 37 (.force 7 11 (.fork 5 6 10))))),
    (0x40842084008ce0, .force 55 38 (.force 1 2 (.force 33 18 (.force 17 49 (.force 61 41 (.force 32 16 (.fork 34 35 51))))))),
    (0x100010000, .force 1 2 (.force 41 61 (.force 33 18 (.force 37 45 (.force 15 26 (.force 7 11 (.fork 5 6 10)))))))]
    [29, 46, 55] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_211009_8021000000880000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_211009_8401000000880000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_211009_8001000080880000,
     True.intro⟩

public theorem win_200019_8080008000800000 : Winning 29 0x200019 0x8080008000800000 :=
  nodePacked 7 1 false
    [(0x7777ff7fff5fec06, .force 6 5 (.fork 12 8 9)),
    (0x1360, .force 1 2 (.force 11 15 (.force 41 61 (.force 56 26 (.force 60 22 (.force 20 40 (.fork 52 36 48)))))))]
    [51, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_8088008000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_8880008000800000,
     True.intro⟩

public theorem win_200019_8401000000000080 : Winning 29 0x200019 0x8401000000000080 :=
  nodePacked 53 1 false
    [(0x2000006026, .force 38 55 (.force 12 8 (.force 6 9 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))),
    (0x1740, .force 1 2 (.force 38 55 (.force 41 61 (.force 60 22 (.force 20 40 (.force 36 52 (.fork 37 5 39))))))),
    (0x7bdeffdfffdf8800, .force 1 2 (.force 12 8 (.force 9 6 (.fork 5 13 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8401000000800000 : Winning 29 0x200019 0x8401000000800000 :=
  nodePacked 53 1 false
    [(0x7bdeffdffb5f7306, .force 5 37 (.force 7 6 (.fork 15 10 11))),
    (0x2004008ce0, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 36 (.fork 55 38 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8420000000800000 : Winning 29 0x200019 0x8420000000800000 :=
  nodePacked 48 1 false
    [(0x6, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xf7e0, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x7bdeffffff5f0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8420080000000000 : Winning 29 0x200019 0x8420080000000000 :=
  nodePacked 48 1 false
    [(0x7bde73de7bde7306, .force 16 32 (.force 26 31 (.force 15 37 (.force 5 10 (.fork 7 6 11))))),
    (0x842184018ce0, .force 12 8 (.force 36 24 (.force 20 52 (.force 22 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8800040000800000 : Winning 29 0x200019 0x8800040000800000 :=
  nodePacked 17 1 false
    [(0x7777fbbfdd5deee6, .force 25 29 (.force 12 8 (.fork 38 51 55))),
    (0x100, .force 25 29 (.force 51 34 (.fork 38 12 55))),
    (0x8000020001000, .force 55 38 (.force 1 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 41 61 (.fork 37 15 45)))))))),
    (0x4002000000, .force 8 12 (.force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))),
    (0x80000000000000, .force 51 34 (.force 25 29 (.fork 12 8 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_88000c0000000000 : Winning 29 0x200019 0x88000c0000000000 :=
  nodePacked 41 1 false
    [(0x8000000000006, .force 55 38 (.force 22 60 (.force 20 23 (.force 52 36 (.force 37 7 (.fork 53 5 54)))))),
    (0x5777f1fff5dff6e0, .fork 1 2 61),
    (0x2000000002000000, .force 8 12 (.force 60 22 (.force 40 20 (.force 56 24 (.force 48 52 (.force 16 32 (.fork 26 11 31)))))))]
    [8, 11, 27, 55] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2000228001_8000c40020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2000228001_8000e40000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2000228001_8000d40000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2000228001_8000c40400000000,
     True.intro⟩

public theorem win_200019_8880000000000100 : Winning 29 0x200019 0x8880000000000100 :=
  nodePacked 51 1 false
    [(0x800080006, .force 17 34 (.force 25 29 (.force 12 38 (.force 6 9 (.force 5 7 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))))),
    (0x7774fbf0fdd0fee0, .force 19 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000700070000, .force 1 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 25 12 (.force 60 22 (.fork 57 9 54)))))))]
    [25, 42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_8000802180000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_8000840180000000,
     True.intro⟩

public theorem win_200019_8880000000800000 : Winning 29 0x200019 0x8880000000800000 :=
  nodePacked 51 1 false
    [(0x7777ff3bdd5dee66, .force 17 34 (.force 25 29 (.fork 12 8 38))),
    (0x4022001100, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 1 2 (.force 41 61 (.force 12 8 (.force 25 38 (.fork 9 6 57)))))]
    [7, 39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_8000800080880000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_8000800088800000,
     True.intro⟩

public theorem win_200019_8880080000000000 : Winning 29 0x200019 0x8880080000000000 :=
  nodePacked 51 1 false
    [(0x7777f7bbd5dde6e6, .force 17 34 (.force 25 29 (.fork 12 8 38))),
    (0x4022001100, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 1 2 (.force 35 19 (.force 41 61 (.force 38 44 (.fork 12 8 25)))))]
    [11, 27] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_8000880880000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_8000888080000000,
     True.intro⟩

public theorem win_200019_9000000000801000 : Winning 29 0x200019 0x9000000000801000 :=
  nodePacked 61 1 false
    [(0x4fffadffcf5fefe0, .fork 1 2 41)]
    [1, 2, 28, 29, 41, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400048_26000040800,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400048_26040000800,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400048_2e000000800,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400048_26800000800,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400048_1026000000800,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400048_27000000800,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400048_126000000800,
     True.intro⟩

public theorem win_200019_a000000000801000 : Winning 29 0x200019 0xa000000000801000 :=
  nodePacked 60 1 false
    [(0x4f0ea00ede0fef46, .force 22 41 (.force 20 40 (.force 52 36 (.force 37 7 (.force 53 5 (.fork 55 38 54)))))),
    (0x11193101100020, .force 38 55 (.force 2 1 (.force 22 41 (.force 54 6 (.force 51 57 (.force 34 17 (.fork 42 46 62))))))),
    (0xe006c000400080, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220001_40102000500,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220001_800040102000400,
     True.intro⟩

public theorem win_200019_c000000000801000 : Winning 29 0x200019 0xc000000000801000 :=
  nodePacked 60 1 false
    [(0x2000040000000006, .force 20 40 (.force 52 36 (.force 55 38 (.force 53 54 (.force 37 5 (.fork 22 7 41)))))),
    (0xfffb9ffdf1fefe0, .force 1 2 (.fork 41 22 61)),
    (0x20000400000, .force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220001_400040102000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220001_c00040102000000,
     True.intro⟩

public theorem win_20001a_20004000a0 : Winning 29 0x20001a 0x20004000a0 :=
  nodePacked 52 0 false
    [(0x40000000005, .force 36 20 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 25 12 (.force 57 9 (.force 60 54 (.force 48 56 (.force 49 50 (.fork 33 17 18))))))))))),
    (0xfeff0cfff8fff40, .force 0 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 20 36 60))))),
    (0x9000091000100000, .force 0 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 12 8 25)))))),
    (0x6000020000000000, .force 36 20 (.force 0 2 (.force 42 63 (.force 12 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20001a_10002000400020 : Winning 29 0x20001a 0x10002000400020 :=
  nodePacked 7 0 false
    [(0x4000040000000005, .force 15 11 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 25 12 (.force 17 29 (.force 27 39 (.force 26 24 (.force 49 33 (.fork 50 14 48))))))))))),
    (0x9f07e997fd97ee40, .force 38 55 (.force 41 61 (.force 35 44 (.force 0 2 (.force 12 8 (.fork 51 19 25)))))),
    (0x2020120802001100, .force 15 11 (.force 55 38 (.force 39 23 (.force 51 27 (.force 0 2 (.fork 63 42 59)))))),
    (0xc8004000080000, .force 0 2 (.force 8 12 (.force 11 15 (.force 10 9 (.force 41 61 (.force 26 56 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_800700 : Winning 29 0x200023 0x800700 :=
  nodePacked 11 2 false
    [(0x90000c000050404c, .force 37 53 (.force 41 61 (.force 26 56 (.force 48 15 (.fork 16 31 32))))),
    (0x4ffff0ffff0fb090, .force 42 63 (.force 3 2 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0x2000030000000000, .force 37 53 (.force 3 2 (.force 42 63 (.force 15 7 (.force 32 47 (.fork 48 16 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_80b000 : Winning 29 0x200023 0x80b000 :=
  nodePacked 14 2 false
    [(0x50000c, .force 53 37 (.force 61 41 (.force 49 57 (.force 63 42 (.force 48 58 (.force 51 50 (.fork 17 33 34))))))),
    (0xfffd0ffdf0f0fd0, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x3000230020000000, .force 2 3 (.force 6 10 (.force 7 4 (.force 37 53 (.force 22 52 (.fork 42 62 63)))))),
    (0x40000000000, .force 3 2 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.force 50 51 (.force 38 26 (.force 58 63 (.force 55 4 (.fork 54 52 62))))))))))),
    (0xc000080000000000, .force 3 2 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.force 16 32 (.force 50 51 (.fork 26 31 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_2000248 : Winning 29 0x200023 0x2000248 :=
  nodePacked 12 2 false
    [(0x4777e0b7ed07e084, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 42 63 (.force 60 28 (.fork 40 20 43))))))),
    (0x80004000000d10, .force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.force 34 35 (.fork 17 49 51))))))),
    (0x38001d0810d80000, .force 15 10 (.force 14 13 (.force 37 53 (.force 26 48 (.force 16 31 (.force 38 50 (.fork 4 8 55))))))),
    (0x8008000000000000, .force 4 8 (.force 37 53 (.force 41 61 (.force 38 55 (.force 36 39 (.force 48 24 (.fork 15 10 26)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200039_4000401240,
     True.intro⟩

public theorem win_200023_80000444 : Winning 29 0x200023 0x80000444 :=
  nodePacked 14 3 false
    [(0xdddddddd5ddd9998, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x22022200, .force 42 63 (.force 37 53 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 45 33 (.fork 44 38 46)))))))),
    (0x2222222200000000, .force 13 9 (.force 12 15 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_400000700 : Winning 29 0x200023 0x400000700 :=
  nodePacked 11 2 false
    [(0xd0000c0000d0000c, .force 37 53 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 15 32))))),
    (0xffff0fbff0ff0d0, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x2000030000000000, .force 42 63 (.force 3 2 (.force 15 7 (.force 37 53 (.force 48 26 (.fork 32 16 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40000b000 : Winning 29 0x200023 0x40000b000 :=
  nodePacked 14 2 false
    [(0x50000c, .force 37 53 (.force 41 61 (.force 42 63 (.force 47 32 (.force 43 40 (.force 45 33 (.force 35 39 (.fork 44 38 46)))))))),
    (0xffbd0fbdf8b0fd0, .force 41 61 (.force 3 2 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x30042b0020040000, .force 2 3 (.force 6 10 (.force 7 4 (.force 37 53 (.force 22 52 (.fork 42 62 63)))))),
    (0x40000000000, .force 3 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0xc000000000000000, .force 3 2 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.force 50 51 (.force 16 32 (.fork 26 31 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_800000700 : Winning 29 0x200023 0x800000700 :=
  nodePacked 11 2 false
    [(0x90000c000050404c, .force 37 53 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 15 32))))),
    (0x4ffff0f7ff8fb090, .force 42 63 (.force 3 2 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0x2000030000000000, .force 42 63 (.force 3 2 (.force 15 7 (.force 37 53 (.force 48 26 (.fork 32 16 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_2004008040 : Winning 29 0x200023 0x2004008040 :=
  nodePacked 48 2 false
    [(0x40000c, .force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.force 12 4 (.force 24 36 (.fork 40 43 56)))))))),
    (0xffe70df7b0f7f90, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0xf0008f0080900000, .force 3 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_2004808000 : Winning 29 0x200023 0x2004808000 :=
  nodePacked 48 2 false
    [(0x40000c, .force 32 16 (.force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))))))),
    (0xfff4ffd0bb107fd0, .force 3 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000f400f0000, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_10000000444 : Winning 29 0x200023 0x10000000444 :=
  nodePacked 14 3 false
    [(0xdddddcdddddd9998, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2200, .force 41 61 (.force 42 63 (.force 37 53 (.force 32 47 (.force 45 33 (.force 48 16 (.force 15 26 (.force 60 30 (.force 52 56 (.fork 22 3 7)))))))))),
    (0x222002202020000, .force 13 9 (.force 12 15 (.force 63 42 (.force 29 46 (.fork 61 41 45))))),
    (0x2000220020000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 13 9 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_20000c00008 : Winning 29 0x200023 0x20000c00008 :=
  nodePacked 60 2 false
    [(0x6bde71dd7b1a7bd4, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x401800284058400, .force 20 40 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 61 45 (.fork 63 42 62))))))),
    (0x20042000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 44 28 (.force 45 30 (.force 29 61 (.fork 46 47 63))))))),
    (0x80000000000, .force 63 42 (.force 40 20 (.force 9 13 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_238001_8021002004000000,
     True.intro⟩

public theorem win_200023_20002040200 : Winning 29 0x200023 0x20002040200 :=
  nodePacked 57 2 false
    [(0x79de79def9da70dc, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20002104000100, .force 2 3 (.force 10 15 (.force 6 14 (.force 42 63 (.force 22 62 (.force 38 54 (.fork 4 7 55))))))),
    (0x400, .force 53 37 (.force 49 61 (.force 63 42 (.force 58 48 (.force 59 56 (.force 51 55 (.fork 17 33 34))))))),
    (0x18800, .force 53 37 (.force 49 61 (.force 63 42 (.force 48 58 (.force 51 50 (.fork 17 33 34)))))),
    (0x400840000000000, .force 37 53 (.force 2 3 (.force 10 15 (.force 6 14 (.force 7 4 (.force 22 52 (.force 20 23 (.force 54 38 (.fork 60 40 51))))))))),
    (0x1000000000000, .force 3 2 (.force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))))),
    (0x8000000000000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 2 3 (.force 42 47 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_20100400008 : Winning 29 0x200023 0x20100400008 :=
  nodePacked 60 2 false
    [(0x6bde79dc7b9a7bd4, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x401800284058400, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 61 45 (.fork 63 42 62)))))),
    (0x8020042000000000, .force 40 20 (.force 15 10 (.force 45 30 (.force 13 9 (.force 12 14 (.force 29 61 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40000410004 : Winning 29 0x200023 0x40000410004 :=
  nodePacked 62 3 false
    [(0x9dddd9ddfd9cddd8, .force 41 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25))))),
    (0x2200, .force 41 61 (.force 37 53 (.force 45 33 (.force 15 10 (.force 30 60 (.force 14 46 (.force 26 48 (.force 38 50 (.force 4 55 (.force 7 6 (.fork 11 3 56))))))))))),
    (0x222002202020000, .force 61 41 (.force 60 63 (.force 15 10 (.force 45 30 (.fork 13 9 29))))),
    (0x220000000000, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 15 10 (.force 51 34 (.fork 12 14 38))))))),
    (0x2000000000000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 15 10 (.force 51 34 (.fork 48 26 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40000c00004 : Winning 29 0x200023 0x40000c00004 :=
  nodePacked 62 3 false
    [(0x9dddd9ddfd1dddd8, .force 41 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25))))),
    (0x200200002002200, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 61 41 60)))))),
    (0x22002200020000, .force 61 41 (.force 60 63 (.force 13 9 (.force 45 29 (.fork 15 10 30))))),
    (0x20000000000, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 15 10 (.force 51 34 (.fork 12 14 38))))))),
    (0x2000000000000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 15 10 (.force 51 34 (.fork 48 26 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40004800400 : Winning 29 0x200023 0x40004800400 :=
  nodePacked 58 2 false
    [(0xd9ddd9ddd95dd9dc, .force 41 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2200220022002200, .force 3 2 (.force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x22002200020000, .force 9 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 41 61 (.force 22 60 (.fork 38 54 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40800400004 : Winning 29 0x200023 0x40800400004 :=
  nodePacked 62 3 false
    [(0x9dddd9d5fd9dddd8, .force 41 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25))))),
    (0x200200002002200, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 61 41 60)))))),
    (0x22002200020000, .force 61 41 (.force 60 63 (.force 13 9 (.force 45 29 (.fork 15 10 30))))),
    (0x2000020000000000, .force 13 9 (.force 37 53 (.force 15 10 (.force 14 12 (.force 30 46 (.force 26 48 (.force 31 16 (.force 29 28 (.fork 25 17 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40804000400 : Winning 29 0x200023 0x40804000400 :=
  nodePacked 58 2 false
    [(0xd9ddd9d5d9ddd9dc, .force 41 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x202200222022200, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 53 37 48)))))),
    (0x20002000000000, .force 9 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))),
    (0x2000020000000000, .force 9 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 53 37 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 43 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_42100080000 : Winning 29 0x200023 0x42100080000 :=
  nodePacked 47 2 false
    [(0x30000000050dc, .force 15 10 (.force 63 31 (.force 13 9 (.force 61 41 (.force 45 29 (.fork 60 30 62)))))),
    (0x2002300, .force 15 10 (.force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 31 16 63)))))),
    (0x400, .force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0x4008800, .force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 41 57 61))))))),
    (0xfffc7bdef9d70000, .force 10 15 (.force 9 13 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_42100800000 : Winning 29 0x200023 0x42100800000 :=
  nodePacked 47 2 false
    [(0x30000000050dc, .force 15 10 (.force 63 31 (.force 13 9 (.force 61 41 (.force 45 29 (.fork 60 30 62)))))),
    (0x2002300, .force 15 10 (.force 3 2 (.force 11 7 (.force 31 63 (.force 26 16 (.fork 41 56 61)))))),
    (0x400, .force 41 61 (.force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 22 60 (.fork 38 54 55))))))),
    (0x4008800, .force 41 61 (.force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 25 57 (.fork 38 51 55))))))),
    (0xfffc7bdef95f0000, .force 10 15 (.force 9 13 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_42108000000 : Winning 29 0x200023 0x42108000000 :=
  nodePacked 47 2 false
    [(0x404c, .force 13 9 (.force 61 41 (.force 45 29 (.force 15 10 (.force 60 30 (.fork 63 31 62)))))),
    (0x80b008002003b90, .force 15 10 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 31 43)))))),
    (0x400, .force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0x80004008000, .force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0xf7f4735ef1df0000, .force 10 15 (.force 9 13 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_44400008000 : Winning 29 0x200023 0x44400008000 :=
  nodePacked 46 2 false
    [(0xdddd999bdddd5ddc, .force 37 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2022200, .force 37 53 (.force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 4 6 (.force 23 20 (.force 63 43 (.fork 12 8 29))))))))),
    (0x200000020000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x22202000000000, .force 9 13 (.force 3 2 (.force 12 6 (.force 29 63 (.force 25 17 (.fork 41 57 61)))))),
    (0x20000000000, .force 37 53 (.force 13 9 (.force 25 49 (.force 29 17 (.force 12 63 (.force 4 8 (.force 7 6 (.force 22 52 (.force 20 23 (.force 28 19 (.fork 60 40 44)))))))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym62 (by decide +kernel) (by decide +kernel) win_10c008800_1028000010001,
     True.intro⟩

public theorem win_200023_60080000200 : Winning 29 0x200023 0x60080000200 :=
  nodePacked 25 2 false
    [(0xffddf0dd5ddddddc, .force 37 53 (.force 49 13 (.fork 17 29 33))),
    (0x22002000002000, .force 17 29 (.force 3 2 (.force 15 10 (.force 51 34 (.force 38 12 (.force 4 55 (.fork 7 6 11))))))),
    (0x220020000, .force 15 10 (.force 37 53 (.force 13 49 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200039_8000000480008080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200039_8000800400008080,
     True.intro⟩

public theorem win_200023_70020000000 : Winning 29 0x200023 0x70020000000 :=
  nodePacked 43 2 false
    [(0xc, .force 37 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 26 48 (.force 27 24 (.force 51 39 (.fork 12 14 38)))))))),
    (0x6000200000403b50, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 3 2 23)))))),
    (0x9fffd0ffdf9f4080, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x8400, .force 37 53 (.force 3 2 (.force 23 63 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_70080000000 : Winning 29 0x200023 0x70080000000 :=
  nodePacked 43 2 false
    [(0x400000000040009c, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38))))))),
    (0x7240, .force 3 2 (.force 37 53 (.force 23 63 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xbffff0ff7f9f0100, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0xc00, .force 37 53 (.force 9 13 (.force 3 2 (.force 23 63 (.force 6 12 (.force 7 4 (.fork 22 20 52))))))),
    (0x8000, .force 37 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 63 23 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_80000000444 : Winning 29 0x200023 0x80000000444 :=
  nodePacked 14 3 false
    [(0xddddd5dddddd9998, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2200, .force 37 53 (.force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))))),
    (0x222002202020000, .force 13 9 (.force 12 15 (.force 63 42 (.force 29 46 (.fork 61 41 45))))),
    (0x2000220020000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 13 9 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_82020000008 : Winning 29 0x200023 0x82020000008 :=
  nodePacked 12 2 false
    [(0x7ffff7dfdf5f09d4, .force 13 9 (.fork 15 10 14)),
    (0xc600, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x2000, .force 4 8 (.force 7 6 (.force 15 10 (.force 55 38 (.force 39 23 (.force 63 42 (.fork 51 27 59))))))),
    (0x800000, .force 63 42 (.force 13 9 (.fork 15 10 14)))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200039_8000402000801000,
     True.intro⟩

public theorem win_200023_87000000000 : Winning 29 0x200023 0x87000000000 :=
  nodePacked 39 2 false
    [(0xc, .force 61 41 (.force 15 10 (.force 51 27 (.force 17 34 (.force 33 49 (.force 29 25 (.fork 13 9 45))))))),
    (0x8c90, .force 3 2 (.force 63 42 (.force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))),
    (0x80200000a007240, .force 3 2 (.force 63 42 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 55 (.fork 15 10 11))))))),
    (0xf7fdf70ff5df0100, .force 3 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_8e000000000 : Winning 29 0x200023 0x8e000000000 :=
  nodePacked 36 2 false
    [(0xa0000000010dc, .force 13 9 (.force 61 41 (.force 45 29 (.force 15 10 (.force 60 30 (.fork 63 42 62)))))),
    (0xfff57707fddf4100, .force 9 13 (.force 3 2 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x200ae00, .force 3 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 4 (.force 48 56 (.force 33 18 (.force 16 32 (.fork 24 12 28)))))))))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_220083_800000008008808,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_220083_800080000008808,
     True.intro⟩

public theorem win_200023_e0020000000 : Winning 29 0x200023 0xe0020000000 :=
  nodePacked 40 2 false
    [(0x44, .force 20 60 (.force 9 13 (.force 37 53 (.force 10 15 (.force 22 23 (.force 52 7 (.force 4 36 (.fork 8 11 12)))))))),
    (0x400008, .force 13 9 (.force 37 53 (.force 25 49 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))),
    (0x6000200000003310, .force 20 60 (.force 22 23 (.force 3 2 (.force 37 53 (.force 15 10 (.fork 7 11 52)))))),
    (0x9fffd0ffdf9f4080, .force 3 2 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x8c00, .force 20 60 (.force 9 13 (.force 37 53 (.force 22 23 (.force 3 2 (.force 7 52 (.fork 6 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_e0080000000 : Winning 29 0x200023 0xe0080000000 :=
  nodePacked 40 2 false
    [(0x40000000004050dc, .force 60 20 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 15 10 (.fork 45 30 61))))))),
    (0xbffff0ff7f9f0100, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0xae00, .force 3 2 (.force 20 60 (.force 22 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 32 44 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_100000000700 : Winning 29 0x200023 0x100000000700 :=
  nodePacked 11 2 false
    [(0x90000c000050404c, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 37 15 53))))),
    (0x4fffe0ffff8fb090, .force 42 63 (.force 3 2 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0x2000030000000000, .force 42 63 (.force 3 2 (.force 15 7 (.force 37 53 (.force 32 47 (.fork 48 16 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_140000400004 : Winning 29 0x200023 0x140000400004 :=
  nodePacked 62 3 false
    [(0x9dddc9dfdd9dddd8, .force 37 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x200200022002200, .force 61 41 (.force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 47 60)))))),
    (0x22002000020000, .force 61 41 (.force 60 63 (.force 13 9 (.force 45 29 (.fork 15 10 30))))),
    (0x20000000000, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 15 10 (.force 51 34 (.fork 12 14 38))))))),
    (0x2000000000000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 15 10 (.force 51 34 (.fork 48 26 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_400000008088 : Winning 29 0x200023 0x400000008088 :=
  nodePacked 11 2 false
    [(0xdfdd9dddfddd4514, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x2200202023240, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 63 42 (.fork 53 37 58)))))),
    (0x2020022000000000, .force 9 13 (.force 8 10 (.force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_400000008808 : Winning 29 0x200023 0x400000008808 :=
  nodePacked 7 2 false
    [(0xff07bf0ff70f7704, .force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))),
    (0xd800d008d00050, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x20002000000000, .force 4 6 (.force 9 13 (.force 12 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_440400008000 : Winning 29 0x200023 0x440400008000 :=
  nodePacked 38 2 false
    [(0xf77fbbbbfddf4c04, .force 4 55 (.force 12 8 (.force 9 13 (.fork 6 3 7)))),
    (0x8800000000011d8, .force 37 53 (.force 61 41 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x2002200, .force 4 55 (.force 7 6 (.force 37 53 (.force 52 22 (.fork 36 20 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_800000000444 : Winning 29 0x200023 0x800000000444 :=
  nodePacked 14 3 false
    [(0x220200020008, .force 13 9 (.force 12 15 (.force 8 4 (.force 37 53 (.force 25 49 (.fork 42 59 63)))))),
    (0xdfdd5dddfddd8090, .force 37 53 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x2003300, .force 41 61 (.force 42 63 (.force 40 43 (.force 37 53 (.force 45 33 (.force 60 20 (.force 3 22 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))))))),
    (0x2000000800, .force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34)))))))),
    (0x2022000000000000, .force 13 9 (.force 12 15 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_842000000040 : Winning 29 0x200023 0x842000000040 :=
  nodePacked 32 2 false
    [(0x4008088e004e400c, .force 41 61 (.force 9 13 (.force 16 48 (.force 26 31 (.force 11 56 (.fork 10 8 15)))))),
    (0xbff47350ff90bb90, .force 3 2 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x400, .force 16 48 (.force 9 13 (.force 26 31 (.force 41 61 (.force 25 57 (.force 24 27 (.force 20 28 (.force 40 60 (.fork 56 8 11))))))))),
    (0x3000000010000, .force 2 3 (.force 15 10 (.force 13 9 (.force 12 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 40 20 (.fork 44 28 36)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_842000000100 : Winning 29 0x200023 0x842000000100 :=
  nodePacked 32 2 false
    [(0x400000000040000c, .force 41 61 (.force 15 10 (.force 9 13 (.force 25 57 (.force 16 48 (.force 26 31 (.force 27 24 (.force 51 39 (.fork 17 29 34))))))))),
    (0xb7f07bd0fd98ded0, .force 3 2 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2000000002000, .force 3 2 (.force 16 48 (.force 26 31 (.force 41 61 (.force 22 60 (.force 15 10 (.fork 11 7 56))))))),
    (0xd000e00070000, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [25, 59] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220103_800042102000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220103_800840102000000,
     True.intro⟩

public theorem win_200023_842000080000 : Winning 29 0x200023 0x842000080000 :=
  nodePacked 32 2 false
    [(0x400c000e0046000c, .force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 16 48 (.fork 26 31 56)))))),
    (0xbff07bd0fd90dfd0, .force 3 2 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x3000002012000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 15 10 (.force 7 11 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_842000800000 : Winning 29 0x200023 0x842000800000 :=
  nodePacked 32 2 false
    [(0x400000000040000c, .force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 16 48 (.fork 26 31 56)))))),
    (0xbff47350ff10ffd0, .force 3 2 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xb088e000f0000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_842008000000 : Winning 29 0x200023 0x842008000000 :=
  nodePacked 32 2 false
    [(0x400008000040000c, .force 41 61 (.force 9 13 (.force 16 48 (.force 26 31 (.force 11 56 (.fork 10 8 15)))))),
    (0xbff47350f790ffd0, .force 3 2 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xb008e000f0000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
