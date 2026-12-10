module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20001b_8002000101004 : Winning 28 0x20001b 0x8002000101004 :=
  nodePacked 25 5 false
    [(0x326022000000eee0, .force 17 29 (.force 33 49 (.force 38 55 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 42 46 63))))))),
    (0xcd95dddfddcf0100, .force 41 61 (.force 9 57 (.force 5 13 (.force 7 6 (.fork 15 10 11))))),
    (0x2000020000000, .force 41 61 (.force 22 60 (.force 38 55 (.force 6 54 (.force 57 9 (.force 7 5 (.force 11 15 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20001d_a000000000000182 : Winning 28 0x20001d 0xa000000000000182 :=
  nodePacked 22 5 false
    [(0x4ffffcffff0ffe60, .force 60 41 (.fork 20 23 40)),
    (0x1000030000100000, .force 62 42 (.force 38 55 (.force 54 6 (.force 50 58 (.force 26 14 (.fork 18 30 34)))))),
    (0x800000, .force 42 62 (.force 60 41 (.force 20 40 (.force 36 52 (.force 38 55 (.force 39 37 (.force 34 46 (.force 51 17 (.fork 54 6 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200027_4000040000020408 : Winning 28 0x200027 0x4000040000020408 :=
  nodePacked 26 4 false
    [(0xbfdefbde7bdc7bd0, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x8000, .force 16 31 (.force 9 13 (.force 48 32 (.force 41 61 (.force 25 57 (.force 24 27 (.force 20 28 (.force 60 40 (.fork 56 11 52))))))))),
    (0x180010000, .force 37 53 (.force 13 9 (.force 25 49 (.force 27 24 (.force 15 48 (.force 51 39 (.fork 12 14 38))))))),
    (0x1002000000000, .force 41 61 (.force 56 11 (.force 9 13 (.force 25 57 (.force 24 27 (.force 40 8 (.force 16 31 (.fork 20 28 60)))))))),
    (0x20000000000000, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200027_4044000400000008 : Winning 28 0x200027 0x4044000400000008 :=
  nodePacked 58 4 false
    [(0x3bbbfbfbfbdf7350, .force 10 15 (.fork 42 26 63)),
    (0x8000040004008c80, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200027_4044040000000008 : Winning 28 0x200027 0x4044040000000008 :=
  nodePacked 58 4 false
    [(0x909d9ddddddddd0, .force 41 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x22002200, .force 15 10 (.force 41 61 (.force 37 53 (.force 48 26 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.fork 52 7 56))))))))),
    (0xb2000200020000, .force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 56 26 (.fork 57 25 59)))))),
    (0x2000000000, .force 10 15 (.force 9 13 (.force 11 8 (.force 41 61 (.force 26 56 (.force 25 57 (.force 24 27 (.force 16 31 (.force 28 20 (.force 19 22 (.fork 17 18 29))))))))))),
    (0x9000220000000000, .force 15 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))),
    (0x2200000000000000, .force 15 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 29 46 (.force 30 28 (.fork 25 17 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200027_4404000400000008 : Winning 28 0x200027 0x4404000400000008 :=
  nodePacked 54 4 false
    [(0x8040404040dcd0, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0xab3bbdbbbf9f0300, .force 10 15 (.force 6 14 (.force 38 22 (.fork 4 7 55)))),
    (0x1000020000002000, .force 15 10 (.force 37 53 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200027_4404040000000008 : Winning 28 0x200027 0x4404040000000008 :=
  nodePacked 54 4 false
    [(0x8040404040d8d0, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0xab3bb9bfbf9f0300, .force 10 15 (.force 6 14 (.force 38 22 (.fork 4 7 55)))),
    (0x1000020000002000, .force 53 37 (.force 55 52 (.force 38 4 (.force 10 15 (.fork 6 14 22)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_b00811_8880080008400000,
     True.intro⟩

public theorem win_200027_4440040000000008 : Winning 28 0x200027 0x4440040000000008 :=
  nodePacked 50 4 false
    [(0x9900fbd9fbd07bd0, .force 34 18 (.force 51 17 (.force 48 49 (.force 37 53 (.fork 15 10 26))))),
    (0x990004000d8000, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x2000000200020000, .force 37 53 (.force 13 9 (.force 49 25 (.force 48 51 (.fork 15 10 26))))),
    (0x200000004000000, .force 10 15 (.force 18 34 (.force 37 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))))),
    (0x22002000000000, .force 34 18 (.force 17 51 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224007_4000440440000008,
     True.intro⟩

public theorem win_20002b_2004108004 : Winning 28 0x20002b 0x2004108004 :=
  nodePacked 48 4 false
    [(0xfff4ffd0aa807fd0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x8000f514f0000, .force 41 61 (.force 42 63 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 25 57 59)))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 9 13 (.force 25 29 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002b_12004008004 : Winning 28 0x20002b 0x12004008004 :=
  nodePacked 48 4 false
    [(0xfff4fed0bb907fd0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0xa000f000f0000, .force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))),
    (0x40400000, .force 41 61 (.force 42 63 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 25 57 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002b_8000008408004 : Winning 28 0x20002b 0x8000008408004 :=
  nodePacked 39 4 false
    [(0x8090085000900090, .force 13 9 (.force 37 53 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x3f47f30ff70f7f40, .force 37 53 (.force 38 36 (.force 55 4 (.force 23 7 (.fork 63 42 43))))),
    (0x20002000000000, .force 42 63 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.fork 25 57 59)))))),
    (0x4000000000000000, .force 42 63 (.force 37 53 (.force 47 32 (.force 43 35 (.fork 41 40 61)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_704011_8004004004800008,
     True.intro⟩

public theorem win_20002b_8008000408004 : Winning 28 0x20002b 0x8008000408004 :=
  nodePacked 27 4 false
    [(0x9fd0d95fd59d5dd0, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x2002200, .force 53 37 (.force 61 41 (.force 63 42 (.force 62 60 (.force 48 58 (.force 33 18 (.fork 49 17 57))))))),
    (0x6025220020020000, .force 42 63 (.force 9 13 (.force 12 6 (.force 8 4 (.force 59 25 (.fork 11 10 43)))))),
    (0x2002000000000, .force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.force 42 63 (.fork 25 57 59))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_714001_8004004004800008,
     True.intro⟩

public theorem win_20002b_8040000408004 : Winning 28 0x20002b 0x8040000408004 :=
  nodePacked 62 4 false
    [(0x97d5d91de5954cd0, .force 37 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x800004012083300, .force 61 41 (.force 63 60 (.force 53 37 (.force 48 58 (.force 33 18 (.fork 49 17 57)))))),
    (0x22202200020000, .force 61 41 (.force 60 63 (.force 40 20 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 56 (.force 44 28 (.fork 36 32 48)))))))))]
    [27, 39, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_24440c000_81004000240008,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_24440c000_1004000240018,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_24440c000_1001004000240008,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_24440c000_1204000240008,
     True.intro⟩

public theorem win_20002b_1048000000000204 : Winning 28 0x20002b 0x1048000000000204 :=
  nodePacked 57 4 false
    [(0xcd95fddfffdffdd0, .force 61 41 (.fork 53 37 49)),
    (0x20002000000000, .force 41 61 (.force 15 10 (.force 11 7 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x2002020000000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002b_1208000000000204 : Winning 28 0x20002b 0x1208000000000204 :=
  nodePacked 54 4 false
    [(0x84fddffbdf3110, .force 41 61 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 37 48 53))))),
    (0x4840, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xc910000000000080, .force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.fork 41 45 61))))),
    (0x2403000004008400, .force 63 42 (.force 23 43 (.force 22 20 (.force 6 38 (.force 7 4 (.fork 37 52 53)))))),
    (0x20002000000000, .force 63 42 (.force 23 43 (.force 22 20 (.force 6 38 (.force 7 4 (.fork 15 10 11))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_700811_1110020004800000,
     True.intro⟩

public theorem win_20002b_8021000002000004 : Winning 28 0x20002b 0x8021000002000004 :=
  nodePacked 58 4 false
    [(0x7bd0, .force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 10 15 26))))),
    (0x400, .force 9 13 (.force 6 12 (.force 4 7 (.force 41 61 (.force 38 55 (.fork 22 54 60)))))),
    (0x8000, .force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28))))))),
    (0x7bdefffffddf0000, .force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002b_8200800000008004 : Winning 28 0x20002b 0x8200800000008004 :=
  nodePacked 31 4 false
    [(0x59dc5ddf5ddd5dd0, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x2022220020002200, .force 16 26 (.force 48 32 (.force 18 33 (.force 19 17 (.force 23 27 (.force 20 22 (.force 24 28 (.force 12 36 (.force 4 8 (.force 7 6 (.fork 55 38 39))))))))))),
    (0x401002002020000, .force 26 16 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.fork 11 10 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002d_8040000400402 : Winning 28 0x20002d 0x8040000400402 :=
  nodePacked 26 4 false
    [(0xffd6fbde7b9e7bd0, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x80010000, .force 37 53 (.force 48 15 (.force 18 33 (.force 50 34 (.force 38 14 (.force 4 55 (.force 6 7 (.fork 12 8 9)))))))),
    (0x100000000, .force 31 16 (.force 37 53 (.force 15 48 (.force 63 47 (.force 23 43 (.force 7 11 (.force 4 6 (.fork 55 38 39))))))))]
    [15, 37, 48, 53] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_781008_1000002012800001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_781008_1008002010800001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_781008_1000006010800001,
     moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_781048_1000002810800201),
     True.intro⟩

public theorem win_200033_4000410140 : Winning 28 0x200033 0x4000410140 :=
  nodePacked 54 2 false
    [(0xcf9dcd97dd9cc084, .force 37 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x300820023e08, .force 53 37 (.force 63 42 (.force 58 48 (.force 62 50 (.fork 61 41 60))))),
    (0x2000000, .force 53 37 (.force 52 55 (.force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 20 36 60))))))),
    (0x22002000000000, .force 3 2 (.force 9 13 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 57 25 51))))))),
    (0x2000020000000000, .force 53 37 (.force 52 55 (.force 13 9 (.force 63 42 (.force 48 58 (.force 60 56 (.fork 20 36 40))))))),
    (0x1000000000000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200033_40004020408 : Winning 28 0x200033 0x40004020408 :=
  nodePacked 58 2 false
    [(0xfb0ffb0ffb0dfb04, .force 38 55 (.force 37 53 (.force 36 39 (.force 52 20 (.fork 7 6 22))))),
    (0x7000b000d000c0, .force 12 8 (.force 9 13 (.force 41 61 (.force 38 55 (.fork 25 51 57))))),
    (0x80004000000000, .force 12 8 (.force 53 37 (.force 48 63 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_40002108100 : Winning 28 0x200039 0x40002108100 :=
  nodePacked 59 1 false
    [(0x4000000000002206, .force 55 38 (.force 7 6 (.force 23 39 (.fork 63 43 51)))),
    (0x4010c0, .force 2 1 (.force 55 38 (.force 51 63 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))),
    (0xb7fffbfffd8f4c00, .force 1 2 (.force 6 7 (.fork 9 12 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_44400000880 : Winning 28 0x200039 0x44400000880 :=
  nodePacked 46 1 false
    [(0x4000000000206, .force 53 37 (.force 12 8 (.force 10 15 (.force 63 29 (.force 23 43 (.force 48 58 (.force 36 24 (.fork 20 22 52)))))))),
    (0x400d540, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0xfffbbbbbfbdf2000, .force 2 1 (.force 10 15 (.force 6 14 (.fork 12 8 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_70000000042 : Winning 28 0x200039 0x70000000042 :=
  nodePacked 43 2 false
    [(0x42180208401c404, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 23 46))))),
    (0x7bde70df7b5e3b80, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 23 47))))),
    (0x8000000000800000, .force 12 8 (.force 15 10 (.force 14 13 (.force 38 55 (.force 26 50 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_70000000082 : Winning 28 0x200039 0x70000000082 :=
  nodePacked 43 2 false
    [(0x7bde70df7b5e7b44, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 23 47))))),
    (0x421802084018400, .force 12 8 (.force 23 63 (.force 22 20 (.force 38 55 (.fork 6 9 54))))),
    (0x8000000000800000, .force 15 10 (.force 12 8 (.force 13 14 (.force 37 53 (.force 25 49 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_e0000000042 : Winning 28 0x200039 0xe0000000042 :=
  nodePacked 40 2 false
    [(0xefcff0cfff0fff04, .force 20 60 (.force 22 23 (.force 37 53 (.fork 52 7 36)))),
    (0x1030003000d00080, .force 12 8 (.force 15 10 (.force 14 13 (.force 38 55 (.force 25 51 (.force 29 17 (.force 26 50 (.force 31 16 (.fork 63 46 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_e0000000082 : Winning 28 0x200039 0xe0000000082 :=
  nodePacked 40 2 false
    [(0xef0ff00fff4fff44, .force 20 60 (.force 37 53 (.force 38 55 (.fork 36 39 52)))),
    (0x1000000000100000, .force 12 8 (.force 9 6 (.force 15 10 (.force 14 13 (.force 37 53 (.force 26 48 (.fork 38 50 55))))))),
    (0xe000c000800000, .force 12 8 (.force 20 60 (.force 36 52 (.force 48 24 (.fork 32 16 44))))),
    (0x10003000000000, .force 12 8 (.force 6 9 (.force 20 60 (.force 22 23 (.fork 38 54 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_444000000880 : Winning 28 0x200039 0x444000000880 :=
  nodePacked 34 1 false
    [(0x6, .force 51 17 (.force 35 19 (.force 33 32 (.force 37 53 (.force 15 10 (.fork 48 18 26)))))),
    (0x4000000000403340, .force 2 1 (.force 37 53 (.force 18 50 (.force 48 33 (.fork 15 10 26))))),
    (0xbfffbbbbff9fc400, .force 1 2 (.force 9 13 (.fork 12 6 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_8000008808002 : Winning 28 0x200039 0x8000008808002 :=
  nodePacked 39 2 false
    [(0xfff7ff7f77576c04, .force 6 7 (.fork 12 8 9)),
    (0x13c0, .force 37 53 (.fork 38 36 55))]
    [19, 31] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_6020c8_2002002820002,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_6020c8_2002202800002,
     True.intro⟩

public theorem win_200039_8000008808004 : Winning 28 0x200039 0x8000008808004 :=
  nodePacked 39 1 false
    [(0xfff7ff7f77576c02, .force 6 7 (.fork 12 8 9)),
    (0x13c0, .force 37 53 (.fork 38 36 55))]
    [19, 31] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_6020c8_2002002120002,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_6020c8_2002202100002,
     True.intro⟩

public theorem win_200039_8008000808002 : Winning 28 0x200039 0x8008000808002 :=
  nodePacked 27 2 false
    [(0xff77ff7ff75f6c04, .force 12 8 (.fork 6 7 9)),
    (0xc0, .force 55 38 (.force 42 63 (.force 8 12 (.force 25 59 (.force 24 26 (.force 40 56 (.force 60 20 (.fork 41 22 43)))))))),
    (0x100, .force 7 6 (.force 37 53 (.force 22 52 (.force 41 60 (.force 45 33 (.force 42 63 (.force 47 32 (.force 44 46 (.fork 38 35 55))))))))),
    (0x80000000001200, .force 7 6 (.force 37 53 (.force 52 22 (.force 20 36 (.force 60 40 (.force 48 56 (.force 32 16 (.fork 42 47 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_8008000808004 : Winning 28 0x200039 0x8008000808004 :=
  nodePacked 27 1 false
    [(0xff77ff7ff75f6c02, .force 12 8 (.fork 6 7 9)),
    (0x240, .force 63 42 (.force 12 8 (.force 29 46 (.force 25 17 (.force 24 26 (.force 48 36 (.fork 53 37 58))))))),
    (0x80, .force 55 38 (.force 12 8 (.force 9 6 (.force 1 13 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))))),
    (0x100, .force 7 6 (.force 37 53 (.force 22 52 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))))),
    (0x80000000001000, .force 7 6 (.force 37 53 (.force 52 22 (.force 20 36 (.force 60 40 (.force 48 56 (.force 18 33 (.force 32 16 (.fork 42 47 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_2000070000000002 : Winning 28 0x200039 0x2000070000000002 :=
  nodePacked 43 2 false
    [(0xdffff0ffffdf7304, .force 7 6 (.fork 15 10 11)),
    (0x8cc0, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 23 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_20000e0000000002 : Winning 28 0x200039 0x20000e0000000002 :=
  nodePacked 40 2 false
    [(0xdffff0ffffdfec04, .force 6 7 (.fork 12 8 9)),
    (0x13c0, .force 20 60 (.force 36 52 (.force 37 53 (.fork 38 39 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_8000000080028080 : Winning 28 0x200039 0x8000000080028080 :=
  nodePacked 47 1 false
    [(0x3346, .force 38 55 (.force 37 53 (.force 39 36 (.force 35 43 (.force 32 42 (.force 33 34 (.fork 48 16 18))))))),
    (0x7fff7fff7fdd4c00, .force 12 8 (.force 9 6 (.fork 1 2 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_8000000880008002 : Winning 28 0x200039 0x8000000880008002 :=
  nodePacked 47 2 false
    [(0x7fff7ff77fdf6c04, .force 12 8 (.fork 6 7 9)),
    (0x13c0, .force 37 53 (.force 32 42 (.force 48 16 (.force 33 18 (.force 41 45 (.force 60 22 (.force 20 40 (.fork 52 36 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_8000000880008004 : Winning 28 0x200039 0x8000000880008004 :=
  nodePacked 47 1 false
    [(0x7fff7ff77fdf6c02, .force 12 8 (.fork 6 7 9)),
    (0xc0, .force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 37 32 53)))))),
    (0x1300, .force 6 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_8000800000028080 : Winning 28 0x200039 0x8000800000028080 :=
  nodePacked 31 1 false
    [(0x2246, .force 16 26 (.force 12 8 (.force 48 32 (.force 37 53 (.force 36 24 (.fork 38 39 55)))))),
    (0x1100, .force 1 2 (.force 55 38 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 36 (.fork 53 37 54))))))),
    (0x7fff7fff7fdd4c00, .force 1 2 (.force 12 8 (.fork 9 6 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_8000800800008002 : Winning 28 0x200039 0x8000800800008002 :=
  nodePacked 31 2 false
    [(0x7fff77777fdf6c04, .force 6 7 (.fork 12 8 9)),
    (0xc0, .force 16 26 (.force 48 32 (.force 37 53 (.force 38 55 (.force 12 8 (.fork 36 24 39)))))),
    (0x1300, .force 55 38 (.force 37 53 (.force 7 6 (.force 22 52 (.fork 23 20 39)))))]
    [39, 43] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_630401_444040004100000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_630401_4440040004100000,
     True.intro⟩

public theorem win_200039_8000800800008004 : Winning 28 0x200039 0x8000800800008004 :=
  nodePacked 31 1 false
    [(0x7fff77777fdf6c02, .force 6 7 (.fork 12 8 9)),
    (0xc0, .force 16 26 (.force 48 32 (.force 37 53 (.force 38 55 (.force 12 8 (.fork 36 24 39)))))),
    (0x1300, .force 55 38 (.force 37 53 (.force 7 6 (.force 22 52 (.fork 23 20 39)))))]
    [39, 43] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_630401_444040004800000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_630401_4440040004800000,
     True.intro⟩

public theorem win_200039_8040000080008080 : Winning 28 0x200039 0x8040000080008080 :=
  nodePacked 47 1 false
    [(0x2246, .force 38 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 37 32 53)))))),
    (0x1100, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x7fbf7fff7fdf4c00, .force 12 8 (.force 1 2 (.fork 9 6 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_8040800000008080 : Winning 28 0x200039 0x8040800000008080 :=
  nodePacked 31 1 false
    [(0x2246, .force 16 26 (.force 12 8 (.force 48 32 (.force 37 53 (.force 36 24 (.fork 38 39 55)))))),
    (0x1100, .force 16 26 (.force 1 2 (.force 48 32 (.force 37 53 (.force 41 61 (.fork 33 18 45)))))),
    (0x7fbf7fff7fdf4c00, .force 1 2 (.force 12 8 (.fork 9 6 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20004b_40000000100224 : Winning 28 0x20004b 0x40000000100224 :=
  nodePacked 48 4 false
    [(0xdebefdde7bce7510, .force 16 32 (.force 26 31 (.force 41 61 (.force 11 56 (.fork 15 7 37))))),
    (0x2100022184018880, .force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20004b_40020000000224 : Winning 28 0x20004b 0x40020000000224 :=
  nodePacked 25 4 false
    [(0xffb4fdf1ddd0fd90, .force 17 29 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x3000e000d0000, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))))),
    (0x8000000000000, .force 17 29 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 24 27 (.force 12 36 (.force 8 4 (.fork 42 59 63)))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601211_200004000100160,
     True.intro⟩

public theorem win_20004b_40040000000224 : Winning 28 0x20004b 0x40040000000224 :=
  nodePacked 22 4 false
    [(0xcfbff9ffff9ffd90, .fork 41 60 61),
    (0x2000000000000000, .force 20 23 (.fork 60 40 41))]
    [41, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60002d_20060000000442,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60002d_8020020000000442,
     True.intro⟩

public theorem win_20004b_40080000000224 : Winning 28 0x20004b 0x40080000000224 :=
  nodePacked 51 4 false
    [(0xffb0f7f1ffd0fd90, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x7000600070000, .force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))),
    (0x800080000, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20004b_70000000000024 : Winning 28 0x20004b 0x70000000000024 :=
  nodePacked 55 4 false
    [(0x4000001310, .force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60)))),
    (0xff0fffbfffdfec80, .force 4 38 (.fork 12 8 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_20004b_d0000000000024 : Winning 28 0x20004b 0xd0000000000024 :=
  nodePacked 53 4 false
    [(0xf0ff1ffff0fff90, .force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60)))),
    (0x8000040000100000, .force 61 41 (.force 49 57 (.force 17 33 (.force 12 9 (.force 25 29 (.fork 51 34 38)))))),
    (0x70000a0000c00000, .force 42 63 (.force 12 9 (.force 8 4 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20004b_e0000000000024 : Winning 28 0x20004b 0xe0000000000024 :=
  nodePacked 52 4 false
    [(0xf0ff0ffff0fff90, .force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))),
    (0x3000020000d00000, .force 12 9 (.force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))),
    (0xc0000d0000000000, .force 12 9 (.force 4 8 (.force 20 36 (.force 22 23 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20004b_1000000240008004 : Winning 28 0x20004b 0x1000000240008004 :=
  nodePacked 45 4 false
    [(0xcfffddfd0fdf4d90, .force 61 41 (.force 13 29 (.fork 9 5 12))),
    (0x1220, .force 41 61 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 55 4 (.force 51 59 (.fork 35 19 44)))))))),
    (0x20000200b0002000, .force 12 9 (.force 4 8 (.force 55 38 (.force 7 5 (.force 23 39 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20004b_1000200200008004 : Winning 28 0x20004b 0x1000200200008004 :=
  nodePacked 30 4 false
    [(0x88004000001310, .force 63 42 (.force 23 43 (.force 22 20 (.force 26 18 (.force 31 16 (.force 28 29 (.fork 19 25 27))))))),
    (0x2d37d09dbf0f6ca0, .force 63 42 (.force 23 43 (.force 22 20 (.force 12 9 (.force 38 54 (.fork 4 8 55)))))),
    (0x2400d2000d00000, .force 41 61 (.force 12 9 (.force 4 8 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0xc000000000000000, .force 12 9 (.force 4 8 (.force 7 5 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_780801_1110020004800000,
     True.intro⟩

public theorem win_20004b_1040000000000224 : Winning 28 0x20004b 0x1040000000000224 :=
  nodePacked 51 4 false
    [(0xefb0fff1ffd0fd90, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x7000600070000, .force 41 61 (.force 63 42 (.force 35 19 (.force 38 44 (.fork 55 4 59))))),
    (0x800080000, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20004b_2040000000000224 : Winning 28 0x20004b 0x2040000000000224 :=
  nodePacked 51 4 false
    [(0xdfb4fff0ffd0fd90, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000b000d0000, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0x400020000, .force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20004b_8040000000000224 : Winning 28 0x20004b 0x8040000000000224 :=
  nodePacked 48 4 false
    [(0x7fb4fff0ffd0fd90, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x100010000, .force 33 18 (.force 41 61 (.force 37 45 (.force 15 26 (.force 7 11 (.fork 22 52 60)))))),
    (0xa000e000e0000, .force 16 32 (.force 26 31 (.force 41 61 (.force 11 56 (.fork 15 7 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20004d_60000401002 : Winning 28 0x20004d 0x60000401002 :=
  nodePacked 51 4 false
    [(0xfff0f0f0ed91efb0, .force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48)))),
    (0x7000712060000, .force 10 14 (.force 15 5 (.force 7 11 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47))))))),
    (0x800080000, .force 17 34 (.force 10 14 (.force 25 29 (.force 15 5 (.force 27 39 (.force 26 24 (.force 16 31 (.fork 48 32 37))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24800d_1070000400002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24800d_10e0000400002,
     True.intro⟩

public theorem win_20004d_80040000400082 : Winning 28 0x20004d 0x80040000400082 :=
  nodePacked 37 4 false
    [(0xff5ffb5fff1f3b10, .force 10 14 (.fork 5 15 53)),
    (0x20000000000020, .force 14 10 (.force 12 9 (.force 13 15 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x4000, .force 5 53 (.force 15 10 (.force 12 9 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 27 19 (.force 25 24 (.fork 51 38 39))))))))))]
    [10, 15, 23, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_708018_1010000000800221,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_708018_1000002000800221,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_708018_1000000000800223,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_708018_1000000000802221,
     True.intro⟩

public theorem win_200059_4000408102 : Winning 28 0x200059 0x4000408102 :=
  nodePacked 48 2 false
    [(0xcc20442402000084, .force 32 16 (.force 12 9 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x10000000000020, .force 16 32 (.force 18 33 (.force 31 26 (.force 63 42 (.force 23 43 (.fork 19 17 27)))))),
    (0x33cebb9bfd9f7e00, .force 5 7 (.force 63 42 (.fork 53 37 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200059_4004404100 : Winning 28 0x200059 0x4004404100 :=
  nodePacked 50 1 false
    [(0x8000000002006, .force 12 9 (.force 42 63 (.force 5 7 (.force 37 53 (.force 32 47 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x100020000000a0, .force 1 2 (.force 9 12 (.force 41 61 (.force 25 57 (.force 17 29 (.force 49 33 (.fork 51 34 48))))))),
    (0x2009200, .force 1 2 (.force 5 7 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 48 18 51))))))),
    (0xffe3ff9fb99b0c00, .force 5 7 (.force 9 12 (.fork 1 2 13)))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_254009_4004104400040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_254009_44004104400000,
     True.intro⟩

public theorem win_200059_4004440100 : Winning 28 0x200059 0x4004440100 :=
  nodePacked 30 1 false
    [(0x6, .force 7 5 (.force 15 11 (.force 60 45 (.force 63 42 (.force 62 61 (.force 31 47 (.force 29 28 (.fork 12 9 46)))))))),
    (0xa0, .force 12 9 (.force 63 42 (.force 46 29 (.force 14 62 (.fork 2 1 10))))),
    (0xffebff9fbb9b3a00, .force 5 7 (.force 2 1 (.fork 10 14 15))),
    (0x10002000008400, .force 1 2 (.force 9 12 (.fork 5 7 13)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_650108_1000041001011,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_650108_1001040001011,
     True.intro⟩

public theorem win_200059_4044400100 : Winning 28 0x200059 0x4044400100 :=
  nodePacked 18 1 false
    [(0x6, .force 42 63 (.force 48 33 (.force 32 16 (.force 5 7 (.fork 37 47 53))))),
    (0x100020000084a0, .force 48 33 (.force 16 32 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0xffebff9fbb9b3a00, .force 2 1 (.force 5 7 (.fork 10 14 15)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240059_4044404100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240059_4004044400100,
     True.intro⟩

public theorem win_200059_6000400180 : Winning 28 0x200059 0x6000400180 :=
  nodePacked 52 1 false
    [(0x20000000002, .force 36 20 (.force 12 9 (.force 48 24 (.force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.force 14 2 (.fork 15 5 13))))))))),
    (0x4, .force 42 63 (.force 36 20 (.force 12 9 (.force 48 24 (.force 18 33 (.force 16 32 (.force 17 19 (.force 34 51 (.force 26 31 (.force 10 58 (.force 56 60 (.force 41 11 (.force 15 5 (.force 61 1 (.force 13 14 (.fork 29 25 45)))))))))))))))),
    (0xfeff00fff8ffe20, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 20 36 60))))),
    (0x10000100000, .force 1 2 (.force 9 12 (.force 41 61 (.force 25 57 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))),
    (0xf0000c8000000000, .force 36 20 (.force 2 1 (.force 12 9 (.force 48 24 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_6002a1_2000000000b048,
     True.intro⟩

public theorem win_200059_7000400100 : Winning 28 0x200059 0x7000400100 :=
  nodePacked 39 1 false
    [(0x7f7ff30fff1ffe06, .force 7 5 (.force 23 55 (.fork 63 42 43))),
    (0x20, .force 63 42 (.force 43 23 (.force 47 35 (.force 15 31 (.force 27 51 (.fork 11 7 59)))))),
    (0x80800c0000800000, .force 2 1 (.force 10 14 (.fork 5 7 15)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602058_4000000000d021,
     True.intro⟩

public theorem win_200059_e000400100 : Winning 28 0x200059 0xe000400100 :=
  nodePacked 36 1 false
    [(0x26, .force 12 9 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60))))),
    (0x80, .force 52 20 (.force 1 2 (.force 12 9 (.force 48 24 (.force 16 32 (.force 26 31 (.force 56 60 (.fork 41 11 61)))))))),
    (0xffebff0ffb9f3a00, .force 2 1 (.force 10 14 (.fork 5 7 15))),
    (0x400000400c400, .force 1 2 (.force 9 12 (.fork 5 7 13))),
    (0x10000000000000, .force 7 5 (.force 1 2 (.force 12 9 (.force 48 24 (.force 16 32 (.force 26 31 (.force 11 15 (.fork 41 56 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200059_40022000102 : Winning 28 0x200059 0x40022000102 :=
  nodePacked 59 2 false
    [(0xe70ff83fdd0ffe24, .force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))),
    (0x8000000080, .force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))),
    (0x1070030000500000, .force 55 38 (.force 7 5 (.force 23 39 (.fork 63 43 51)))),
    (0x800000, .force 38 55 (.force 22 54 (.force 60 41 (.force 7 5 (.force 52 37 (.fork 20 36 40)))))),
    (0x80004000000000, .force 5 7 (.force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200059_4004004400100 : Winning 28 0x200059 0x4004004400100 :=
  nodePacked 14 1 false
    [(0x6, .force 12 9 (.force 15 13 (.fork 5 7 10))),
    (0xfffbffbfbb9bbaa0, .fork 2 1 10),
    (0x400, .force 9 12 (.force 5 7 (.fork 1 2 13)))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201a03_100020007000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201a03_10002000e000004,
     True.intro⟩

end TicTacToe.Qubic
