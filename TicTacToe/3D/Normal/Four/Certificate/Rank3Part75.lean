module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200028_8000400000400 : Winning 30 0x200028 0x8000400000400 :=
  nodePacked 0 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2777f8fbff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd880050000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000400001000 : Winning 30 0x200028 0x8000400001000 :=
  nodePacked 0 1 false
    [(0x7bd67b9af9de6bd6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000402001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004400001000,
     True.intro⟩

public theorem win_200028_8000400008000 : Winning 30 0x200028 0x8000400008000 :=
  nodePacked 0 1 false
    [(0x2004000000040006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff3f07bf78b7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 8 12 (.force 23 20 (.fork 55 38 39)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000408008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008400008000,
     True.intro⟩

public theorem win_200028_8000800000400 : Winning 30 0x200028 0x8000800000400 :=
  nodePacked 41 0 false
    [(0xd0000d0000c00005, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000000000002, .force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.force 60 22 (.fork 56 11 52)))))),
    (0xff7f0f7ff1ffbd0, .force 61 1 (.force 60 22 (.force 63 62 (.force 43 23 (.fork 42 0 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000800001000 : Winning 30 0x200028 0x8000800001000 :=
  nodePacked 0 1 false
    [(0x7bd67b96f9de6bd6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000802001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004800001000,
     True.intro⟩

public theorem win_200028_8000800008000 : Winning 30 0x200028 0x8000800008000 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f077f78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000808008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008800008000,
     True.intro⟩

public theorem win_200028_8001000000400 : Winning 30 0x200028 0x8001000000400 :=
  nodePacked 22 0 false
    [(0xff07ff0fff0fbb03, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0x900004, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 15 30)))))),
    (0xf000e0000040d0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8001000008000 : Winning 30 0x200028 0x8001000008000 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f16ff70f7fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8001008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8009000008000,
     True.intro⟩

public theorem win_200028_8002000000400 : Winning 30 0x200028 0x8002000000400 :=
  nodePacked 1 0 false
    [(0x42000d0000100005, .force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))),
    (0xdb7f0dfff0ffbd0, .force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 0 2 42))))),
    (0xc00000, .force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 46 (.fork 0 2 42))))))),
    (0x2000020000000000, .force 0 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x40000000000000, .force 0 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))))))),
    (0x1000000000000000, .force 0 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 54))))))))),
    (0x8000000000000000, .force 2 0 (.force 9 13 (.force 6 12 (.force 4 7 (.force 41 61 (.force 22 60 (.force 62 42 (.fork 38 54 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8002000001000 : Winning 30 0x200028 0x8002000001000 :=
  nodePacked 38 0 false
    [(0x507d01dff0fef02, .force 4 55 (.force 6 7 (.force 22 54 (.force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.fork 42 0 2)))))))),
    (0x240010000500000, .force 4 55 (.force 7 6 (.force 15 11 (.force 0 10 (.force 63 42 (.force 47 31 (.force 43 23 (.force 35 39 (.force 41 44 (.fork 1 2 61)))))))))),
    (0x4030208200000000, .force 4 55 (.force 7 6 (.force 15 11 (.force 0 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))))))),
    (0x2000020000000000, .force 4 55 (.force 6 7 (.force 22 54 (.force 23 20 (.force 63 43 (.force 42 0 (.force 2 62 (.force 34 46 (.force 50 18 (.fork 14 10 26))))))))))]
    [0, 2, 4, 6, 7, 23, 42, 43, 55, 59, 60, 63] (by decide +kernel)
    ⟨moveForcesPacked 4 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2010c8_4002408200),
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_4002108000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_4002008040,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_4002008010,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_4002008020,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_4002008002,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_1000004002008000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_2000004002008000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_4002008200,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_200004002008000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_44002008000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_24002008000,
     True.intro⟩

