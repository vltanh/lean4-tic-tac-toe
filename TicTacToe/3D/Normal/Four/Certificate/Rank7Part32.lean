module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1000802401003_1048020000082008 : Winning 26 0x1000802401003 0x1048020000082008 :=
  nodePacked 57 2 false
    [(0xe0a6f0e7fca7cee4, .force 8 4 (.force 24 36 (.force 59 42 (.fork 56 40 58)))),
    (0xd100c0000000110, .force 16 32 (.force 24 36 (.force 26 27 (.force 20 28 (.fork 21 23 31))))),
    (0x11001100000, .force 32 16 (.force 33 34 (.force 17 49 (.force 8 4 (.force 42 59 (.fork 21 29 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000802401003_1208020000082008 : Winning 26 0x1000802401003 0x1208020000082008 :=
  nodePacked 54 2 false
    [(0xec26fca7fc07cea4, .force 4 8 (.force 36 24 (.force 20 52 (.force 38 6 (.fork 21 23 55))))),
    (0x4000000150, .force 16 32 (.force 24 36 (.force 20 28 (.force 26 27 (.fork 21 23 31))))),
    (0x190011001b00000, .force 32 16 (.force 38 6 (.force 34 33 (.force 42 46 (.fork 8 4 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000802501001_1048021000080008 : Winning 26 0x1000802501001 0x1048021000080008 :=
  nodePacked 57 1 false
    [(0x6536f9e7fd07eee6, .force 8 4 (.force 42 59 (.fork 21 23 63))),
    (0x8880040000000110, .force 16 32 (.force 24 28 (.force 26 27 (.fork 21 23 31)))),
    (0xa00000, .force 16 32 (.force 8 4 (.force 24 28 (.force 59 42 (.fork 56 40 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000802501001_1208021000080008 : Winning 26 0x1000802501001 0x1208021000080008 :=
  nodePacked 54 1 false
    [(0xed36fda7fd07eea6, .force 4 8 (.force 38 6 (.fork 21 23 55))),
    (0x80004000000150, .force 21 23 (.force 63 42 (.fork 29 17 46))),
    (0xa00000, .force 32 16 (.force 34 33 (.force 38 6 (.force 42 46 (.fork 8 4 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000802611000_1000124014000800 : Winning 26 0x1000802611000 0x1000124014000800 :=
  nodePacked 56 0 false
    [(0x11101000111, .force 29 17 (.force 63 46 (.force 58 53 (.force 59 57 (.force 51 55 (.force 3 19 (.fork 23 20 43))))))),
    (0xeefaeca6e89ea6ee, .force 0 32 (.force 8 4 (.fork 24 36 40)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100280220400a_10e124004000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100280220400a_e124004000800,
     True.intro⟩

public theorem win_1000802611000_1000124014004000 : Winning 26 0x1000802611000 0x1000124014004000 :=
  nodePacked 50 0 false
    [(0xeef0edb7c990a7f7, .force 51 49 (.force 19 3 (.fork 17 18 29))),
    (0xa0000200e0008, .force 0 32 (.force 8 4 (.fork 42 59 63)))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002000605810_1114024804000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002000605810_1114124004000000,
     True.intro⟩

public theorem win_1000802611000_1004124014000000 : Winning 26 0x1000802611000 0x1004124014000000 :=
  nodePacked 14 0 false
    [(0x8800051100000111, .force 13 15 (.force 17 29 (.force 18 19 (.force 33 3 (.fork 49 1 37))))),
    (0x66fae8a6e99ea6ee, .force 0 32 (.force 8 4 (.fork 42 59 63)))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000802615000_1004124014000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000802615000_1104124014000000,
     True.intro⟩

public theorem win_1000802611000_1100124014000000 : Winning 26 0x1000802611000 0x1100124014000000 :=
  nodePacked 11 0 false
    [(0x8800051100000111, .force 17 29 (.force 18 19 (.force 3 33 (.force 7 15 (.force 9 6 (.force 20 23 (.force 37 52 (.force 5 53 (.fork 13 1 49))))))))),
    (0x66fae8a6e99ea6ee, .force 0 32 (.force 8 4 (.fork 42 59 63)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000802611800_1100124014004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000802611800_1104124014000000,
     True.intro⟩

public theorem win_1000802614000_4124004080800 : Winning 26 0x1000802614000 0x4124004080800 :=
  nodePacked 56 0 false
    [(0x10100000001, .force 20 23 (.force 52 60 (.force 36 4 (.fork 24 12 28)))),
    (0xeeeaeca6f906b7fe, .force 0 32 (.force 60 52 (.fork 20 23 40))),
    (0x1010001000900000, .force 32 0 (.force 33 34 (.force 17 29 (.force 49 1 (.force 37 13 (.force 42 47 (.force 59 8 (.force 58 57 (.fork 53 5 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000802614000_4124014000800 : Winning 26 0x1000802614000 0x4124014000800 :=
  nodePacked 56 0 false
    [(0x100000001, .force 17 29 (.force 18 19 (.force 3 33 (.force 23 20 (.force 43 63 (.force 39 47 (.force 7 55 (.fork 52 37 60)))))))),
    (0xeeeaecb6e90eb7fe, .force 60 52 (.force 20 23 (.fork 0 32 40))),
    (0x10010000900000, .force 32 0 (.force 17 29 (.force 18 19 (.fork 33 3 34))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_204401400008c_1000200248e000,
     True.intro⟩

public theorem win_1000802614000_4124014001000 : Winning 26 0x1000802614000 0x4124014001000 :=
  nodePacked 60 0 false
    [(0x100000001, .force 23 20 (.force 17 29 (.force 18 19 (.force 3 33 (.force 63 43 (.force 53 58 (.force 37 5 (.fork 52 7 56)))))))),
    (0xeeeaecb6e90eaffe, .force 56 52 (.force 20 23 (.fork 0 32 40))),
    (0x10010000900000, .force 17 29 (.force 18 19 (.force 32 0 (.fork 33 3 34))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1028042020009_1208202208008000,
     True.intro⟩

public theorem win_1000802614000_4124104080000 : Winning 26 0x1000802614000 0x4124104080000 :=
  nodePacked 36 0 false
    [(0xeefaeda6e806a7ff, .force 24 12 (.fork 20 23 28)),
    (0x1000000010900000, .force 29 17 (.force 12 24 (.force 13 15 (.force 37 49 (.force 53 5 (.fork 63 46 58)))))),
    (0x1000000, .force 20 23 (.force 29 17 (.force 52 4 (.force 37 7 (.force 13 49 (.force 45 61 (.force 15 12 (.fork 60 30 56))))))))]
    [11, 12, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1001802614000_4124104080800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1001802614000_4124104081000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1001802614000_104124104080000,
     True.intro⟩

public theorem win_1000802614000_104124004080000 : Winning 26 0x1000802614000 0x104124004080000 :=
  nodePacked 11 0 false
    [(0x40000000001, .force 20 23 (.force 29 17 (.force 24 28 (.force 12 36 (.force 15 13 (.force 7 3 (.force 37 52 (.force 53 5 (.fork 63 46 58))))))))),
    (0x3072e8a6f996b0ba, .force 0 32 (.force 42 63 (.force 8 59 (.force 10 9 (.fork 2 6 62))))),
    (0x4e88000000000744, .force 20 23 (.force 29 17 (.force 24 28 (.force 12 36 (.force 63 46 (.fork 0 32 42)))))),
    (0x8000011000000000, .force 17 29 (.force 32 0 (.force 33 34 (.force 49 1 (.force 37 13 (.force 7 52 (.fork 3 15 18)))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000802614800_104124104080000,
     True.intro⟩

public theorem win_1000802614000_104124014000000 : Winning 26 0x1000802614000 0x104124014000000 :=
  nodePacked 11 0 false
    [(0x100000001, .force 23 20 (.force 17 29 (.force 19 18 (.force 3 51 (.force 43 63 (.fork 27 31 59)))))),
    (0xeefaedb00990a7f6, .force 17 29 (.force 18 19 (.force 32 0 (.fork 33 3 34)))),
    (0x6e00e0008, .force 0 32 (.force 42 63 (.force 8 59 (.force 10 9 (.fork 2 6 62)))))]
    [12, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000802614800_104124014001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000802614800_1104124014000000,
     True.intro⟩

public theorem win_1000802614000_1004124014000000 : Winning 26 0x1000802614000 0x1004124014000000 :=
  nodePacked 12 0 false
    [(0x8800051100000111, .force 13 15 (.force 17 29 (.force 18 19 (.force 33 3 (.fork 49 1 37))))),
    (0x66fae8a6e99ea6ee, .force 0 32 (.force 8 4 (.fork 42 59 63)))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000802615000_1004124014000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000802615000_1104124014000000,
     True.intro⟩

public theorem win_1000804411200_248124002000000 : Winning 26 0x1000804411200 0x248124002000000 :=
  nodePacked 60 0 false
    [(0xedb6edb5b9baedb7, .force 18 30 (.fork 3 6 33)),
    (0x240040048, .force 37 15 (.fork 52 7 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000804411200_1208124002000000 : Winning 26 0x1000804411200 0x1208124002000000 :=
  nodePacked 54 0 false
    [(0xedb6edb5b9baedb7, .force 3 6 (.fork 18 30 33)),
    (0x240040048, .force 21 31 (.force 20 23 (.fork 24 28 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000804421001_1048000000290008 : Winning 26 0x1000804421001 0x1048000000290008 :=
  nodePacked 57 1 false
    [(0xeca6de47a2846666, .force 4 8 (.force 36 24 (.force 37 15 (.fork 52 7 20)))),
    (0x110011009100110, .force 30 18 (.force 15 37 (.force 14 13 (.force 62 46 (.force 42 2 (.fork 10 5 58)))))),
    (0x20a050008880, .force 8 4 (.force 24 36 (.force 56 40 (.force 59 58 (.fork 25 27 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000804421001_1208000000290008 : Winning 26 0x1000804421001 0x1208000000290008 :=
  nodePacked 54 1 false
    [(0xedb2ff97fb940fb6, .force 38 6 (.force 14 50 (.fork 15 13 37))),
    (0x4004000006040, .force 4 8 (.force 36 24 (.force 37 15 (.fork 52 7 20)))),
    (0x2000008000, .force 38 6 (.force 50 14 (.force 62 58 (.force 2 42 (.fork 18 30 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000804621000_800400208000b : Winning 26 0x1000804621000 0x800400208000b :=
  nodePacked 2 4 false
    [(0xbbb2fb97f9950bb0, .force 42 62 (.force 10 58 (.force 14 6 (.fork 15 13 37)))),
    (0x444404200000e440, .force 20 23 (.force 30 18 (.force 31 16 (.force 28 29 (.force 36 24 (.force 52 4 (.fork 60 44 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000804621000_800400208000d : Winning 26 0x1000804621000 0x800400208000d :=
  nodePacked 1 4 false
    [(0xddd4dd95f9956ff0, .force 41 61 (.force 33 49 (.fork 37 15 45))),
    (0x2222222200008000, .force 20 23 (.force 30 18 (.force 31 16 (.force 28 29 (.force 36 24 (.force 52 4 (.fork 60 44 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000814600200_200124082001000 : Winning 26 0x1000814600200 0x200124082001000 :=
  nodePacked 51 0 false
    [(0xfdf6edb52993edf7, .force 18 30 (.fork 3 19 33)),
    (0x8, .force 18 30 (.force 20 23 (.force 16 24 (.force 0 32 (.fork 17 19 34))))),
    (0x2400c0000, .force 37 15 (.force 52 7 (.force 53 5 (.force 55 54 (.fork 63 58 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000814600200_208124082000000 : Winning 26 0x1000814600200 0x208124082000000 :=
  nodePacked 12 0 false
    [(0xedb6edb5299bedb7, .force 3 6 (.fork 18 30 33)),
    (0x240040048, .force 20 23 (.fork 24 16 36))]
    [54, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000814601200_248124082000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000814601200_1208124082000000,
     True.intro⟩

public theorem win_1000814601000_8124082000200 : Winning 26 0x1000814601000 0x8124082000200 :=
  nodePacked 57 0 false
    [(0xfdf6eda76006edff, .force 20 23 (.fork 24 16 36)),
    (0x1001910000, .force 37 15 (.force 52 7 (.force 56 60 (.force 58 59 (.fork 53 5 63))))),
    (0x8080000, .force 24 36 (.fork 20 16 23))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000814601000_208124082000000 : Winning 26 0x1000814601000 0x208124082000000 :=
  nodePacked 9 0 false
    [(0xedb6edb5299bedb7, .force 3 6 (.fork 18 30 33)),
    (0x240040048, .force 20 23 (.fork 24 16 36))]
    [54, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000814601200_248124082000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000814601200_1208124082000000,
     True.intro⟩

public theorem win_1002000704800_104024804800000 : Winning 26 0x1002000704800 0x104024804800000 :=
  nodePacked 44 0 false
    [(0x6ee2e587ea060777, .force 7 52 (.force 15 3 (.force 12 13 (.force 24 36 (.fork 28 16 60))))),
    (0x800808000009a008, .force 52 7 (.force 36 4 (.force 40 32 (.force 60 0 (.fork 12 24 28))))),
    (0x1010001011001080, .force 53 5 (.force 63 58 (.force 42 0 (.force 47 32 (.force 46 45 (.fork 62 2 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002000704800_104124004800000 : Winning 26 0x1002000704800 0x104124004800000 :=
  nodePacked 35 0 false
    [(0xfee2ed15c1002777, .force 7 52 (.force 3 15 (.force 18 33 (.force 19 51 (.force 17 16 (.fork 25 28 29)))))),
    (0x800823a0e9008, .force 5 53 (.force 7 52 (.force 6 4 (.force 2 10 (.force 42 62 (.force 32 47 (.fork 0 16 63))))))),
    (0x10000000010080, .force 53 5 (.force 63 58 (.force 42 0 (.force 47 32 (.force 15 31 (.force 12 13 (.force 46 29 (.fork 62 2 30))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002008004019_1800800200b000 : Winning 26 0x1002008004019 0x1800800200b000 :=
  nodePacked 38 1 false
    [(0x4000604040006, .force 32 16 (.force 42 47 (.fork 21 55 63))),
    (0xffe2ff19f1fb0fe0, .force 18 33 (.force 50 26 (.fork 2 1 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002008004019_1800c00000b000 : Winning 26 0x1002008004019 0x1800c00000b000 :=
  nodePacked 25 1 false
    [(0xffe6ff1050d00fe6, .force 16 32 (.force 18 33 (.force 17 19 (.force 26 24 (.fork 21 29 31))))),
    (0x105010000, .force 1 2 (.force 33 18 (.force 17 49 (.force 41 45 (.fork 21 29 61))))),
    (0xea02e0000, .force 2 1 (.force 26 24 (.force 10 6 (.force 42 58 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002008024009_800800204b000 : Winning 26 0x1002008024009 0x800800204b000 :=
  nodePacked 38 1 false
    [(0x7bd2731671d80bf6, .force 32 16 (.force 42 47 (.force 63 21 (.force 58 53 (.fork 26 10 50))))),
    (0x200400, .force 1 2 (.force 32 16 (.force 33 49 (.force 41 45 (.fork 35 34 44))))),
    (0x84248c0984010000, .force 2 1 (.force 6 10 (.force 22 54 (.force 60 41 (.fork 52 7 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002008024009_800c00004b000 : Winning 26 0x1002008024009 0x800c00004b000 :=
  nodePacked 25 1 false
    [(0xfff6ff1e50d80ff6, .force 16 32 (.force 26 24 (.fork 21 29 31))),
    (0x185010000, .force 21 29 (.force 63 42 (.fork 53 5 58))),
    (0x20200000, .force 2 1 (.force 10 6 (.force 26 24 (.force 42 58 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002080041408_8000204610020 : Winning 26 0x1002080041408 0x8000204610020 :=
  nodePacked 23 0 false
    [(0x3ff673dd7b1a0991, .force 6 9 (.force 14 2 (.force 63 43 (.fork 15 13 47)))),
    (0x400084000000e006, .force 9 6 (.force 11 8 (.force 27 19 (.fork 43 59 63)))),
    (0x240, .force 63 43 (.force 15 47 (.force 7 11 (.force 39 55 (.fork 36 24 38))))),
    (0x8000080000000000, .force 9 6 (.force 11 8 (.force 7 15 (.force 36 24 (.fork 39 38 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002242801000_2000004750000 : Winning 26 0x1002242801000 0x2000004750000 :=
  nodePacked 31 0 false
    [(0xfff4ff0d20026fff, .force 19 27 (.force 38 51 (.fork 36 24 39))),
    (0x10008000, .force 24 36 (.force 19 27 (.force 41 45 (.force 9 57 (.force 3 6 (.fork 51 35 38)))))),
    (0x800d009000000, .force 28 29 (.force 60 44 (.fork 45 15 41)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10022c2801000_20000047d0000,
     True.intro⟩

public theorem win_1002242801000_2000084740000 : Winning 26 0x1002242801000 0x2000084740000 :=
  nodePacked 16 0 false
    [(0xfff4ff0d380aefff, .force 36 24 (.fork 38 39 51)),
    (0x800d001000000, .force 32 0 (.force 45 41 (.force 60 15 (.force 44 28 (.fork 47 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002440000409_8040104440004 : Winning 26 0x1002440000409 0x8040104440004 :=
  nodePacked 62 1 false
    [(0xbff6bbdabbbb0002, .force 14 46 (.force 15 5 (.force 11 7 (.force 12 13 (.fork 9 6 8))))),
    (0x2bd0, .force 46 14 (.force 15 5 (.force 60 45 (.force 63 61 (.force 29 12 (.fork 31 28 47)))))),
    (0x400000005000, .force 15 5 (.force 11 7 (.force 8 9 (.force 60 45 (.force 56 52 (.fork 40 20 24))))))]
    [5, 15] (by decide +kernel)
    ⟨transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_1004004402284_1004000004d048,
     transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_1004004402284_4200004d048,
     True.intro⟩

public theorem win_1002440000409_8040104440020 : Winning 26 0x1002440000409 0x8040104440020 :=
  nodePacked 15 1 false
    [(0x4004000007042, .force 60 45 (.force 40 20 (.force 56 52 (.force 8 24 (.fork 11 7 9))))),
    (0xfff2fb9abbbb0010, .force 2 1 (.force 6 14 (.force 11 7 (.fork 9 8 12)))),
    (0x80, .force 60 45 (.force 40 20 (.force 56 52 (.force 8 24 (.force 9 11 (.fork 12 4 6)))))),
    (0x900, .force 2 1 (.force 14 6 (.force 45 60 (.force 46 62 (.force 47 44 (.force 63 31 (.fork 12 13 29)))))))]
    [2, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002440008409_8040104440024,
     moveForcesPacked 60 45 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_10060064020c4_d204000004d008)),
     True.intro⟩

public theorem win_1002482404000_4004004230010 : Winning 26 0x1002482404000 0x4004004230010 :=
  nodePacked 55 0 false
    [(0xff6aff1b6004bf6f, .force 19 28 (.force 23 27 (.fork 7 39 52))),
    (0x10008019900080, .force 13 49 (.force 15 12 (.force 47 63 (.force 42 32 (.force 2 62 (.force 8 59 (.force 10 6 (.force 5 0 (.fork 9 1 11)))))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008482001408_8000008078021,
     True.intro⟩

public theorem win_1002482404000_4004004238000 : Winning 26 0x1002482404000 0x4004004238000 :=
  nodePacked 3 0 false
    [(0xff72ff9068803fe7, .force 19 28 (.force 33 18 (.fork 35 32 51))),
    (0x200040000, .force 19 28 (.force 52 7 (.fork 60 41 56))),
    (0x8000911180000, .force 18 33 (.force 52 7 (.fork 60 41 56)))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002482404008_4004004238010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002482404008_84004004238000,
     True.intro⟩

public theorem win_1002482404000_40040042b0000 : Winning 26 0x1002482404000 0x40040042b0000 :=
  nodePacked 18 0 false
    [(0xee6afd997990b767, .force 52 7 (.force 60 56 (.fork 3 33 41))),
    (0x8, .force 13 49 (.force 15 12 (.force 63 47 (.force 52 7 (.force 60 56 (.force 45 30 (.fork 61 29 62))))))),
    (0x1110020000000880, .force 13 49 (.force 33 3 (.force 15 12 (.force 47 63 (.fork 32 35 42))))),
    (0x200000000, .force 49 13 (.force 52 7 (.force 60 56 (.force 41 3 (.force 57 9 (.force 53 61 (.fork 54 51 55)))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002482444000_40040042b0010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002482444000_840040042b0000,
     True.intro⟩

public theorem win_1002482404000_84004004230000 : Winning 26 0x1002482404000 0x84004004230000 :=
  nodePacked 4 0 false
    [(0xff68ff0968040765, .force 19 28 (.force 13 49 (.force 12 15 (.force 52 7 (.fork 36 20 24))))),
    (0x200020000a00a, .force 52 7 (.force 36 20 (.force 60 56 (.force 12 24 (.fork 28 19 44))))),
    (0x10009001900880, .force 13 49 (.force 12 15 (.force 8 0 (.force 42 59 (.force 62 2 (.force 30 46 (.fork 28 19 29))))))),
    (0x10001000, .force 7 52 (.force 6 5 (.force 2 10 (.force 42 62 (.force 32 47 (.force 33 35 (.force 41 45 (.fork 3 18 60))))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002482404010_840040042b0000,
     True.intro⟩

public theorem win_1002802004088_806000004b000 : Winning 26 0x1002802004088 0x806000004b000 :=
  nodePacked 27 0 false
    [(0x77727003f07b0f73, .force 26 24 (.force 38 50 (.force 39 36 (.force 23 55 (.fork 43 47 63))))),
    (0x4005405000004, .force 22 52 (.force 19 28 (.force 23 31 (.force 39 55 (.fork 43 47 63))))),
    (0x8000800000800000, .force 22 52 (.force 26 24 (.force 38 50 (.force 6 54 (.force 2 10 (.force 0 1 (.force 5 4 (.force 16 32 (.fork 21 31 53))))))))),
    (0x880008000000000, .force 22 52 (.force 19 28 (.force 23 31 (.force 21 20 (.force 53 5 (.fork 63 43 58))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a004088_807000004b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a004088_80e000004b000,
     True.intro⟩

public theorem win_1002802004088_806000040b000 : Winning 26 0x1002802004088 0x806000040b000 :=
  nodePacked 21 0 false
    [(0x200040003, .force 5 53 (.force 4 6 (.force 38 55 (.force 26 50 (.force 27 24 (.force 31 16 (.force 39 36 (.force 43 47 (.fork 23 19 63))))))))),
    (0x1ff0901091980f70, .force 17 29 (.force 33 18 (.force 1 49 (.force 32 34 (.fork 0 2 16))))),
    (0x500010000, .force 5 53 (.force 6 4 (.force 2 10 (.force 17 29 (.force 33 18 (.fork 1 0 49)))))),
    (0xa006604060020000, .force 5 53 (.force 6 4 (.force 2 10 (.force 0 1 (.force 32 16 (.fork 33 18 34)))))),
    (0x4000000, .force 5 53 (.force 6 4 (.force 17 29 (.force 18 33 (.force 16 19 (.force 0 32 (.fork 2 1 10)))))))]
    [2, 27, 39, 40, 43, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002802204088_806000040b004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002802204088_806000840b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002802204088_806800040b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002802204088_807000040b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002802204088_80e000040b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002802204088_400806000040b000,
     True.intro⟩

public theorem win_1002802004088_806000800b000 : Winning 26 0x1002802004088 0x806000800b000 :=
  nodePacked 39 0 false
    [(0x7f767157757f0f77, .force 43 47 (.fork 23 55 63)),
    (0x8080800080800000, .force 38 36 (.force 18 33 (.force 26 50 (.fork 22 30 52))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100400c082808_8008000e0d000,
     True.intro⟩

public theorem win_1002802004088_806020000b000 : Winning 26 0x1002802004088 0x806020000b000 :=
  nodePacked 39 0 false
    [(0x7f7671557d7f0f77, .force 43 47 (.fork 23 55 63)),
    (0x80000000800000, .force 43 47 (.force 38 36 (.force 26 50 (.force 24 27 (.force 22 52 (.force 30 18 (.force 28 19 (.force 31 29 (.fork 16 20 21))))))))),
    (0x8000800080000000, .force 38 36 (.force 22 52 (.force 6 54 (.force 55 23 (.fork 4 5 21)))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100400c082808_8000000e4d000,
     True.intro⟩

public theorem win_1002802004088_806800000b000 : Winning 26 0x1002802004088 0x806800000b000 :=
  nodePacked 27 0 false
    [(0xffe6f055b0bb0f77, .force 18 33 (.force 22 52 (.fork 26 24 30))),
    (0x204040000, .force 22 52 (.force 19 28 (.force 23 31 (.force 21 20 (.force 53 5 (.fork 63 43 58)))))),
    (0x1000000, .force 18 33 (.force 22 52 (.force 19 28 (.force 16 17 (.force 31 23 (.fork 26 21 30)))))),
    (0x40000000, .force 18 33 (.force 22 52 (.force 19 28 (.force 16 17 (.force 31 23 (.fork 26 21 24)))))),
    (0x10000000000000, .force 18 33 (.force 26 24 (.force 22 30 (.force 19 28 (.force 16 17 (.fork 31 21 23))))))]
    [22, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a004088_806800040b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a004088_807800000b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a004088_80e800000b000,
     True.intro⟩

public theorem win_1002802004088_807000000b000 : Winning 26 0x1002802004088 0x807000000b000 :=
  nodePacked 43 0 false
    [(0x7f7670577d7f0f77, .force 39 47 (.fork 23 55 63)),
    (0x8080000080800000, .force 18 33 (.force 22 52 (.force 26 30 (.force 38 50 (.fork 39 36 47))))),
    (0x800000000000, .force 63 23 (.force 53 58 (.force 21 5 (.force 17 29 (.force 18 33 (.force 19 16 (.fork 22 28 52)))))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1004004882808_800000870d000,
     True.intro⟩

public theorem win_1002802004088_80e000000b000 : Winning 26 0x1002802004088 0x80e000000b000 :=
  nodePacked 40 0 false
    [(0x100000500000005, .force 18 33 (.force 22 52 (.force 26 30 (.force 27 24 (.force 19 28 (.force 31 23 (.fork 16 17 21))))))),
    (0xaee6f050b10a0772, .force 33 18 (.force 52 22 (.force 60 56 (.force 0 20 (.fork 32 16 34))))),
    (0x4000000044a00800, .force 33 18 (.force 32 34 (.force 0 16 (.force 60 20 (.fork 52 22 56))))),
    (0x1000000000010000, .force 18 33 (.force 22 52 (.force 28 19 (.force 30 26 (.force 46 62 (.force 29 31 (.force 21 17 (.force 5 53 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))))),
    (0x200040000, .force 52 22 (.force 60 56 (.force 20 0 (.force 4 36 (.force 5 6 (.force 21 53 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 24 27 28)))))))))),
    (0x100000, .force 18 33 (.force 22 52 (.force 19 28 (.force 16 17 (.force 26 30 (.force 27 24 (.fork 31 21 23))))))),
    (0x10000000000000, .force 33 18 (.force 32 34 (.force 0 16 (.force 2 1 (.force 6 10 (.force 5 4 (.force 20 60 (.force 21 53 (.force 17 29 (.force 22 23 (.force 36 44 (.force 28 19 (.fork 38 39 54)))))))))))))]
    [22, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1004004182808_8020000e0d000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1004004182808_8008000e0d000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1004004182808_8000008e0d000,
     True.intro⟩

public theorem win_1002802004088_1806000000b000 : Winning 26 0x1002802004088 0x1806000000b000 :=
  nodePacked 39 0 false
    [(0x7f6671577d7f0f77, .force 43 47 (.fork 23 55 63)),
    (0x8000800080800000, .force 38 36 (.force 18 33 (.force 26 50 (.force 22 30 (.force 6 54 (.force 2 10 (.force 0 1 (.force 16 32 (.fork 19 17 28))))))))),
    (0x80000000000000, .force 33 18 (.force 32 34 (.force 0 16 (.force 2 1 (.force 6 10 (.force 5 4 (.force 43 47 (.force 63 23 (.fork 53 21 58)))))))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100400c082808_108000000e0d000,
     True.intro⟩

public theorem win_1002802224000_4124024000020 : Winning 26 0x1002802224000 0x4124024000020 :=
  nodePacked 0 1 false
    [(0x7efa6996d9dcb7de, .force 32 16 (.fork 42 47 63)),
    (0x8000840100010000, .force 49 13 (.force 1 33 (.force 3 2 (.fork 51 19 34))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002802224001_4124024000820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002802224001_104124024000020,
     True.intro⟩

public theorem win_1002802224000_4124024000800 : Winning 26 0x1002802224000 0x4124024000800 :=
  nodePacked 56 0 false
    [(0x50d88d97d9dd85dd, .force 49 13 (.force 53 5 (.force 58 63 (.fork 57 59 61)))),
    (0xa622000000002222, .force 52 60 (.force 22 7 (.force 28 19 (.force 20 23 (.force 24 16 (.fork 36 4 12)))))),
    (0x800600000001000, .force 60 52 (.force 53 5 (.force 49 13 (.force 61 57 (.fork 63 58 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002802224000_104124024000000 : Winning 26 0x1002802224000 0x104124024000000 :=
  nodePacked 11 0 false
    [(0x6ef0ad95c9d00777, .force 13 49 (.force 15 12 (.force 3 7 (.force 18 33 (.fork 19 16 51))))),
    (0xa0002000c2008, .force 53 5 (.force 63 58 (.force 42 0 (.force 47 32 (.force 43 39 (.fork 59 8 27)))))),
    (0x9000400010019080, .force 49 13 (.force 33 1 (.force 34 32 (.force 51 0 (.fork 3 18 19)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004001202088_200a00e008000 : Winning 26 0x1004001202088 0x200a00e008000 :=
  nodePacked 51 0 false
    [(0xff74ff0ff0df4d07, .force 4 55 (.force 12 36 (.fork 6 5 9))),
    (0x80001000001270, .force 35 19 (.force 33 18 (.force 34 32 (.force 42 46 (.fork 0 17 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004001202088_a00200e008000 : Winning 26 0x1004001202088 0xa00200e008000 :=
  nodePacked 39 0 false
    [(0xff74ff1ff05f5f67, .fork 55 4 23),
    (0x80000000800010, .force 12 36 (.force 9 6 (.force 1 5 (.force 41 61 (.force 44 35 (.fork 60 22 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004003009008_104800b008000000 : Winning 26 0x1004003009008 0x104800b008000000 :=
  nodePacked 57 0 false
    [(0xedb6fd0ff4ff6db7, .fork 9 6 41),
    (0x40, .force 11 7 (.force 9 41 (.force 10 8 (.force 13 14 (.fork 5 0 1))))),
    (0x200, .force 18 33 (.force 14 13 (.force 50 26 (.force 2 34 (.force 10 6 (.fork 0 1 5)))))),
    (0x20000000000, .force 11 7 (.force 9 6 (.force 10 8 (.force 13 14 (.fork 5 0 1)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004003009008_120800b008000000 : Winning 26 0x1004003009008 0x120800b008000000 :=
  nodePacked 54 0 false
    [(0xedb6ff0ff4bf6db7, .fork 6 9 22),
    (0x400240, .force 18 33 (.force 14 13 (.force 50 26 (.force 62 58 (.force 34 2 (.fork 46 30 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004008002409_804800001d000 : Winning 26 0x1004008002409 0x804800001d000 :=
  nodePacked 25 1 false
    [(0x6, .force 26 24 (.force 33 18 (.force 37 49 (.force 41 45 (.force 56 11 (.fork 60 22 52)))))),
    (0xfff47b1cf5f00bf0, .force 33 18 (.force 49 37 (.fork 1 2 17))),
    (0x28023000e0000, .force 1 2 (.force 9 5 (.force 11 8 (.force 41 57 (.fork 26 24 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004008002409_804800002d000 : Winning 26 0x1004008002409 0x804800002d000 :=
  nodePacked 41 1 false
    [(0xeff6e930e7f00bf6, .force 32 16 (.force 35 44 (.fork 33 18 34))),
    (0x1000100f100d0000, .force 1 2 (.force 9 5 (.force 11 8 (.force 26 56 (.fork 25 24 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004008002409_804800004d000 : Winning 26 0x1004008002409 0x804800004d000 :=
  nodePacked 41 1 false
    [(0xeff66026f7a00bf6, .force 32 16 (.force 44 35 (.force 40 36 (.fork 60 20 22)))),
    (0x10009819001b0000, .force 1 2 (.force 9 5 (.force 11 8 (.force 26 56 (.fork 25 24 57))))),
    (0x10000400000, .force 35 44 (.force 32 16 (.force 33 34 (.force 45 37 (.force 61 29 (.fork 1 2 21))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004008002409_804820000d000 : Winning 26 0x1004008002409 0x804820000d000 :=
  nodePacked 60 1 false
    [(0xaff66024f7ae0bf2, .force 41 22 (.force 32 16 (.force 44 35 (.fork 40 20 36)))),
    (0x4000880000000004, .force 40 20 (.force 32 16 (.force 44 36 (.fork 41 22 35)))),
    (0x111900110000, .force 1 2 (.force 9 5 (.force 11 8 (.force 56 52 (.fork 41 22 26))))),
    (0x20000400000, .force 40 20 (.force 56 52 (.force 8 24 (.force 9 11 (.fork 1 2 5)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004008002409_804840000d000 : Winning 26 0x1004008002409 0x804840000d000 :=
  nodePacked 41 1 false
    [(0xeff66022f7ae0bf6, .force 32 16 (.force 44 35 (.force 40 36 (.fork 60 20 22)))),
    (0x991900510000, .force 33 18 (.force 37 45 (.force 49 25 (.fork 1 2 17)))),
    (0x1000000000000000, .force 33 18 (.force 45 37 (.force 61 29 (.fork 1 2 21))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004008202088_2002007008010 : Winning 26 0x1004008202088 0x2002007008010 :=
  nodePacked 41 0 false
    [(0x3260000000401763, .force 35 44 (.force 19 51 (.force 23 31 (.force 39 55 (.fork 43 47 63))))),
    (0xcd9cfd9ff09f4804, .force 1 61 (.force 9 5 (.force 6 12 (.fork 22 54 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004008202088_82002007008000 : Winning 26 0x1004008202088 0x82002007008000 :=
  nodePacked 22 0 false
    [(0xff0cff9ff09f4d05, .force 6 54 (.force 5 4 (.fork 9 1 12))),
    (0x70000000001272, .force 23 20 (.force 19 31 (.force 35 51 (.fork 41 44 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004008203020_2007008050 : Winning 26 0x1004008203020 0x2007008050 :=
  nodePacked 63 0 false
    [(0x40400000001, .force 29 46 (.force 1 9 (.fork 61 41 45))),
    (0x7ffebb9bd0df4f8e, .force 46 29 (.fork 42 0 34)),
    (0x400020000000, .force 1 9 (.force 41 61 (.force 44 35 (.force 0 42 (.force 3 2 (.fork 60 22 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100402400010c_804040002220001 : Winning 26 0x100402400010c 0x804040002220001 :=
  nodePacked 63 1 false
    [(0x77f2bb0bd8dd6ef2, .force 12 46 (.force 36 24 (.fork 37 15 39))),
    (0x40b001009000, .force 53 58 (.force 18 33 (.force 22 30 (.force 54 6 (.force 52 55 (.fork 60 41 56))))))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_1024008224008_a00820200b000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_1024008224008_800a20200b000,
     True.intro⟩

end TicTacToe.Qubic
