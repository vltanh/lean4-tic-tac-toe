module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_204008009_1020000020c00 : Winning 28 0x204008009 0x1020000020c00 :=
  nodePacked 12 1 false
    [(0x7f7079bd7bd000a6, .force 4 8 (.force 9 6 (.force 14 13 (.force 38 50 (.force 21 55 (.force 31 16 (.fork 63 42 47))))))),
    (0x8a000000090010, .force 2 1 (.force 14 13 (.force 50 38 (.force 18 34 (.force 30 22 (.force 45 60 (.force 46 62 (.force 63 29 (.fork 47 31 44))))))))),
    (0x40040, .force 14 13 (.force 38 50 (.force 51 25 (.force 19 35 (.force 27 39 (.force 31 23 (.force 21 16 (.force 55 4 (.fork 63 42 47))))))))),
    (0x100, .force 9 6 (.force 14 13 (.force 38 50 (.force 51 25 (.force 19 35 (.force 27 39 (.force 31 23 (.force 21 16 (.fork 63 42 47))))))))),
    (0x8000800080200000, .force 6 9 (.force 8 4 (.force 14 13 (.force 38 50 (.force 22 54 (.force 30 18 (.force 45 60 (.force 62 46 (.fork 2 1 42))))))))),
    (0x40000000000, .force 14 13 (.force 38 50 (.force 51 25 (.force 19 35 (.force 27 39 (.force 31 23 (.force 21 16 (.force 55 4 (.fork 63 47 59)))))))))]
    [9, 13, 14, 38, 50] (by decide +kernel)
    ⟨moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204009109_1020000020e10),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204009009_1020000022c00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204009009_1020000024c00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204009009_1024000020c00,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204009109_5020000020c10),
     True.intro⟩

public theorem win_204008009_1020000220800 : Winning 28 0x204008009 0x1020000220800 :=
  nodePacked 25 1 false
    [(0x5356e905f0dd62c4, .force 10 5 (.force 27 24 (.force 42 58 (.force 51 39 (.force 12 38 (.fork 8 4 59)))))),
    (0xaca0042000000530, .force 1 2 (.force 27 24 (.force 51 39 (.force 19 35 (.force 22 28 (.force 30 18 (.force 60 45 (.force 54 57 (.fork 38 6 12))))))))),
    (0x8109801000000, .force 10 5 (.force 42 58 (.force 8 59 (.force 12 4 (.force 6 9 (.fork 2 1 14)))))),
    (0x4000000000, .force 1 2 (.force 10 5 (.force 27 24 (.force 42 58 (.force 8 59 (.force 51 39 (.force 35 19 (.force 32 34 (.force 37 47 (.force 13 49 (.fork 12 4 14)))))))))))]
    [1, 12, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008009_1020000220802,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20600800b_1020000221804),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20600800b_1020008220804),
     True.intro⟩