public theorem win_200028_8002000008000 : Winning 30 0x200028 0x8002000008000 :=
  nodePacked 12 0 false
    [(0x1, .force 6 9 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.force 63 43 (.force 46 29 (.force 60 41 (.force 62 61 (.fork 42 2 34)))))))))),
    (0x6506f31ff30f6c06, .force 6 9 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.force 63 43 (.fork 0 8 42))))))),
    (0x890084000d00190, .force 9 6 (.force 1 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 46 (.fork 0 2 42))))))),
    (0x40040000000000, .force 6 9 (.force 4 7 (.force 38 55 (.force 0 8 (.force 1 2 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))))),
    (0x1220000000000000, .force 6 9 (.force 4 7 (.force 0 8 (.force 38 55 (.force 63 42 (.force 23 43 (.fork 22 20 54))))))),
    (0x8000000000000000, .force 9 6 (.force 1 13 (.force 0 2 (.force 4 8 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55))))))))]
    [6, 9, 26, 27, 39, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_8002000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_8002000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_8002004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_8002008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_800a000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_9002000008000,
     True.intro⟩

public theorem win_200028_8004000000400 : Winning 30 0x200028 0x8004000000400 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x777f8bffd0febd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd880050000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 49 17 25))))))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000001400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004002000400,
     True.intro⟩

public theorem win_200028_8004000001000 : Winning 30 0x200028 0x8004000001000 :=
  nodePacked 25 0 false
    [(0xddd0cd97ddddcdd5, .force 37 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x205000000000200, .force 37 53 (.force 49 13 (.force 17 29 (.force 1 33 (.force 0 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))))))),
    (0x320820020000, .force 37 53 (.force 13 49 (.force 1 9 (.force 0 2 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))))]
    [1, 13, 37, 49, 53, 61] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_209080_8004002000020,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_209080_8004002000040,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_209080_8004002000008,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_209080_8004002000200,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_209080_8004002000800,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_209080_8004002000400,
     True.intro⟩

public theorem win_200028_8004000008000 : Winning 30 0x200028 0x8004000008000 :=
  nodePacked 12 0 false
    [(0x1, .force 6 9 (.force 7 4 (.force 37 53 (.force 22 52 (.force 41 60 (.force 45 33 (.force 61 1 (.force 29 13 (.force 17 25 (.force 63 46 (.fork 23 20 43))))))))))),
    (0x7240200060002006, .force 6 9 (.force 4 7 (.force 0 8 (.force 53 37 (.force 63 42 (.force 23 43 (.force 48 58 (.force 36 24 (.fork 20 22 52))))))))),
    (0xdb7d03f970f4d90, .force 9 6 (.force 1 13 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 0 2 42))))))),
    (0x90000d00000, .force 6 9 (.force 4 7 (.force 37 53 (.force 0 8 (.force 1 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 24 36 (.force 32 16 (.fork 42 47 63))))))))))),
    (0x20000000000, .force 6 9 (.force 4 7 (.force 0 8 (.force 1 2 (.force 53 37 (.force 63 42 (.force 43 23 (.force 48 58 (.force 33 18 (.force 17 49 (.fork 29 25 46))))))))))),
    (0x8000040000000000, .force 6 9 (.force 4 7 (.force 0 8 (.force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 36 24 (.force 20 52 (.fork 22 23 60)))))))))))]
    [6, 9, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_8004000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_8004000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_8004008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_800c000008000,
     True.intro⟩

public theorem win_200028_8004004000000 : Winning 30 0x200028 0x8004004000000 :=
  nodePacked 15 0 false
    [(0x1, .force 37 53 (.force 7 11 (.force 22 52 (.force 41 60 (.force 1 61 (.force 9 13 (.fork 6 4 12))))))),
    (0x400022742, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 63 43 (.force 47 31 (.fork 42 0 32))))))),
    (0xfff3ffbbf9dd0004, .force 10 0 (.force 11 7 (.force 9 8 (.force 13 1 (.fork 12 6 14))))),
    (0x890, .force 37 53 (.force 0 10 (.force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))))]
    [12, 14, 25, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8004004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8004004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8004006000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_c004004000000,
     True.intro⟩

public theorem win_200028_8008000000400 : Winning 30 0x200028 0x8008000000400 :=
  nodePacked 15 0 false
    [(0x6a50dd5dbb1f7357, .force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 60 22 (.fork 45 30 33)))))),
    (0x9184000000800880, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))))),
    (0x220000400000, .force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 0 2 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))))),
    (0x423002244000000, .force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 0 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8008000001000 : Winning 30 0x200028 0x8008000001000 :=
  nodePacked 15 0 false
    [(0x8400840100010401, .force 7 11 (.force 37 53 (.force 22 52 (.force 60 41 (.force 30 45 (.fork 26 18 48)))))),
    (0x7bd67b1ef9de6bd6, .force 0 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x21002004000000, .force 7 11 (.force 0 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8008002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_800c000001000,
     True.intro⟩

public theorem win_200028_8008000008000 : Winning 30 0x200028 0x8008000008000 :=
  nodePacked 27 0 false
    []
    [0, 1, 2, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_28b000_2012404000),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002800000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002100000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002040000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002010000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002020000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002042000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002082000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002012000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002022000000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_28b000_20012404000),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_28b000_12404200),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002003000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002000040,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002000080,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002000010,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002000020,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002000004,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002000001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002000002,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002004000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002008000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_28b000_8000012404000),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002000400,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002000800,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_28b000_800000012404000),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002000200,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_42002002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_82002002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_12002002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_22002002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_6002002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_a002002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_3002002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_4002002002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_8002002002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_1002002002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002002002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_402002002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_802002002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_102002002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_202002002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2006002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_200a002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2003002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002402000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002802000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002102000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2002202000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2402002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2802002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2102002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2202002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2042002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2082002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2012002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_282008_2022002000000,
     True.intro⟩

public theorem win_200028_8010000000400 : Winning 30 0x200028 0x8010000000400 :=
  nodePacked 41 0 false
    [(0x2000000000000003, .force 60 22 (.force 37 53 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))),
    (0xdfd5dcd9ddddd9d4, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x22202622022200, .force 1 61 (.force 0 2 (.force 63 42 (.force 23 43 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8010000001000 : Winning 30 0x200028 0x8010000001000 :=
  nodePacked 0 1 false
    [(0x7bd67a9ef9de6bd6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8010002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8014000001000,
     True.intro⟩

public theorem win_200028_8010000008000 : Winning 30 0x200028 0x8010000008000 :=
  nodePacked 22 0 false
    [(0xff07fe1ff50f6f07, .force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0xf00060020010d0, .force 23 20 (.force 63 43 (.force 60 41 (.force 42 0 (.fork 62 2 61))))),
    (0x900000, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.force 26 30 (.force 16 31 (.force 0 32 (.force 2 1 (.fork 42 62 63))))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_4002002002000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_4000002002002000,
     True.intro⟩

public theorem win_200028_8020000000400 : Winning 30 0x200028 0x8020000000400 :=
  nodePacked 0 1 false
    [(0x46, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.force 55 4 (.force 7 23 (.fork 15 11 26))))))))))),
    (0x705000c000d00090, .force 1 2 (.force 13 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 49 17 25)))))))),
    (0x306f91fff0ffb00, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x401002000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))))),
    (0x20000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))))))),
    (0x880000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8020000001000 : Winning 30 0x200028 0x8020000001000 :=
  nodePacked 0 1 false
    [(0x7ad6799ef9de63d6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x100000004008c00, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x8401840100010000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39))))))),
    (0x2000000000, .force 2 1 (.force 10 15 (.force 14 6 (.force 42 63 (.force 22 62 (.force 20 23 (.force 26 58 (.force 18 30 (.fork 50 34 38))))))))),
    (0x20000000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8020002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8024000001000,
     True.intro⟩

public theorem win_200028_8040000000400 : Winning 30 0x200028 0x8040000000400 :=
  nodePacked 41 0 false
    [(0x20002000000001, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60)))))),
    (0x2002200622022202, .force 22 60 (.force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0xdbd5d9d9d9ddd9d4, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25)))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1011000002000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_111000002000000,
     True.intro⟩