public theorem win_204008009_1060000020800 : Winning 28 0x204008009 0x1060000020800 :=
  nodePacked 51 1 false
    [(0x20040000000062d6, .force 27 39 (.force 25 24 (.force 10 5 (.force 19 35 (.force 23 31 (.force 22 28 (.force 30 18 (.force 60 45 (.fork 20 21 40))))))))),
    (0x420, .force 27 39 (.force 25 24 (.force 1 2 (.force 19 35 (.force 23 31 (.force 22 28 (.force 30 18 (.force 60 45 (.fork 20 21 40))))))))),
    (0xdff2f0bdf9dd0100, .force 10 5 (.force 2 1 (.force 14 6 (.force 38 50 (.fork 12 13 25))))),
    (0x2001000, .force 35 19 (.force 10 5 (.force 34 32 (.force 2 1 (.force 14 6 (.fork 50 18 38)))))),
    (0x4000200000, .force 35 19 (.force 1 2 (.force 39 27 (.force 43 47 (.force 5 10 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 23 55 63)))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002618000_4081121,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002618000_4081031,
     True.intro⟩

public theorem win_204008009_2000000740000 : Winning 28 0x204008009 0x2000000740000 :=
  nodePacked 23 1 false
    [(0xfeecddddfb0b7776, .force 11 7 (.force 41 56 (.fork 37 45 48))),
    (0x110200000000880, .force 10 5 (.force 58 42 (.force 63 43 (.fork 48 37 53)))),
    (0x1022000000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_2000000e40000 : Winning 28 0x204008009 0x2000000e40000 :=
  nodePacked 20 1 false
    [(0xeffcdcddbb0b7ff6, .force 60 40 (.force 45 30 (.fork 37 41 48))),
    (0x1001232040000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_4000001440004 : Winning 28 0x204008009 0x4000001440004 :=
  nodePacked 34 1 false
    [(0xbff3fbf0fab17ff2, .force 35 32 (.fork 51 17 19)),
    (0x80009000a0000, .force 11 7 (.force 41 56 (.fork 37 45 48)))]
    [42, 62] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_602001009_2020008220002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_602001009_2002000008220002,
     True.intro⟩

public theorem win_204008009_4020000040804 : Winning 28 0x204008009 0x4020000040804 :=
  nodePacked 34 1 false
    [(0xfff3fdf0fbf177f2, .force 35 32 (.fork 51 17 19)),
    (0x80000000a0000, .force 48 37 (.fork 32 16 35)),
    (0x900000000, .force 5 10 (.force 37 48 (.force 21 53 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_8000000740000 : Winning 28 0x204008009 0x8000000740000 :=
  nodePacked 23 1 false
    [(0xfee6ddddfb0b7776, .force 11 7 (.force 41 56 (.fork 37 45 48))),
    (0x110200000000880, .force 10 5 (.force 58 42 (.force 63 43 (.fork 48 37 53)))),
    (0x1022000000000, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_8000000e40000 : Winning 28 0x204008009 0x8000000e40000 :=
  nodePacked 20 1 false
    [(0xeff6dcddbb0b7ff6, .force 60 40 (.force 45 30 (.fork 37 41 48))),
    (0x1001232040000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_9020000000802 : Winning 28 0x204008009 0x9020000000802 :=
  nodePacked 63 2 false
    [(0x7ff070fd7bde77f4, .force 21 42 (.fork 31 16 47)),
    (0x890080010000, .force 10 5 (.fork 42 21 58))]
    [21, 42, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6002218000_8000004420021,
     moveForcesPacked 43 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 21 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_100240200b401_a040104004128))),
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6002218000_4460021,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6002218000_44420021,
     True.intro⟩

public theorem win_204008009_9020000000820 : Winning 28 0x204008009 0x9020000000820 :=
  nodePacked 63 1 false
    [(0x7ff079fd7bde77d6, .force 31 47 (.fork 21 16 42)),
    (0x40000010000, .force 43 23 (.force 2 1 (.force 47 31 (.force 35 39 (.force 34 32 (.force 50 18 (.force 14 38 (.force 6 10 (.fork 12 9 13)))))))))]
    [21, 31, 47, 49, 50] (by decide +kernel)
    ⟨moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 49 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6002278000_a000024480021)),
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6002218000_2008004400021,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6002218000_2001004400021,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6002218000_2000004440021,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6002218000_2000044400021,
     True.intro⟩

public theorem win_204008009_9020000000c00 : Winning 28 0x204008009 0x9020000000c00 :=
  nodePacked 12 1 false
    [(0xca009b11b9b0090, .force 2 1 (.force 14 13 (.force 50 38 (.force 18 34 (.force 30 22 (.force 45 60 (.force 46 62 (.force 63 29 (.fork 47 31 44))))))))),
    (0x8000040000200020, .force 8 4 (.force 1 2 (.force 6 9 (.force 13 14 (.force 49 17 (.force 25 37 (.force 24 27 (.force 40 56 (.force 60 20 (.force 28 44 (.force 22 19 (.fork 30 18 45)))))))))))),
    (0x200800000000040, .force 14 13 (.force 2 1 (.force 50 38 (.force 8 4 (.force 18 34 (.force 22 30 (.force 42 62 (.force 25 59 (.force 19 28 (.force 16 17 (.fork 21 31 63))))))))))),
    (0x100, .force 9 6 (.force 2 1 (.force 14 13 (.force 50 38 (.force 18 34 (.force 22 30 (.force 42 62 (.force 21 63 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))))))))),
    (0x7150700c60440000, .force 1 2 (.force 6 9 (.force 8 4 (.force 13 14 (.force 49 17 (.force 25 37 (.force 27 24 (.force 42 59 (.force 63 21 (.force 23 43 (.fork 31 19 47))))))))))),
    (0x4080000000, .force 1 2 (.force 6 9 (.force 8 4 (.force 13 14 (.force 49 17 (.force 25 37 (.force 24 27 (.force 40 56 (.force 59 42 (.force 60 20 (.force 30 45 (.force 22 18 (.fork 28 19 44)))))))))))))]
    [1, 2, 9, 13, 14, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204009009_9020000000c02,
     moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20400d209_9020000002c44)),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20400d10b_9020000002e14))),
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204009209_9020000002c40),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204009009_9020000004c00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204009009_b020000000c00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204009009_d020000000c00,
     True.intro⟩

public theorem win_204008009_9060000000800 : Winning 28 0x204008009 0x9060000000800 :=
  nodePacked 25 1 false
    [(0xbff070dcf9bd51d0, .force 1 2 (.force 49 17 (.force 13 37 (.fork 5 9 10)))),
    (0x220, .force 1 2 (.force 24 27 (.force 49 17 (.force 13 37 (.force 12 14 (.force 8 4 (.force 40 56 (.force 60 20 (.force 28 44 (.force 22 19 (.fork 30 18 45))))))))))),
    (0x400, .force 1 2 (.force 49 17 (.force 13 37 (.force 9 5 (.fork 12 6 14))))),
    (0x800100000000, .force 1 2 (.force 5 10 (.force 49 17 (.fork 13 9 37))))]
    [1, 2, 13, 17, 22, 37, 40, 43, 49, 50, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008009_9060000000802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008009_9060000000804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008009_9060000002800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008009_9060000020800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008009_9060000400800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008009_9062000000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008009_9070000000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008009_90e0000000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008009_b060000000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008009_d060000000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008009_4009060000000800,
     True.intro⟩

public theorem win_204008009_b020000000800 : Winning 28 0x204008009 0xb020000000800 :=
  nodePacked 50 1 false
    [(0xfff0edb5f9ff0192, .force 10 5 (.force 14 38 (.force 6 2 (.fork 12 9 13)))),
    (0x4000004044, .force 10 5 (.force 42 58 (.force 63 21 (.force 43 23 (.force 47 31 (.force 35 39 (.fork 32 34 37))))))),
    (0x100802003620, .force 38 14 (.force 2 1 (.force 18 34 (.force 22 30 (.force 54 6 (.fork 62 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_d020000000800 : Winning 28 0x204008009 0xd020000000800 :=
  nodePacked 49 1 false
    [(0x20004, .force 10 5 (.force 42 58 (.force 63 21 (.force 43 23 (.force 47 31 (.force 35 39 (.fork 32 34 37))))))),
    (0xfff0fdfdfbfd77f0, .fork 1 2 17)]
    [1] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2001618000_e100021,
     True.intro⟩

public theorem win_204008009_40000100440040 : Winning 28 0x204008009 0x40000100440040 :=
  nodePacked 38 1 false
    [(0xfebedd9cfbbb7736, .force 37 48 (.force 41 45 (.fork 11 7 56))),
    (0x101222000000880, .force 14 50 (.force 5 10 (.force 13 12 (.fork 1 2 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_401020000020800 : Winning 28 0x204008009 0x401020000020800 :=
  nodePacked 63 1 false
    [(0x7bfe79fd7bdc77f6, .force 31 47 (.fork 21 16 42)),
    (0x800080010000, .force 10 5 (.force 2 1 (.force 14 6 (.force 50 38 (.force 18 34 (.force 22 30 (.fork 42 21 62))))))),
    (0x200000, .force 1 2 (.force 31 47 (.force 5 10 (.force 9 13 (.force 23 43 (.force 27 19 (.force 39 51 (.force 7 55 (.fork 6 4 12))))))))),
    (0x40000000000, .force 43 23 (.force 10 5 (.force 2 1 (.force 47 31 (.force 35 39 (.force 34 32 (.force 50 18 (.fork 14 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_2000002000440400 : Winning 28 0x204008009 0x2000002000440400 :=
  nodePacked 51 1 false
    [(0x16000400020006, .force 7 11 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47))))),
    (0xdfe1ffd9fbb97b70, .force 17 34 (.fork 1 2 49))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002618000_8021000480002000,
     True.intro⟩

public theorem win_204008009_4000000001440004 : Winning 28 0x204008009 0x4000000001440004 :=
  nodePacked 42 1 false
    [(0xbbfbfbf9fabb7bd2, .fork 10 5 58),
    (0x400000000000420, .force 11 7 (.force 37 48 (.fork 41 45 56)))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000248009_2000021200020002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000248009_2002021200000002,
     True.intro⟩

public theorem win_204008408_a000000020003 : Winning 28 0x204008408 0xa000000020003 :=
  nodePacked 34 2 false
    [(0xfff4ffd9fbf97bf4, .fork 48 18 37),
    (0x2000040000, .force 35 32 (.force 11 7 (.force 42 58 (.force 38 46 (.fork 41 44 56)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_20c028008_9000d00000001,
     True.intro⟩

public theorem win_204008408_b000000020002 : Winning 28 0x204008408 0xb000000020002 :=
  nodePacked 50 0 false
    [(0x4002007264, .force 11 7 (.force 41 56 (.force 60 22 (.fork 45 30 37)))),
    (0xfff0ffbdf9fd0990, .force 0 5 (.force 14 38 (.force 6 2 (.fork 12 9 13))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_20c018008_9000d00000001,
     True.intro⟩

public theorem win_204009001_8002000440080 : Winning 28 0x204009001 0x8002000440080 :=
  nodePacked 52 1 false
    [(0x4026000402006a4e, .force 4 8 (.force 36 20 (.force 48 24 (.force 16 32 (.force 21 31 (.force 10 5 (.fork 42 58 63))))))),
    (0x110, .force 14 13 (.force 10 5 (.force 6 2 (.force 42 58 (.force 21 63 (.force 16 31 (.force 38 50 (.force 34 46 (.fork 32 35 48))))))))),
    (0x40000200420, .force 13 14 (.force 4 8 (.force 20 36 (.force 60 40 (.force 44 28 (.force 45 30 (.force 29 61 (.fork 46 47 63)))))))),
    (0xbfc1fbd9f99b0000, .force 8 4 (.force 14 13 (.force 10 5 (.force 6 2 (.fork 9 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204009001_18002000440000 : Winning 28 0x204009001 0x18002000440000 :=
  nodePacked 7 1 false
    [(0xffe7ffddfbbb6a0e, .force 4 8 (.fork 5 6 10)),
    (0x110, .force 13 14 (.force 3 11 (.force 5 10 (.fork 9 1 6)))),
    (0x460, .force 4 8 (.force 14 13 (.force 38 50 (.force 21 55 (.force 63 42 (.fork 31 16 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400c001_1000000070008 : Winning 28 0x20400c001 0x1000000070008 :=
  nodePacked 19 1 false
    [(0xbbb0ffb9e9b00002, .force 5 10 (.force 12 13 (.force 4 8 (.force 6 7 (.force 38 50 (.force 22 54 (.fork 25 28 51))))))),
    (0x10403bd4, .force 10 5 (.force 42 58 (.force 63 21 (.force 47 31 (.force 38 50 (.force 34 46 (.fork 32 35 37))))))),
    (0x4440000000000420, .force 12 13 (.force 4 8 (.force 38 50 (.force 21 55 (.force 63 42 (.force 31 47 (.force 27 23 (.fork 51 25 39)))))))),
    (0xe000402000000, .force 10 5 (.force 2 6 (.force 12 13 (.force 42 58 (.force 62 22 (.force 46 30 (.fork 63 21 29))))))),
    (0x4000000000, .force 10 5 (.force 2 6 (.force 12 13 (.force 42 58 (.force 22 62 (.force 25 28 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400c001_10000000d0008 : Winning 28 0x20400c001 0x10000000d0008 :=
  nodePacked 17 1 false
    [(0xfff2ffb9f9f00ff2, .force 51 34 (.force 12 13 (.fork 38 25 50))),
    (0x4004402000004, .force 5 10 (.force 13 12 (.fork 1 9 49))),
    (0x3000, .force 10 5 (.force 42 58 (.force 38 50 (.fork 34 46 51))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20402c001_90000000d0008,
     True.intro⟩

public theorem win_20400c001_10000000e0008 : Winning 28 0x20400c001 0x10000000e0008 :=
  nodePacked 16 1 false
    [(0x7bd6fbf57bd03bd6, .force 10 5 (.force 42 58 (.fork 21 31 63))),
    (0x8420040000000420, .force 12 13 (.force 4 8 (.force 21 31 (.fork 38 50 55)))),
    (0x80200000, .force 12 13 (.force 8 4 (.force 10 5 (.force 42 58 (.force 25 59 (.fork 38 50 51))))))]
    [35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20401c001_10008000e0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20401c001_90000000e0008,
     True.intro⟩

public theorem win_20400c001_10008000c0008 : Winning 28 0x20400c001 0x10008000c0008 :=
  nodePacked 51 1 false
    [(0xfff2ffb1f9f10ff2, .force 17 34 (.force 12 13 (.fork 38 25 50))),
    (0x4004402003004, .force 10 5 (.force 42 58 (.force 27 39 (.force 63 21 (.force 47 31 (.force 37 32 (.force 41 45 (.force 43 40 (.fork 11 56 59)))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5004281000_d2440000,
     True.intro⟩

public theorem win_20400c001_90000000c0008 : Winning 28 0x20400c001 0x90000000c0008 :=
  nodePacked 35 1 false
    [(0x7bd0bbb0fbf03bd6, .force 10 5 (.force 34 32 (.force 42 58 (.fork 38 46 50)))),
    (0x4500000000, .force 10 5 (.force 2 6 (.force 12 13 (.force 42 58 (.force 63 21 (.force 46 29 (.fork 62 22 30))))))),
    (0x2400000000000, .force 50 38 (.force 10 5 (.force 32 34 (.force 42 58 (.force 47 37 (.fork 63 21 31)))))),
    (0x8020000000000000, .force 12 13 (.force 50 38 (.force 10 5 (.force 8 4 (.force 58 42 (.force 34 32 (.force 62 54 (.force 30 46 (.force 60 45 (.force 40 20 (.force 56 24 (.fork 11 9 41))))))))))))]
    [5, 10, 16, 17, 42, 50, 58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_502003008_9000000030041,
     moveForcesPacked 34 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 38 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20020ea001_b000a00010028)),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_502003008_90000000b0001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_502003008_9000000070001,
     moveForcesPacked 12 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 38 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20020cb001_b000a00204008)),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_502003008_b000000030001,
     moveForcesPacked 12 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 50 38 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_70012c1000_1008056400100)),
     True.intro⟩

public theorem win_20400c008_3000000020082 : Winning 28 0x20400c008 0x3000000020082 :=
  nodePacked 51 0 false
    [(0xfff0ffbdf9fd0f75, .force 38 50 (.fork 12 13 25)),
    (0x4004002003000, .force 19 35 (.force 27 39 (.force 23 31 (.force 43 63 (.force 11 59 (.force 41 56 (.force 42 40 (.force 60 22 (.fork 45 30 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400c008_3000000020802 : Winning 28 0x20400c008 0x3000000020802 :=
  nodePacked 51 0 false
    [(0xfff0ffbdf9fd07f5, .force 38 50 (.fork 12 13 25)),
    (0x2003000, .force 35 19 (.force 39 27 (.force 38 50 (.force 41 44 (.fork 37 36 45))))),
    (0x4004000000000, .force 19 35 (.force 27 39 (.force 25 24 (.force 22 28 (.force 30 18 (.fork 60 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400c008_7000000020002 : Winning 28 0x20400c008 0x7000000020002 :=
  nodePacked 51 0 false
    [(0xfff0ff3df0fd0ff5, .force 27 39 (.force 25 24 (.fork 12 13 38))),
    (0xc00b003000, .force 11 7 (.force 41 56 (.force 60 22 (.fork 45 30 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204028001_24d0000 : Winning 28 0x204028001 0x24d0000 :=
  nodePacked 28 1 false
    [(0xe000400000006, .force 37 48 (.force 10 5 (.force 42 58 (.force 47 32 (.fork 63 21 31))))),
    (0xfff0ffd9e9b07ff8, .force 49 1 (.force 51 34 (.fork 48 37 50))),
    (0x2000000000, .force 10 5 (.force 42 58 (.force 34 51 (.force 38 46 (.force 14 50 (.force 2 6 (.fork 1 3 49))))))),
    (0x1000000000000, .force 1 49 (.force 3 2 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204028001_104d0000 : Winning 28 0x204028001 0x104d0000 :=
  nodePacked 25 1 false
    [(0x3002088802002, .force 10 5 (.force 42 58 (.fork 21 29 63))),
    (0xfffcffdd60305ffc, .force 24 27 (.force 37 48 (.fork 49 1 13)))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206028001_114d0000,
     True.intro⟩

public theorem win_204028001_2000450080 : Winning 28 0x204028001 0x2000450080 :=
  nodePacked 52 1 false
    [(0x3000000004002, .force 51 34 (.force 27 39 (.force 25 24 (.force 21 29 (.force 42 63 (.fork 10 5 58)))))),
    (0xffe0ff09f0b82f7c, .force 49 1 (.force 51 34 (.force 50 48 (.force 38 14 (.force 25 12 (.fork 27 24 39)))))),
    (0xc00d401001000, .force 1 49 (.force 10 5 (.force 42 58 (.force 21 63 (.force 41 61 (.force 56 11 (.force 40 43 (.fork 60 20 48)))))))),
    (0xa000000, .force 49 1 (.force 51 34 (.force 10 5 (.force 50 48 (.force 14 38 (.force 6 2 (.force 12 13 (.force 9 3 (.fork 8 4 11)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204028001_10002000450000 : Winning 28 0x204028001 0x10002000450000 :=
  nodePacked 7 1 false
    [(0x200000000080e, .force 10 5 (.force 42 58 (.force 21 63 (.force 25 29 (.force 27 24 (.fork 51 34 39)))))),
    (0xffedffddfbb87770, .force 3 11 (.fork 1 2 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_204088001_2000470000 : Winning 28 0x204088001 0x2000470000 :=
  nodePacked 3 1 false
    [(0x3776, .force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0x800, .force 2 1 (.force 10 5 (.force 14 6 (.force 38 50 (.force 51 35 (.fork 12 13 25)))))),
    (0xffffffddfbb04000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204088009_2000470080,
     True.intro⟩

public theorem win_204200003_22000020014 : Winning 28 0x204200003 0x22000020014 :=
  nodePacked 22 3 false
    [(0x1000000000008, .force 23 20 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29))))),
    (0xfffefddc3b98ffe0, .force 18 30 (.force 48 3 (.fork 16 31 32))),
    (0x180010000, .force 18 30 (.force 3 48 (.force 23 20 (.fork 63 42 43)))),
    (0x40000, .force 16 31 (.force 20 23 (.force 24 28 (.force 40 60 (.force 8 56 (.force 42 63 (.fork 25 27 59))))))),
    (0x40000000, .force 16 31 (.force 23 20 (.force 48 32 (.force 3 18 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204200003_22000030004 : Winning 28 0x204200003 0x22000030004 :=
  nodePacked 18 3 false
    [(0x7ffef1ddaa08fff0, .force 3 48 (.force 22 30 (.force 23 20 (.fork 63 42 43)))),
    (0x80051d00000, .force 42 63 (.force 10 58 (.force 5 15 (.force 9 13 (.force 8 11 (.force 12 4 (.fork 3 6 48)))))))]
    [3, 42, 48, 63] (by decide +kernel)
    ⟨moveForcesPacked 22 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204640003_2204003000c),
     moveForcesPacked 22 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204740003_62040830004)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204240003_1022000030004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204240003_8000022000030004,
     True.intro⟩

public theorem win_204200003_22080020004 : Winning 28 0x204200003 0x22080020004 :=
  nodePacked 38 3 false
    [(0x7b79f99979d90ac8, .force 4 55 (.force 14 50 (.force 12 8 (.force 15 13 (.force 10 5 (.fork 42 58 63)))))),
    (0x80000000000110, .force 50 14 (.force 42 63 (.force 34 46 (.force 32 35 (.force 48 16 (.force 18 3 (.force 51 49 (.force 10 58 (.force 15 5 (.force 27 39 (.fork 25 12 24))))))))))),
    (0x400000000009020, .force 50 14 (.force 55 4 (.force 63 42 (.force 51 59 (.force 48 49 (.force 32 16 (.force 35 34 (.fork 3 18 19)))))))),
    (0x400, .force 4 55 (.force 42 63 (.force 34 46 (.force 32 35 (.force 48 16 (.force 12 8 (.force 51 25 (.fork 50 14 49)))))))),
    (0x2000, .force 50 14 (.force 4 55 (.force 12 8 (.force 25 51 (.force 24 27 (.force 36 48 (.force 20 52 (.force 28 16 (.fork 22 19 23))))))))),
    (0x6000402044000, .force 4 55 (.force 8 12 (.force 42 63 (.force 10 58 (.force 9 11 (.fork 5 13 15)))))),
    (0x8000040000000000, .force 4 55 (.force 14 50 (.force 12 8 (.force 15 13 (.force 5 10 (.force 6 7 (.force 22 54 (.force 18 30 (.fork 3 9 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204200003_62000020004 : Winning 28 0x204200003 0x62000020004 :=
  nodePacked 22 3 false
    [(0x1000000000008, .force 23 20 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29))))),
    (0xfffe70dc3b98fff0, .force 18 30 (.force 48 3 (.fork 16 31 32))),
    (0x40000, .force 16 31 (.force 20 23 (.force 24 28 (.force 40 60 (.force 8 56 (.force 12 4 (.fork 48 32 36))))))),
    (0x80000000, .force 18 30 (.force 48 3 (.force 32 16 (.force 20 23 (.force 40 60 (.force 36 44 (.force 12 24 (.fork 4 8 52))))))))]
    [16, 30, 32, 40, 43, 47] (by decide +kernel)
    ⟨moveForcesPacked 18 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204740003_62040830004)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204600003_62040020004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204600003_62100020004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204600003_72000020004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204600003_e2000020004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204600003_862000020004,
     True.intro⟩

public theorem win_204200003_1022000020004 : Winning 28 0x204200003 0x1022000020004 :=
  nodePacked 12 3 false
    [(0x7b70f999f9d90ac8, .force 4 8 (.force 38 55 (.force 14 50 (.force 15 13 (.force 10 5 (.fork 42 58 63)))))),
    (0x400000000000420, .force 4 8 (.force 31 16 (.force 38 55 (.force 14 50 (.force 15 13 (.fork 63 42 47)))))),
    (0x6004400046000, .force 8 4 (.force 16 31 (.force 42 63 (.force 25 59 (.force 24 27 (.force 40 56 (.fork 20 28 60))))))),
    (0x8000000008000, .force 4 8 (.force 31 16 (.force 38 55 (.force 63 42 (.force 29 46 (.force 28 30 (.force 60 44 (.force 50 14 (.force 62 61 (.force 54 58 (.force 6 22 (.force 9 3 (.fork 5 7 13))))))))))))),
    (0x2000000, .force 4 8 (.force 16 31 (.force 38 55 (.force 14 50 (.force 13 15 (.force 9 5 (.force 6 3 (.force 22 54 (.force 20 23 (.force 28 24 (.fork 60 40 44))))))))))),
    (0x8000040000000000, .force 4 8 (.force 31 16 (.force 38 55 (.force 14 50 (.force 13 15 (.force 5 9 (.force 6 7 (.force 22 54 (.force 23 20 (.force 19 27 (.fork 25 28 51))))))))))),
    (0x80000000000000, .force 42 63 (.force 8 4 (.force 25 59 (.force 51 38 (.force 24 27 (.force 40 56 (.force 16 31 (.fork 20 28 60))))))))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204201003_1022000020014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204201003_1022000020104,
     True.intro⟩

public theorem win_204200003_8000022000020004 : Winning 28 0x204200003 0x8000022000020004 :=
  nodePacked 38 3 false
    [(0x7776688c70dc6ee8, .force 16 31 (.force 48 32 (.force 4 55 (.force 12 8 (.force 24 36 (.fork 25 27 51)))))),
    (0x880000000000110, .force 16 31 (.force 50 14 (.force 48 32 (.force 3 18 (.force 51 49 (.force 19 35 (.force 25 12 (.force 24 27 (.fork 28 20 22))))))))),
    (0x1000, .force 16 31 (.force 32 48 (.force 34 35 (.force 4 55 (.force 14 50 (.force 46 42 (.force 30 62 (.force 22 18 (.force 20 23 (.force 36 52 (.fork 40 44 60))))))))))),
    (0x951189010000, .force 4 55 (.force 14 50 (.force 12 8 (.force 15 13 (.force 5 10 (.force 6 7 (.force 22 54 (.force 18 30 (.fork 3 9 48))))))))),
    (0x8000002000000, .force 16 31 (.force 48 32 (.force 18 3 (.force 22 30 (.force 55 4 (.force 54 6 (.force 52 53 (.force 60 56 (.fork 20 23 40))))))))),
    (0x1000000000000, .force 4 55 (.force 14 50 (.force 12 8 (.force 15 13 (.force 5 10 (.force 6 7 (.force 22 54 (.force 23 20 (.force 31 16 (.force 19 27 (.fork 25 28 51)))))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200240040c_1001040004000042,
     True.intro⟩

public theorem win_204200009_570000 : Winning 28 0x204200009 0x570000 :=
  nodePacked 19 1 false
    [(0x2105202400008882, .force 51 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 55 59 (.force 38 4 (.fork 25 12 24))))))),
    (0x4000020000000004, .force 35 51 (.force 34 32 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 8 9 (.force 4 12 (.fork 38 46 55))))))))),
    (0x9efad9d9ea807770, .force 1 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 37 45 48)))))]
    [24, 28, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204280009_1570000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204280009_10570000,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20428000d_40000570002),
     True.intro⟩

public theorem win_204200009_20470000 : Winning 28 0x204200009 0x20470000 :=
  nodePacked 19 1 false
    [(0x6000220400002006, .force 42 63 (.force 10 58 (.force 15 5 (.force 7 11 (.force 51 35 (.force 27 39 (.force 25 24 (.force 8 59 (.fork 12 4 38))))))))),
    (0x9efad9d9db905770, .force 1 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 37 45 48))))),
    (0x105002000008880, .force 35 51 (.force 1 2 (.force 34 32 (.force 41 61 (.force 38 44 (.fork 42 46 63))))))]
    [42] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20428000d_40020470002),
     True.intro⟩

public theorem win_204200009_2000540080 : Winning 28 0x204200009 0x2000540080 :=
  nodePacked 52 1 false
    [(0xe000400020006, .force 42 63 (.force 10 58 (.force 16 31 (.force 48 32 (.force 56 60 (.force 11 41 (.force 8 9 (.force 24 40 (.fork 25 27 59))))))))),
    (0xffe0ffd07b88ff70, .force 16 31 (.force 32 48 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x1000980010000, .force 1 2 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204200009_40000540002 : Winning 28 0x204200009 0x40000540002 :=
  nodePacked 34 2 false
    [(0xbffefbf07b8afff0, .force 16 31 (.fork 32 35 48)),
    (0x1000080010000, .force 35 32 (.fork 51 17 19)),
    (0x100000000, .force 31 16 (.force 51 17 (.force 19 35 (.force 27 23 (.force 15 39 (.force 5 10 (.fork 37 48 53))))))),
    (0x800000000, .force 16 31 (.force 51 17 (.force 48 32 (.force 50 49 (.force 38 14 (.force 4 55 (.fork 12 8 25)))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_602400009_20000a20006,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_602400009_2000020000a20004,
     True.intro⟩

public theorem win_204200009_10002000540000 : Winning 28 0x204200009 0x10002000540000 :=
  nodePacked 7 1 false
    [(0x7beffbcdfb8b7346, .force 15 11 (.force 10 5 (.fork 42 58 63))),
    (0x8400040000008c20, .force 16 31 (.force 32 48 (.force 34 35 (.force 17 51 (.fork 1 2 49)))))]
    [4, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204200089_10002000540010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204200089_10003000540000,
     True.intro⟩

public theorem win_204200081_10042000440000 : Winning 28 0x204200081 0x10042000440000 :=
  nodePacked 38 1 false
    [(0xb70b7b9cf99b000a, .force 4 55 (.force 5 6 (.force 15 10 (.force 12 8 (.fork 14 13 50))))),
    (0x80000000000010, .force 16 31 (.force 32 48 (.force 35 34 (.force 41 44 (.force 1 61 (.force 17 49 (.force 25 29 (.force 51 12 (.fork 3 2 19))))))))),
    (0x6400000000ce60, .force 16 31 (.force 32 48 (.force 34 35 (.force 51 17 (.force 12 25 (.fork 4 8 55)))))),
    (0x800000002003100, .force 16 31 (.force 32 48 (.force 35 34 (.force 4 55 (.force 5 6 (.force 41 44 (.force 15 10 (.fork 11 3 56))))))))]
    [2, 32, 47, 62] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002410408_20084200022,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002410408_20084200820,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002410408_100020084200020,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002410408_2000020084200020,
     True.intro⟩

public theorem win_204200081_11002000440000 : Winning 28 0x204200081 0x11002000440000 :=
  nodePacked 38 1 false
    [(0xee0aff9dfb9b000a, .force 4 55 (.force 5 6 (.force 15 10 (.force 12 8 (.fork 14 13 50))))),
    (0xc400000000ef74, .force 42 63 (.force 34 46 (.force 35 32 (.force 41 44 (.force 1 61 (.fork 17 49 51)))))),
    (0x20000000001000, .force 50 14 (.force 55 4 (.force 23 39 (.force 31 16 (.force 63 42 (.force 3 43 (.fork 15 11 47)))))))]
    [56, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002410408_800084208020,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002410408_8000000084208020,
     True.intro⟩

public theorem win_204200081_8010002000440000 : Winning 28 0x204200081 0x8010002000440000 :=
  nodePacked 38 1 false
    [(0x7fe07b9859980f7e, .force 16 31 (.force 50 14 (.force 48 32 (.force 51 49 (.force 17 34 (.fork 25 12 29)))))),
    (0x8000000001000, .force 16 31 (.force 32 48 (.force 35 34 (.force 41 44 (.force 1 61 (.force 3 2 (.force 50 14 (.fork 11 15 56)))))))),
    (0x38405a203a000, .force 4 55 (.force 6 5 (.force 12 8 (.force 14 50 (.force 2 10 (.fork 3 1 9)))))),
    (0x4000000004000, .force 16 31 (.force 32 48 (.force 34 35 (.force 51 17 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204210001_1000080460000 : Winning 28 0x204210001 0x1000080460000 :=
  nodePacked 41 1 false
    [(0x6bde59dd3b987bde, .force 37 45 (.force 5 53 (.force 10 15 (.fork 42 58 63)))),
    (0x202040000420, .force 56 11 (.force 42 63 (.force 40 43 (.force 20 60 (.fork 24 8 28))))),
    (0x8000, .force 56 11 (.force 37 45 (.force 42 63 (.force 47 32 (.force 40 43 (.force 24 8 (.fork 20 28 60))))))),
    (0x40000000000, .force 1 61 (.force 2 3 (.force 11 56 (.force 37 45 (.force 5 53 (.force 10 15 (.fork 9 8 13))))))),
    (0x8400800000000000, .force 1 61 (.force 3 2 (.force 11 56 (.force 15 7 (.force 37 45 (.fork 5 10 53)))))),
    (0x1020000000000000, .force 56 11 (.force 42 63 (.force 58 10 (.force 59 57 (.force 40 43 (.fork 8 24 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204220001_2000450080 : Winning 28 0x204220001 0x2000450080 :=
  nodePacked 52 1 false
    [(0x3000002000002, .force 42 63 (.force 58 10 (.force 34 51 (.force 38 46 (.force 55 4 (.force 54 53 (.fork 50 14 62))))))),
    (0xffe0ff99d998af7c, .force 25 29 (.force 49 1 (.force 51 34 (.force 50 48 (.fork 38 12 14))))),
    (0xc004420005000, .force 42 63 (.force 10 58 (.force 5 15 (.force 1 49 (.force 41 61 (.force 11 56 (.fork 9 8 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204220001_10002000450000 : Winning 28 0x204220001 0x10002000450000 :=
  nodePacked 7 1 false
    [(0x332302000000a80e, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))),
    (0xccccfdddf9985770, .force 1 49 (.force 41 61 (.force 11 56 (.fork 3 2 15)))),
    (0x2000000, .force 42 63 (.force 10 58 (.force 15 5 (.force 3 11 (.fork 1 2 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20440000c_3040040000002 : Winning 28 0x20440000c 0x3040040000002 :=
  nodePacked 51 0 false
    [(0xeea4c9b5a9b76db1, .force 41 60 (.force 35 19 (.force 38 44 (.force 6 54 (.fork 12 9 25))))),
    (0x150200012009240, .force 35 19 (.force 34 32 (.force 50 18 (.force 38 14 (.fork 41 44 60))))),
    (0x800080000, .force 60 41 (.force 54 57 (.force 38 6 (.force 50 14 (.force 34 18 (.force 62 58 (.force 17 0 (.force 25 12 (.force 21 29 (.force 23 20 (.fork 63 43 61))))))))))),
    (0x4000000000, .force 19 35 (.force 41 60 (.force 25 28 (.force 27 24 (.force 15 39 (.fork 11 7 56)))))),
    (0x1000120000000000, .force 35 19 (.force 34 32 (.force 50 18 (.force 38 14 (.force 6 54 (.fork 12 9 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204400044_1000000044009 : Winning 28 0x204400044 0x1000000044009 :=
  nodePacked 32 1 false
    [(0xbfb6bbb0fbb3bfb2, .force 38 54 (.force 34 35 (.fork 42 46 62))),
    (0x400000080000, .force 38 54 (.force 35 34 (.force 44 41 (.force 36 40 (.force 37 39 (.fork 42 47 62)))))),
    (0x8004c00000000, .force 42 62 (.force 10 58 (.force 37 47 (.force 41 45 (.force 11 56 (.force 8 9 (.force 43 40 (.fork 59 25 27)))))))),
    (0x4000040000000000, .force 38 54 (.force 35 34 (.force 41 44 (.force 37 45 (.force 39 36 (.force 7 52 (.force 55 23 (.fork 4 5 21)))))))),
    (0x40000000000000, .force 35 34 (.force 42 62 (.force 58 10 (.force 37 47 (.force 41 45 (.force 44 38 (.fork 40 36 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204400044_1000000044208 : Winning 28 0x204400044 0x1000000044208 :=
  nodePacked 41 0 false
    [(0xbbbaa9b0bbbbbdb3, .force 42 62 (.force 38 54 (.force 35 44 (.fork 34 32 46)))),
    (0x4404540d40000000, .force 38 54 (.force 37 45 (.force 7 52 (.force 4 5 (.force 55 21 (.fork 39 23 36)))))),
    (0x40004000000000, .force 56 11 (.force 42 62 (.force 40 43 (.force 8 24 (.force 58 10 (.fork 59 25 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204400044_1000000050009 : Winning 28 0x204400044 0x1000000050009 :=
  nodePacked 32 1 false
    [(0xffbaffbcfbb0bbb2, .force 38 54 (.fork 14 10 50)),
    (0x4400, .force 34 35 (.force 42 62 (.fork 38 46 54))),
    (0x44004000000000, .force 10 14 (.fork 42 58 62))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_205410002_100040004000d,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_205410002_500000004000d,
     True.intro⟩

public theorem win_204400044_1000001041008 : Winning 28 0x204400044 0x1000001041008 :=
  nodePacked 36 0 false
    [(0xffbaffadfabbabb3, .force 38 54 (.fork 14 10 50)),
    (0x4400, .force 42 62 (.force 38 54 (.force 37 39 (.force 32 47 (.fork 34 35 46))))),
    (0x44004000000000, .force 42 62 (.fork 10 14 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_204400044_1000100040009 : Winning 28 0x204400044 0x1000100040009 :=
  nodePacked 16 1 false
    [(0xbbfefbfcfbbabbb2, .force 10 14 (.fork 42 58 62)),
    (0x4400040000004400, .force 21 31 (.force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204400044_1001000041008 : Winning 28 0x204400044 0x1001000041008 :=
  nodePacked 24 0 false
    [(0xffbaffadfabbabb3, .force 14 10 (.fork 38 50 54)),
    (0x400, .force 38 54 (.force 42 62 (.force 34 46 (.force 35 32 (.force 41 44 (.force 40 43 (.fork 56 8 11))))))),
    (0x4000, .force 25 27 (.force 19 28 (.force 42 62 (.force 8 59 (.force 56 40 (.force 11 41 (.fork 10 9 58))))))),
    (0x44004000000000, .force 25 27 (.force 19 28 (.force 42 62 (.force 8 59 (.force 56 40 (.force 11 41 (.fork 10 9 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204400044_1001000000040408 : Winning 28 0x204400044 0x1001000000040408 :=
  nodePacked 56 0 false
    [(0x248000000000001, .force 42 62 (.force 41 11 (.force 40 43 (.force 37 45 (.force 32 47 (.force 44 36 (.fork 35 34 38))))))),
    (0x8b2a9b0bbbab3b2, .force 42 62 (.force 38 54 (.force 34 46 (.force 35 32 (.fork 41 11 44))))),
    (0x20000000800, .force 42 62 (.force 38 54 (.force 34 46 (.force 32 35 (.force 37 47 (.force 7 52 (.force 4 5 (.force 39 36 (.fork 55 21 23))))))))),
    (0xa404000040004000, .force 38 54 (.force 41 11 (.force 35 44 (.force 34 32 (.fork 42 46 62))))),
    (0x4000540d00010000, .force 38 54 (.force 41 11 (.force 37 45 (.force 7 52 (.force 4 5 (.force 39 36 (.fork 55 21 23))))))),
    (0x4000000000, .force 62 42 (.force 41 11 (.force 37 45 (.force 7 52 (.force 5 4 (.force 21 53 (.force 1 61 (.force 49 17 (.fork 13 9 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204400044_1001000000044008 : Winning 28 0x204400044 0x1001000000044008 :=
  nodePacked 56 0 false
    [(0x208105d10019081, .force 42 62 (.force 10 58 (.force 11 41 (.force 8 9 (.force 25 59 (.fork 24 27 40)))))),
    (0xacb6a8a0ebba2732, .force 38 54 (.force 41 11 (.force 35 44 (.force 34 32 (.fork 42 46 62))))),
    (0x800, .force 42 62 (.force 58 10 (.force 59 57 (.force 8 25 (.force 40 24 (.force 41 43 (.force 37 45 (.force 32 47 (.force 35 34 (.fork 44 36 38)))))))))),
    (0x4000450000000000, .force 41 11 (.force 37 45 (.force 7 52 (.force 4 5 (.force 38 54 (.force 55 21 (.fork 39 23 36))))))),
    (0x20000000000, .force 42 62 (.force 58 10 (.force 59 57 (.force 25 8 (.force 38 54 (.force 51 12 (.force 63 55 (.force 0 21 (.fork 34 17 46))))))))),
    (0x40000000000000, .force 41 11 (.force 42 62 (.force 40 43 (.force 8 24 (.force 58 10 (.fork 59 25 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204400044_1011000000040008 : Winning 28 0x204400044 0x1011000000040008 :=
  nodePacked 56 0 false
    [(0xaaeefbfdfbbbbbb3, .force 10 14 (.fork 42 58 62)),
    (0x4400, .force 42 62 (.force 38 54 (.force 41 11 (.force 35 44 (.fork 34 32 46))))),
    (0x4400040000000000, .force 14 10 (.fork 38 50 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_204400044_1101000000040008 : Winning 28 0x204400044 0x1101000000040008 :=
  nodePacked 52 0 false
    [(0xaaeefbfdfbbbbbb3, .force 10 14 (.fork 42 58 62)),
    (0x4400040000004400, .force 38 54 (.force 7 37 (.force 4 5 (.force 21 55 (.fork 20 23 36)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