public theorem win_200028_8040000001000 : Winning 30 0x200028 0x8040000001000 :=
  nodePacked 15 0 false
    [(0xff07fb1ffd0f6707, .force 37 53 (.force 7 11 (.force 4 6 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))),
    (0xc0008000d00050, .force 0 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.fork 1 2 61)))))),
    (0x10000000000880, .force 0 10 (.force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x20002000000000, .force 0 10 (.force 1 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8040002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8044000001000,
     True.intro⟩

public theorem win_200028_8040000008000 : Winning 30 0x200028 0x8040000008000 :=
  nodePacked 22 0 false
    [(0xff07fb1ff70f7f07, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0x900000009000d0, .force 41 60 (.force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x20002000000000, .force 23 20 (.force 63 43 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57)))))))),
    (0x40004000000000, .force 20 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 60 41 (.force 48 56 (.force 12 24 (.force 44 28 (.fork 40 0 32)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1002002002000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1000002002002000,
     True.intro⟩

public theorem win_200028_8080000000400 : Winning 30 0x200028 0x8080000000400 :=
  nodePacked 22 0 false
    [(0xd800070000000007, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x2777f0ffff0ffbd0, .force 20 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62))))),
    (0x80000000900000, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8080000001000 : Winning 30 0x200028 0x8080000001000 :=
  nodePacked 0 1 false
    [(0x7bd6739ef9de6bd6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8080002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8084000001000,
     True.intro⟩

public theorem win_200028_8080000008000 : Winning 30 0x200028 0x8080000008000 :=
  nodePacked 1 0 false
    [(0xdfd5d51df5dd4dd5, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x200002003200, .force 0 2 (.force 63 42 (.force 53 37 (.force 48 58 (.force 33 18 (.force 49 17 (.fork 61 41 57))))))),
    (0x22006200020000, .force 0 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.force 42 63 (.fork 25 57 59))))))),
    (0x2000020000000000, .force 2 0 (.force 9 13 (.force 6 12 (.force 14 10 (.force 4 7 (.force 37 53 (.force 38 55 (.force 50 26 (.force 34 18 (.force 42 46 (.fork 22 54 62)))))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8080008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8088000008000,
     True.intro⟩

public theorem win_200028_8100000000400 : Winning 30 0x200028 0x8100000000400 :=
  nodePacked 41 0 false
    [(0xd0000d0000c00005, .force 1 61 (.force 37 53 (.force 13 9 (.force 49 25 (.fork 33 17 45))))),
    (0x2000000000000002, .force 60 22 (.force 37 53 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))),
    (0xff7e0ffff1ffbd0, .force 61 1 (.force 60 22 (.force 63 62 (.force 43 23 (.fork 42 0 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8100000001000 : Winning 30 0x200028 0x8100000001000 :=
  nodePacked 0 1 false
    [(0x60000a0000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7e1bfed0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [25, 28, 38, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8100002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8100010001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8104000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1008100000001000,
     True.intro⟩

public theorem win_200028_8100000008000 : Winning 30 0x200028 0x8100000008000 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7e07ff78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8100008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8108000008000,
     True.intro⟩

public theorem win_200028_8200000000400 : Winning 30 0x200028 0x8200000000400 :=
  nodePacked 22 0 false
    [(0xff47df0ff70f7b07, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xb000f008008090, .force 23 20 (.force 63 43 (.force 0 42 (.force 1 2 (.fork 41 60 61))))),
    (0x900040, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8200000001000 : Winning 30 0x200028 0x8200000001000 :=
  nodePacked 0 1 false
    [(0x7bd65b9ef9de6bd6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 63 42 (.force 1 2 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 41 60 61))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8200002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8204000001000,
     True.intro⟩

public theorem win_200028_8400000000400 : Winning 30 0x200028 0x8400000000400 :=
  nodePacked 41 0 false
    [(0x92400d0000d00005, .force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x2000000000000002, .force 60 22 (.force 37 53 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))),
    (0x4db7b0ffff0ffbd0, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8400000001000 : Winning 30 0x200028 0x8400000001000 :=
  nodePacked 63 0 false
    [(0x40000000001, .force 23 43 (.force 37 53 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0xff7b0bffd0fefd2, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.fork 42 0 2))))),
    (0x70000b0000d00004, .force 37 53 (.force 0 42 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_1000204008000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_1002200008000,
     True.intro⟩

public theorem win_200028_8400000008000 : Winning 30 0x200028 0x8400000008000 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7b07ff78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 12 8 (.force 23 20 (.fork 55 38 39)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8400008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8408000008000,
     True.intro⟩

public theorem win_200028_8800000000400 : Winning 30 0x200028 0x8800000000400 :=
  nodePacked 41 0 false
    [(0xd0000d0000c00005, .force 1 61 (.force 37 53 (.force 13 9 (.force 49 25 (.fork 33 17 45))))),
    (0x2000000000000002, .force 60 22 (.force 37 53 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))),
    (0xff770ffff1ffbd0, .force 61 1 (.force 60 22 (.force 63 62 (.force 43 23 (.fork 42 0 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8800000001000 : Winning 30 0x200028 0x8800000001000 :=
  nodePacked 0 1 false
    [(0xe0000c0000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xff770bffd8fefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x1000030000100000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 42 62 63)))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8800002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8804000001000,
     True.intro⟩

public theorem win_200028_8800000008000 : Winning 30 0x200028 0x8800000008000 :=
  nodePacked 1 0 false
    [(0x50000d0000500005, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0xff7707f778f7fd0, .force 0 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x20000000000, .force 0 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.force 7 6 (.force 22 52 (.fork 23 20 43))))))))))),
    (0x2000000000000000, .force 0 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))))]
    [27, 31, 39, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8800008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8800080008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8808000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8008800000008000,
     True.intro⟩

public theorem win_200028_9000000000400 : Winning 30 0x200028 0x9000000000400 :=
  nodePacked 0 1 false
    [(0x2200000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x48a0f0fffb0ffbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x95500d0004d00000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000400,
     True.intro⟩

public theorem win_200028_9000000001000 : Winning 30 0x200028 0x9000000001000 :=
  nodePacked 15 0 false
    [(0x7b00ff0ffc8f6707, .force 37 53 (.force 7 11 (.force 52 22 (.force 4 6 (.force 36 20 (.fork 38 39 55)))))),
    (0xa000a0000008d0, .force 0 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))),
    (0x8450000000500000, .force 0 10 (.force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [24, 25, 36, 38, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_9000001001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_9000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_9001000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_9004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_b000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_d000000001000,
     True.intro⟩

public theorem win_200028_9000000008000 : Winning 30 0x200028 0x9000000008000 :=
  nodePacked 12 0 false
    [(0x1, .force 6 9 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.force 60 41 (.force 28 44 (.force 25 19 (.force 63 43 (.fork 29 17 46)))))))))),
    (0x2000020000000406, .force 6 9 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.force 63 43 (.fork 0 8 42))))))),
    (0x880004000c00990, .force 9 6 (.force 1 13 (.force 41 61 (.force 0 2 (.force 25 57 (.force 29 17 (.fork 63 42 46))))))),
    (0x4730fd1ff31f6000, .force 6 9 (.force 4 7 (.force 0 8 (.force 1 2 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))),
    (0x1000000004000000, .force 37 53 (.force 6 9 (.force 4 7 (.force 0 8 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 38 54 55)))))))),
    (0x8040000000000000, .force 6 9 (.force 4 7 (.force 0 8 (.force 1 2 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55))))))))]
    [6, 9, 27, 37, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_9000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_9000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_9000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_9002000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_9008000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_b000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_d000000008000,
     True.intro⟩

public theorem win_200028_a000000000400 : Winning 30 0x200028 0xa000000000400 :=
  nodePacked 0 1 false
    [(0x1000000000504046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.force 44 36 (.fork 35 34 38))))))))),
    (0x4bf0f0fffb0fbb90, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x84000d0004800000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.fork 41 60 61))))))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000000400,
     True.intro⟩

public theorem win_200028_a000000001000 : Winning 30 0x200028 0xa000000001000 :=
  nodePacked 15 0 false
    [(0x8400840184010401, .force 7 11 (.force 4 6 (.force 37 53 (.force 52 22 (.force 36 20 (.fork 38 39 55)))))),
    (0x7bd07b9e79de6bd6, .force 0 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x20002000000000, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))))]
    [25, 38, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_a000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_a004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_b000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_e000000001000,
     True.intro⟩

public theorem win_200028_a000000008000 : Winning 30 0x200028 0xa000000008000 :=
  nodePacked 12 0 false
    [(0x6000000000000407, .force 6 9 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.force 53 37 (.force 60 41 (.force 28 44 (.force 25 19 (.force 63 43 (.fork 29 17 46))))))))))),
    (0x1dd0991bd59d0990, .force 9 6 (.force 1 13 (.force 41 61 (.force 0 2 (.force 63 42 (.force 29 46 (.fork 25 17 57))))))),
    (0x220622422006000, .force 6 9 (.force 4 7 (.force 0 8 (.force 42 63 (.force 2 1 (.force 22 62 (.fork 38 54 55))))))),
    (0x4000420000, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.force 41 61 (.force 42 63 (.fork 25 57 59))))))),
    (0x8000040000000000, .force 6 9 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 41 (.force 28 44 (.force 16 24 (.force 25 19 (.force 29 17 (.fork 31 26 30)))))))))))]
    [6, 9, 27, 39, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_a000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_a000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_a000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_a008000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_b000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_e000000008000,
     True.intro⟩

public theorem win_200028_c000000000400 : Winning 30 0x200028 0xc000000000400 :=
  nodePacked 0 1 false
    [(0x20000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.force 55 4 (.fork 7 11 23))))))))))),
    (0x2330f8ffff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xdcc0050000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [48, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000000400,
     True.intro⟩

public theorem win_200028_c000000001000 : Winning 30 0x200028 0xc000000001000 :=
  nodePacked 15 0 false
    [(0x8400840084010401, .force 37 53 (.force 7 11 (.force 4 6 (.force 52 22 (.force 36 20 (.fork 38 39 55)))))),
    (0x7bd07b9f79de6bd6, .force 0 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20002000000000, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))))]
    [25, 38, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_c000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_c004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_d000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_e000000001000,
     True.intro⟩

public theorem win_200028_c000000008000 : Winning 30 0x200028 0xc000000008000 :=
  nodePacked 0 1 false
    [(0x2000000400040006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff0f17bf70b7fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x20000000000, .force 37 53 (.force 42 63 (.force 47 32 (.force 2 1 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))))]
    [27, 39, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_c000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_c008000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000008000,
     True.intro⟩

public theorem win_200028_10000004001000 : Winning 30 0x200028 0x10000004001000 :=
  nodePacked 0 1 false
    [(0x2000020020000006, .force 63 42 (.force 43 23 (.force 53 37 (.force 15 10 (.force 58 48 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))))),
    (0xfefb0ffdb8fefd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0004d0000500000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_10004004000000 : Winning 30 0x200028 0x10004004000000 :=
  nodePacked 0 1 false
    [(0x400006, .force 15 10 (.force 7 11 (.force 53 37 (.force 63 42 (.force 58 48 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))))),
    (0xfebf0bffb8fbfd0, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xf0000f0000100000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_10004004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_14004004000000,
     True.intro⟩

public theorem win_200028_10040000000001 : Winning 30 0x200028 0x10040000000001 :=
  nodePacked 41 1 false
    [(0x2202000002022202, .force 37 53 (.force 45 33 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))),
    (0xdd0dd9ddfdddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002200000000, .force 22 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55)))))),
    (0xc0200000000000, .force 61 1 (.force 53 37 (.force 57 49 (.force 25 9 (.force 17 29 (.force 22 60 (.force 19 28 (.force 35 51 (.force 16 18 (.force 31 26 (.fork 23 20 27)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_18000000000400 : Winning 30 0x200028 0x18000000000400 :=
  nodePacked 41 0 false
    [(0xd4000c0004d04045, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000000000002, .force 37 53 (.force 45 33 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))),
    (0xbe7f1fffb0fbb90, .force 1 61 (.force 0 2 (.force 63 42 (.force 23 43 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_18000000001000 : Winning 30 0x200028 0x18000000001000 :=
  nodePacked 0 1 false
    [(0x70000a0000d00006, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0xfe7f1bffd0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_18000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_18004000001000,
     True.intro⟩

public theorem win_200028_18000000008000 : Winning 30 0x200028 0x18000000008000 :=
  nodePacked 63 0 false
    [(0x1, .force 23 43 (.force 53 37 (.force 22 20 (.force 60 41 (.force 62 61 (.force 42 2 (.force 58 48 (.force 26 10 (.force 30 18 (.force 14 46 (.fork 50 38 54))))))))))),
    (0x6000000000400006, .force 43 23 (.force 37 53 (.force 42 0 (.force 47 32 (.force 41 40 (.force 45 33 (.force 44 46 (.fork 35 38 39)))))))),
    (0xfe7f17ff70f7fd0, .force 0 42 (.force 1 2 (.force 41 61 (.force 23 43 (.fork 22 20 60))))),
    (0x10000a0000900000, .force 53 37 (.force 0 42 (.force 1 2 (.force 9 13 (.force 12 6 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49))))))))),
    (0x40000000000, .force 23 43 (.force 37 53 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_80000000008401,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_80000000008021,
     True.intro⟩

public theorem win_200028_20000004001000 : Winning 30 0x200028 0x20000004001000 :=
  nodePacked 7 0 false
    [(0x1, .force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.force 37 52 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 47 32 (.fork 15 11 31))))))))))),
    (0x7a13f10ff91f2002, .force 4 6 (.force 55 38 (.force 23 39 (.force 15 11 (.force 0 10 (.fork 63 42 43)))))),
    (0x500020000000704, .force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.force 37 52 (.force 63 43 (.force 42 0 (.force 47 32 (.fork 15 11 31))))))))),
    (0xcc08f002004050, .force 15 11 (.force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))),
    (0x8800, .force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.force 37 52 (.force 63 43 (.force 0 42 (.force 1 2 (.fork 41 60 61))))))))),
    (0x400000, .force 6 4 (.force 15 11 (.force 0 10 (.force 1 2 (.force 9 13 (.force 42 63 (.force 41 61 (.force 57 25 (.force 40 43 (.force 60 20 (.force 51 54 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))))))))),
    (0x800000, .force 15 11 (.force 0 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))),
    (0x40000000000, .force 4 6 (.force 15 11 (.force 55 38 (.force 23 39 (.force 22 20 (.force 37 52 (.force 41 60 (.force 1 61 (.fork 0 2 10))))))))),
    (0x8000000000000000, .force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.force 37 52 (.force 15 11 (.force 0 10 (.force 41 60 (.fork 1 2 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_20004004000000 : Winning 30 0x200028 0x20004004000000 :=
  nodePacked 0 1 false
    [(0x4, .force 42 63 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 40 43 (.fork 60 20 22))))))))),
    (0x800000200bed0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xffd3ffbff9df0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [1, 14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20004004000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20004004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_24004004000000,
     True.intro⟩

public theorem win_200028_20040000000001 : Winning 30 0x200028 0x20040000000001 :=
  nodePacked 41 1 false
    [(0xcd0dd93fdf1f0d04, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60)))))),
    (0x9000800080c090, .force 1 61 (.force 9 13 (.force 12 6 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57)))))))]
    [1, 6, 9, 12, 13, 22, 29, 38, 45, 49, 54, 57, 60, 61] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1002000000820,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_81002000000800,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1002000000810,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1006000000800,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1002000000840,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_8001002000000800,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1002000004800,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_9002000000800,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1002000000804,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1002000000a00,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_801002000000800,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1002000000900,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1042000000800,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1002000000c00,
     True.intro⟩

public theorem win_200028_28000000000400 : Winning 30 0x200028 0x28000000000400 :=
  nodePacked 1 0 false
    [(0xd0000100005, .force 9 13 (.force 6 12 (.force 4 7 (.force 41 61 (.force 22 60 (.fork 38 54 55)))))),
    (0xd95f0ffff0ffbd0, .force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 0 2 42))))),
    (0x400000, .force 0 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26))))))))))))),
    (0x4040000000800000, .force 0 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x20000000000, .force 0 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))))))),
    (0x3202000000000000, .force 0 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 63 42 (.force 23 43 (.fork 22 20 54)))))))),
    (0x8000000000000000, .force 2 0 (.force 9 13 (.force 6 12 (.force 4 7 (.force 41 61 (.force 22 60 (.force 62 42 (.fork 38 54 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_28000000001000 : Winning 30 0x200028 0x28000000001000 :=
  nodePacked 0 1 false
    [(0x3000000000500006, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0x4fd7f0bffd0fefd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x80000d0000800000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x20000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_28000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_28004000001000,
     True.intro⟩

public theorem win_200028_28000000008000 : Winning 30 0x200028 0x28000000008000 :=
  nodePacked 0 1 false
    [(0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x4fd7f07ff70f7fd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x1000090000900000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 63 42 (.force 29 46 (.fork 25 17 57))))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.force 42 63 (.fork 25 57 59))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))))),
    (0x2000000000000000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 2 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55))))))))]
    [1, 27, 39, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_28000000008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_28000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_28008000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_28020000008000,
     True.intro⟩

public theorem win_200028_40000004001000 : Winning 30 0x200028 0x40000004001000 :=
  nodePacked 41 0 false
    [(0xd0004d0020500005, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000000000002, .force 37 53 (.force 22 60 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0xfbfb0ffdb8fefd0, .force 1 61 (.force 0 2 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_40004004000000 : Winning 30 0x200028 0x40004004000000 :=
  nodePacked 22 0 false
    [(0xd0000900005, .force 37 53 (.force 41 60 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25)))))),
    (0xfbbf0bffb0fbfd2, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61))))),
    (0x6000020000000000, .force 23 20 (.force 37 53 (.force 63 43 (.force 42 0 (.force 47 32 (.force 15 31 (.fork 7 11 52))))))),
    (0x9000000000000000, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.force 15 11 (.force 0 10 (.force 1 2 (.force 9 13 (.fork 6 4 12)))))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1001000001100,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1000001001100,
     True.intro⟩

public theorem win_200028_40040000000001 : Winning 30 0x200028 0x40040000000001 :=
  nodePacked 41 1 false
    [(0x2202000002022202, .force 37 53 (.force 33 45 (.force 48 18 (.force 15 26 (.force 7 11 (.fork 22 52 60)))))),
    (0xdd0dd9ddfdddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x90002200000000, .force 60 22 (.force 1 61 (.force 9 13 (.force 25 57 (.force 12 6 (.force 38 51 (.fork 44 28 35))))))),
    (0x200000000000, .force 37 53 (.force 1 61 (.force 13 9 (.force 49 25 (.force 33 17 (.force 48 18 (.force 15 26 (.force 7 11 (.fork 22 52 60)))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_801002000000800,
     True.intro⟩

end TicTacToe.Qubic
