module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2006400040_4040400040000008 : Winning 28 0x2006400040 0x4040400040000008 :=
  nodePacked 14 0 false
    [(0xbfb8bb9bb9bf0fb7, .force 50 38 (.force 13 49 (.fork 15 12 48))),
    (0x304440000b000, .force 2 10 (.force 7 52 (.force 5 4 (.force 24 27 (.force 28 19 (.force 20 16 (.fork 21 23 53)))))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400a00_b00080008001000,
     True.intro⟩

public theorem win_2006400040_4044000000010008 : Winning 28 0x2006400040 0x4044000000010008 :=
  nodePacked 58 0 false
    [(0x3b0affcff98e7f07, .force 48 15 (.force 7 52 (.force 5 4 (.fork 53 21 63)))),
    (0x80b00010003000b0, .force 13 49 (.force 10 42 (.force 14 2 (.fork 15 12 48)))),
    (0x1000000008000, .force 42 10 (.force 27 24 (.force 59 8 (.force 56 57 (.fork 11 41 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_4044000001000008 : Winning 28 0x2006400040 0x4044000001000008 :=
  nodePacked 58 0 false
    [(0x3b0affcff88f7f07, .force 48 15 (.force 7 52 (.force 5 4 (.fork 53 21 63)))),
    (0x80b00010003000b0, .force 13 49 (.force 10 42 (.force 14 2 (.fork 15 12 48)))),
    (0x1000000008000, .force 42 10 (.force 32 47 (.force 18 30 (.force 19 28 (.force 16 17 (.force 7 52 (.force 5 4 (.fork 21 31 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_4044000008000008 : Winning 28 0x2006400040 0x4044000008000008 :=
  nodePacked 58 0 false
    [(0x3b0aff8ff18f7f07, .force 7 52 (.force 5 4 (.force 53 21 (.fork 48 15 63)))),
    (0x80b00050003000b0, .force 13 49 (.force 10 42 (.force 14 2 (.fork 15 12 48)))),
    (0x1000000008000, .force 42 10 (.force 32 47 (.force 18 30 (.force 19 28 (.force 16 17 (.force 7 52 (.force 5 4 (.fork 21 31 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_4044000010000008 : Winning 28 0x2006400040 0x4044000010000008 :=
  nodePacked 58 0 false
    [(0x3b0affcfe98f7f07, .force 48 15 (.force 7 52 (.force 5 4 (.fork 53 21 63)))),
    (0x80b10010003080b0, .force 42 10 (.force 59 8 (.force 56 57 (.force 11 41 (.fork 27 24 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_4044000040000008 : Winning 28 0x2006400040 0x4044000040000008 :=
  nodePacked 58 0 false
    [(0x3b0abf8fb98f3f07, .force 7 52 (.force 5 4 (.force 53 21 (.fork 48 15 63)))),
    (0x80b10050003080b0, .force 27 24 (.force 42 10 (.force 59 8 (.force 56 57 (.fork 11 41 43)))))]
    [14, 46] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_6224200000_8002000000022022,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_6224200000_8002000000020222,
     True.intro⟩

public theorem win_2006400040_4080004000200008 : Winning 28 0x2006400040 0x4080004000200008 :=
  nodePacked 4 0 false
    [(0xbf6fff9ff99fff07, .fork 7 5 52),
    (0x100000000000a0, .force 13 49 (.force 15 48 (.force 12 14 (.force 8 0 (.force 24 27 (.force 42 59 (.force 10 58 (.force 11 9 (.fork 56 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_4440000000010008 : Winning 28 0x2006400040 0x4440000000010008 :=
  nodePacked 50 0 false
    [(0xbbb0ffdff9be5fb7, .force 49 13 (.fork 48 15 51)),
    (0xb00000000a000, .force 18 30 (.force 14 38 (.fork 2 10 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_4440000001000008 : Winning 28 0x2006400040 0x4440000001000008 :=
  nodePacked 50 0 false
    [(0xbbb0ffdff8bf5fb7, .force 49 13 (.fork 48 15 51)),
    (0xb00000000a000, .force 18 30 (.force 14 38 (.fork 2 10 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_4440000008000008 : Winning 28 0x2006400040 0x4440000008000008 :=
  nodePacked 50 0 false
    [(0xbbb0ffdff1bf5fb7, .force 49 13 (.fork 48 15 51)),
    (0xb00000000a000, .force 18 30 (.force 14 38 (.fork 2 10 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_4440000010000008 : Winning 28 0x2006400040 0x4440000010000008 :=
  nodePacked 50 0 false
    [(0xbbb0ffdfe9bf5fb7, .force 49 13 (.fork 48 15 51)),
    (0xb00000000a000, .force 14 38 (.force 2 10 (.fork 18 30 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_4440000040000008 : Winning 28 0x2006400040 0x4440000040000008 :=
  nodePacked 50 0 false
    [(0xbbb8ff9fb9bf0fb7, .force 14 38 (.force 13 49 (.fork 15 12 48))),
    (0x300400000b000, .force 19 28 (.force 7 52 (.force 5 4 (.force 27 24 (.force 31 23 (.fork 21 16 53))))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002444000_4044400040000008,
     True.intro⟩

public theorem win_2006400040_8040000000804008 : Winning 28 0x2006400040 0x8040000000804008 :=
  nodePacked 43 0 false
    [(0x6626f55ff03f3737, .force 52 7 (.force 27 24 (.force 11 59 (.force 56 41 (.fork 48 15 60))))),
    (0x1990028000008880, .force 24 27 (.force 30 18 (.force 28 19 (.force 31 29 (.fork 16 20 21))))),
    (0x9000009000000, .force 7 52 (.force 5 4 (.force 13 49 (.force 19 28 (.force 18 30 (.force 16 17 (.fork 21 31 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_8040000001800008 : Winning 28 0x2006400040 0x8040000001800008 :=
  nodePacked 43 0 false
    [(0x7f0ff7cf0800ff07, .force 7 52 (.force 5 4 (.force 19 28 (.force 18 30 (.force 16 17 (.fork 21 31 53)))))),
    (0x900010203300b0, .force 13 49 (.force 15 48 (.force 12 14 (.force 28 19 (.force 60 44 (.fork 30 18 45)))))),
    (0x20000000040000, .force 28 19 (.force 49 13 (.force 48 15 (.force 51 50 (.force 12 38 (.force 60 44 (.fork 52 7 56))))))),
    (0xd0080000, .force 7 52 (.force 5 4 (.force 15 48 (.force 10 0 (.force 2 14 (.fork 42 58 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_8040000010800008 : Winning 28 0x2006400040 0x8040000010800008 :=
  nodePacked 43 0 false
    [(0x7fb0770f60374737, .force 24 27 (.force 49 13 (.force 48 15 (.force 12 36 (.fork 51 38 50))))),
    (0x1001000009080, .force 49 13 (.force 27 24 (.force 11 59 (.force 41 56 (.force 57 9 (.force 33 45 (.force 1 17 (.fork 61 21 53)))))))),
    (0xe80c089082800, .force 7 52 (.force 5 4 (.force 15 48 (.force 10 0 (.force 2 14 (.fork 42 58 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_8040080000004008 : Winning 28 0x2006400040 0x8040080000004008 :=
  nodePacked 23 0 false
    [(0x7fbff7df6037bfb7, .force 19 28 (.fork 27 24 31)),
    (0x99080000, .force 7 52 (.force 5 4 (.fork 21 20 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_8040080001000008 : Winning 28 0x2006400040 0x8040080001000008 :=
  nodePacked 23 0 false
    [(0x7f0ff7cff80fff07, .force 7 52 (.force 5 4 (.fork 21 20 53))),
    (0xb00010001000b0, .force 18 30 (.force 19 28 (.force 16 17 (.fork 31 21 27)))),
    (0x200000, .force 7 52 (.force 15 48 (.force 19 28 (.force 27 31 (.fork 39 51 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_8040080010000008 : Winning 28 0x2006400040 0x8040080010000008 :=
  nodePacked 23 0 false
    [(0x7fb7f7d76006ffb7, .force 27 24 (.force 31 19 (.fork 21 16 20))),
    (0x8000889090000, .force 7 52 (.force 5 4 (.fork 21 20 53))),
    (0x300000, .force 13 49 (.force 15 48 (.force 12 14 (.force 51 38 (.fork 27 24 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400080_8010004010008000 : Winning 28 0x2006400080 0x8010004010008000 :=
  nodePacked 42 0 false
    [(0x80080910029, .force 47 32 (.force 2 62 (.force 10 58 (.force 8 59 (.force 11 9 (.force 24 27 (.fork 56 40 41))))))),
    (0x70ef709f602e7256, .force 27 24 (.force 59 8 (.force 11 43 (.force 58 10 (.fork 56 41 57))))),
    (0x700030001000d00, .force 2 62 (.force 18 30 (.force 50 34 (.force 49 13 (.force 48 51 (.force 3 33 (.force 0 1 (.fork 32 16 47)))))))),
    (0x800000008000000, .force 2 62 (.force 10 58 (.force 6 14 (.force 5 4 (.force 13 49 (.force 9 1 (.force 3 12 (.fork 41 57 60))))))))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_24004600002_2008002880000008,
     True.intro⟩

public theorem win_2006400400_40000042220 : Winning 28 0x2006400400 0x40000042220 :=
  nodePacked 1 0 false
    [(0xeee6fb57e0b35155, .force 7 52 (.force 15 48 (.force 3 11 (.force 19 28 (.force 51 35 (.fork 27 24 39)))))),
    (0x1101000800000808, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 39 55 (.force 51 15 (.fork 38 12 36))))))),
    (0x80, .force 24 27 (.force 28 19 (.force 48 15 (.force 12 36 (.force 60 44 (.force 56 52 (.fork 41 3 11))))))),
    (0x8000000008000, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 39 55 (.force 38 36 (.force 14 50 (.fork 6 2 54)))))))),
    (0x10080000, .force 7 52 (.force 15 48 (.force 3 11 (.force 2 0 (.force 6 14 (.force 27 24 (.force 38 54 (.fork 39 36 51)))))))),
    (0x8009000000, .force 7 52 (.force 15 48 (.force 3 11 (.force 2 0 (.force 6 14 (.force 19 28 (.force 38 54 (.fork 51 12 35)))))))),
    (0x10000000000000, .force 15 48 (.force 19 28 (.force 27 24 (.force 51 39 (.force 3 35 (.force 11 7 (.fork 41 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400400_40000200025 : Winning 28 0x2006400400 0x40000200025 :=
  nodePacked 63 1 false
    [(0x7ffe7bde60167bd0, .force 15 48 (.force 19 28 (.force 31 47 (.fork 27 23 24)))),
    (0x1000000008000, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 3 43 (.force 51 35 (.fork 55 39 59))))))),
    (0x800199890000, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56)))))]
    [1, 3] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000648000_1002304010000,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000648000_1002204010001,
     True.intro⟩

public theorem win_2006400400_40000200029 : Winning 28 0x2006400400 0x40000200029 :=
  nodePacked 63 1 false
    [(0x7ff67bd409927bd0, .force 28 19 (.force 15 48 (.force 31 47 (.fork 30 18 29)))),
    (0x8000000008000, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 39 55 (.force 38 36 (.force 14 50 (.fork 6 2 54)))))))),
    (0x800bf00d0000, .force 49 13 (.force 24 27 (.force 48 15 (.force 51 50 (.fork 12 36 38))))),
    (0x1000000000000, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 39 55 (.force 51 15 (.fork 38 12 36)))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000648000_1002304000001,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000648000_1002204010001,
     True.intro⟩

public theorem win_2006400400_40000200061 : Winning 28 0x2006400400 0x40000200061 :=
  nodePacked 63 1 false
    [(0x7ffe7bde60167b0e, .force 15 48 (.force 19 28 (.force 31 47 (.fork 27 23 24)))),
    (0x1000000008010, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 3 43 (.force 51 35 (.fork 55 39 59))))))),
    (0x800199890000, .force 18 30 (.force 48 15 (.force 3 33 (.force 60 41 (.fork 52 7 56)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000648000_1002204020002,
     True.intro⟩

public theorem win_2006400400_400002000a1 : Winning 28 0x2006400400 0x400002000a1 :=
  nodePacked 63 1 false
    [(0x7ffe7bdf09907b0e, .force 30 18 (.force 28 19 (.force 31 29 (.fork 15 47 48)))),
    (0x1000000008000, .force 30 18 (.force 13 49 (.force 28 19 (.force 29 31 (.force 46 12 (.force 62 14 (.fork 61 45 60))))))),
    (0x8000f00f0000, .force 49 13 (.force 24 27 (.force 48 15 (.force 51 50 (.fork 12 36 38)))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym34 (by decide +kernel) (by decide +kernel) win_24000648000_1002b04000000,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000648000_1002204020002,
     True.intro⟩

public theorem win_2006400400_400002000b0 : Winning 28 0x2006400400 0x400002000b0 :=
  nodePacked 6 0 false
    [(0x7fbbfb9ff99fbb0a, .force 38 54 (.fork 14 2 50)),
    (0x44000000004004, .force 18 30 (.force 24 27 (.force 48 15 (.force 3 33 (.fork 12 9 36)))))]
    [0, 38, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400440_400002000b1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400440_440002000b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400440_80000400002000b0,
     True.intro⟩

public theorem win_2006400400_400002000e0 : Winning 28 0x2006400400 0x400002000e0 :=
  nodePacked 4 0 false
    [(0x7ff0fb1ff09f0b0e, .force 13 49 (.force 15 48 (.force 12 14 (.force 27 24 (.fork 51 38 39))))),
    (0xd00c001005000, .force 13 49 (.force 28 19 (.force 30 18 (.force 29 31 (.force 45 61 (.force 60 15 (.fork 41 3 33))))))),
    (0x200000000a000, .force 28 19 (.force 18 30 (.force 24 27 (.force 20 16 (.force 36 52 (.force 12 48 (.fork 38 39 51))))))),
    (0x8000000, .force 13 49 (.force 15 48 (.force 12 14 (.force 0 8 (.force 28 19 (.force 30 18 (.fork 60 44 45)))))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400402_40000202221,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400402_8000040000202220,
     True.intro⟩

public theorem win_2006400400_40000200821 : Winning 28 0x2006400400 0x40000200821 :=
  nodePacked 63 1 false
    [(0x7ffe7bdf600673de, .force 19 28 (.force 27 24 (.force 31 23 (.fork 15 47 48)))),
    (0x1000000008000, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 3 43 (.force 51 35 (.fork 55 39 59))))))),
    (0x800099990000, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400400_400080000e0 : Winning 28 0x2006400400 0x400080000e0 :=
  nodePacked 4 0 false
    [(0xeff0cbdda1b30b07, .force 13 49 (.force 15 48 (.force 12 14 (.force 30 18 (.force 60 45 (.fork 28 19 44)))))),
    (0x1001000000009008, .force 13 49 (.force 18 30 (.force 19 28 (.force 17 16 (.force 29 21 (.force 45 61 (.force 41 33 (.force 11 56 (.fork 9 8 57))))))))),
    (0xe000000006000, .force 15 48 (.force 28 19 (.force 30 18 (.force 60 45 (.force 12 44 (.force 8 0 (.force 9 11 (.fork 41 3 57)))))))),
    (0x200240040000, .force 13 49 (.force 15 48 (.force 12 14 (.force 8 0 (.force 9 11 (.force 28 19 (.force 41 57 (.fork 60 3 44)))))))),
    (0x100010080000, .force 13 49 (.force 15 48 (.force 12 14 (.force 8 0 (.force 9 11 (.force 30 18 (.force 41 57 (.fork 45 33 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400400_40400040024 : Winning 28 0x2006400400 0x40400040024 :=
  nodePacked 50 0 false
    [(0xfff0bb9bf9bb5bdb, .force 48 15 (.fork 49 13 51)),
    (0xb00000000a000, .force 19 28 (.force 7 52 (.force 38 14 (.force 39 36 (.force 23 55 (.fork 27 24 31)))))),
    (0x400000000000, .force 38 14 (.force 51 12 (.fork 49 13 48)))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6204202000_20002040222,
     True.intro⟩

public theorem win_2006400400_40400200021 : Winning 28 0x2006400400 0x40400200021 :=
  nodePacked 63 1 false
    [(0x7ff63b9a60147bde, .force 15 48 (.force 19 28 (.force 31 47 (.fork 27 23 24)))),
    (0x1000100008000, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 3 43 (.force 55 39 (.fork 51 35 59))))))),
    (0x800099890000, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56)))))]
    [17, 38, 46, 51] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000648000_1003205000000,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000648000_1002207000000,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000648000_100220d000000,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000648000_1002205001000,
     True.intro⟩

public theorem win_2006400400_44000200021 : Winning 28 0x2006400400 0x44000200021 :=
  nodePacked 63 1 false
    [(0x7f7e3b9a60167bce, .force 15 48 (.force 19 28 (.force 31 47 (.fork 27 23 24)))),
    (0x1000000008000, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 3 43 (.force 51 35 (.fork 55 39 59))))))),
    (0x800199890000, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56)))))]
    [4, 34, 46, 55] (by decide +kernel)
    ⟨transportedSparse sym34 (by decide +kernel) (by decide +kernel) win_24000648000_1042304000000,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000648000_1002207000000,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000648000_100220e000000,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000648000_1002206002000,
     True.intro⟩

public theorem win_2006400400_44000200030 : Winning 28 0x2006400400 0x44000200030 :=
  nodePacked 55 0 false
    [(0x7f6fbb0b6007fb4e, .force 7 52 (.force 19 28 (.force 23 39 (.fork 27 24 31)))),
    (0x10009099980000, .force 18 30 (.force 49 13 (.force 48 15 (.force 3 33 (.force 51 50 (.force 63 59 (.force 53 58 (.force 57 61 (.fork 41 9 60)))))))))]
    [0, 7, 34, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214200000_200024c0008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214200000_200024d0000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214200000_200024c0200,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214200000_2000200024c0000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214200000_10000200024c0000,
     True.intro⟩

public theorem win_2006400400_44400040020 : Winning 28 0x2006400400 0x44400040020 :=
  nodePacked 46 0 false
    [(0xff02bb1b00027b4b, .force 7 52 (.force 27 24 (.force 19 28 (.force 23 31 (.force 39 55 (.fork 15 48 51)))))),
    (0xe00080f9b90010, .force 13 49 (.force 15 48 (.force 12 14 (.force 7 52 (.force 3 11 (.force 9 6 (.fork 41 57 60))))))),
    (0x19000000008080, .force 13 49 (.force 24 27 (.force 28 19 (.force 16 20 (.force 31 21 (.force 29 30 (.force 45 61 (.force 44 47 (.fork 12 60 63)))))))))]
    [2, 50] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006200200_e0008000840,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006200200_8000e0008000040,
     True.intro⟩

public theorem win_2006400400_44400200020 : Winning 28 0x2006400400 0x44400200020 :=
  nodePacked 46 0 false
    [(0x3f78bb9bb99b0bca, .force 13 49 (.force 30 18 (.force 14 62 (.fork 15 12 48)))),
    (0x4006000040007004, .force 15 48 (.force 7 52 (.force 11 3 (.force 9 8 (.fork 41 56 57))))),
    (0x1000000008000, .force 13 49 (.force 28 19 (.force 30 18 (.force 29 31 (.force 61 45 (.force 62 14 (.fork 63 12 60))))))),
    (0x40000, .force 13 49 (.force 15 48 (.force 12 14 (.force 7 52 (.force 3 11 (.force 9 6 (.fork 41 57 60)))))))]
    [0, 4, 55, 63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006200200_e0000400048,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006200200_e0000400044,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006200200_40000e0000400040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006200200_10000e0000400040,
     True.intro⟩

public theorem win_2006400400_44401000020 : Winning 28 0x2006400400 0x44401000020 :=
  nodePacked 46 0 false
    [(0xbff8bb9bb8bb0bdb, .force 13 49 (.force 30 18 (.force 14 62 (.fork 15 12 48)))),
    (0x4006000000007004, .force 52 7 (.force 18 30 (.force 48 15 (.force 3 33 (.fork 60 41 56))))),
    (0x1000000008000, .force 13 49 (.force 28 19 (.force 30 18 (.force 29 31 (.force 61 45 (.force 62 14 (.fork 63 12 60))))))),
    (0x40040000, .force 13 49 (.force 15 48 (.force 12 14 (.force 7 52 (.force 3 11 (.force 9 6 (.fork 41 57 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400400_44408000020 : Winning 28 0x2006400400 0x44408000020 :=
  nodePacked 46 0 false
    [(0xbff8bb9bb1bb0bdb, .force 13 49 (.force 30 18 (.force 14 62 (.fork 15 12 48)))),
    (0x4006000040007004, .force 15 48 (.force 7 52 (.force 11 3 (.force 9 8 (.fork 41 56 57))))),
    (0x1000000008000, .force 13 49 (.force 18 30 (.force 19 28 (.force 17 16 (.force 29 21 (.force 45 61 (.force 41 33 (.force 11 56 (.fork 9 8 57))))))))),
    (0x40000, .force 13 49 (.force 15 48 (.force 12 14 (.force 7 52 (.force 3 11 (.force 9 6 (.fork 41 57 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400400_c0008000820 : Winning 28 0x2006400400 0xc0008000820 :=
  nodePacked 59 0 false
    [(0xf7b0f08ff0bf039b, .force 15 48 (.force 13 49 (.force 14 12 (.force 6 2 (.fork 38 50 54))))),
    (0x46005001007004, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56))))),
    (0x8000000000040, .force 7 52 (.force 15 48 (.force 30 18 (.force 28 19 (.force 60 45 (.force 12 44 (.fork 13 14 49))))))),
    (0x1000000008000, .force 19 28 (.force 18 30 (.force 17 16 (.force 13 49 (.force 29 21 (.force 45 61 (.force 41 33 (.force 3 60 (.force 51 35 (.force 63 55 (.fork 12 38 46)))))))))))]
    [40, 41] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_23804200000_404701000000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_23804200000_44701000000,
     True.intro⟩

public theorem win_2006400400_d0000200020 : Winning 28 0x2006400400 0xd0000200020 :=
  nodePacked 41 0 false
    [(0x7cfff0dff99ff0de, .force 9 57 (.fork 11 8 56)),
    (0x300000000000b00, .force 15 48 (.force 30 18 (.fork 45 33 60)))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200200_220200400048,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200200_1000220200400040,
     True.intro⟩

public theorem win_2006400400_e0000040020 : Winning 28 0x2006400400 0xe0000040020 :=
  nodePacked 40 0 false
    [(0xffb0f089f8bb0b93, .force 13 49 (.force 15 48 (.force 14 12 (.force 6 2 (.fork 38 50 54))))),
    (0x4e00540000f004, .force 28 19 (.force 52 7 (.force 24 27 (.force 56 8 (.force 60 48 (.fork 20 0 16)))))),
    (0x1000200000048, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 39 55 (.force 51 15 (.fork 38 12 36))))))),
    (0x1000000, .force 7 52 (.force 19 28 (.force 13 49 (.force 15 48 (.force 3 11 (.force 12 14 (.fork 51 35 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400400_e0000200020 : Winning 28 0x2006400400 0xe0000200020 :=
  nodePacked 40 0 false
    [(0x4c00500000d004, .force 13 49 (.force 24 27 (.force 28 19 (.force 20 16 (.force 52 7 (.force 56 8 (.fork 60 0 48))))))),
    (0x5fb0f08ff89f0b98, .force 13 49 (.force 15 48 (.force 14 12 (.force 6 2 (.fork 38 50 54))))),
    (0x3000000002040, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 39 55 (.force 51 15 (.fork 38 12 36))))))),
    (0x1000000, .force 13 49 (.force 7 52 (.force 15 48 (.force 12 14 (.force 3 11 (.force 6 9 (.fork 38 51 54)))))))]
    [0, 1, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400400_444000200021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400400_444000200030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400400_80444000200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400400_8000444000200020,
     True.intro⟩

public theorem win_2006400400_e0001000020 : Winning 28 0x2006400400 0xe0001000020 :=
  nodePacked 40 0 false
    [(0xe6a0f09ff0bf0117, .force 13 49 (.force 7 52 (.force 15 48 (.force 12 14 (.force 3 11 (.force 6 9 (.fork 38 51 54))))))),
    (0x1110000000018c8, .force 13 49 (.force 28 19 (.force 30 18 (.force 29 31 (.force 45 61 (.force 60 15 (.force 20 0 (.fork 21 17 23)))))))),
    (0x84e004008006200, .force 52 7 (.force 28 19 (.force 48 15 (.force 60 56 (.force 0 20 (.force 32 16 (.fork 44 12 36))))))),
    (0x1000000000008000, .force 13 49 (.force 7 52 (.force 18 30 (.force 19 28 (.force 16 17 (.force 31 21 (.force 23 27 (.force 39 55 (.force 38 36 (.force 14 50 (.fork 6 2 54)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400400_e0040000020 : Winning 28 0x2006400400 0xe0040000020 :=
  nodePacked 40 0 false
    [(0xe6e6d05fb0bf725f, .force 24 27 (.force 48 15 (.force 56 8 (.fork 52 7 60)))),
    (0x1910208008000980, .force 13 49 (.force 15 48 (.force 14 12 (.force 6 2 (.fork 38 50 54))))),
    (0x9000000008000, .force 28 19 (.force 52 7 (.force 24 27 (.force 8 56 (.force 20 16 (.force 4 36 (.fork 0 12 60))))))),
    (0x1000000, .force 13 49 (.force 7 52 (.force 15 48 (.force 12 14 (.force 3 11 (.force 6 9 (.fork 38 51 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400400_4040000040024 : Winning 28 0x2006400400 0x4040000040024 :=
  nodePacked 34 0 false
    [(0xfff0fb09f0bb0bd3, .force 13 49 (.force 27 24 (.force 15 48 (.force 51 39 (.fork 12 14 38))))),
    (0x3000200006008, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 39 55 (.force 51 15 (.fork 38 12 36))))))),
    (0x9000, .force 7 52 (.force 13 49 (.force 24 27 (.force 28 19 (.force 16 20 (.force 31 21 (.force 29 30 (.force 45 61 (.force 41 33 (.force 11 56 (.fork 9 8 57))))))))))),
    (0x9009000000, .force 7 52 (.force 15 48 (.force 3 11 (.force 19 28 (.force 13 49 (.force 51 35 (.fork 12 14 38))))))),
    (0x8004000000000, .force 13 49 (.force 48 15 (.force 28 19 (.force 52 7 (.force 60 56 (.force 12 44 (.fork 24 27 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400400_4040000200021 : Winning 28 0x2006400400 0x4040000200021 :=
  nodePacked 63 1 false
    [(0x7ffa7bdf60067bde, .force 19 28 (.force 27 24 (.force 31 23 (.fork 15 47 48)))),
    (0x1000000008000, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 3 43 (.force 51 35 (.fork 55 39 59))))))),
    (0x800099990000, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400400_4040400040020 : Winning 28 0x2006400400 0x4040400040020 :=
  nodePacked 2 0 false
    [(0xfff0bb9bf9bb0b0b, .force 13 49 (.force 14 6 (.fork 15 12 48))),
    (0xb00000000b010, .force 6 14 (.force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 38 54 (.fork 39 36 55))))))),
    (0x40c0, .force 24 27 (.force 28 19 (.force 48 15 (.force 12 36 (.force 60 44 (.force 56 52 (.fork 41 3 11)))))))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400404_4044400040020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400404_4440400040020,
     True.intro⟩

public theorem win_2006400400_8040000200021 : Winning 28 0x2006400400 0x8040000200021 :=
  nodePacked 63 1 false
    [(0x7ff67bdb60047bde, .force 19 28 (.force 27 24 (.force 31 23 (.fork 15 47 48)))),
    (0x1000000008000, .force 30 18 (.force 28 19 (.force 29 31 (.force 46 12 (.force 14 62 (.force 6 2 (.fork 38 50 54))))))),
    (0x800090090000, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56))))),
    (0x9900000, .force 30 18 (.force 28 19 (.force 31 29 (.fork 15 47 48))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000648000_1003204001000,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000648000_1002205001000,
     True.intro⟩

public theorem win_2006400400_9040000200020 : Winning 28 0x2006400400 0x9040000200020 :=
  nodePacked 0 1 false
    [(0xeca0fa4760006a46, .force 24 27 (.force 28 19 (.force 20 16 (.force 40 60 (.force 8 56 (.force 52 7 (.fork 4 12 36))))))),
    (0x1350011000901190, .force 18 30 (.force 19 28 (.force 17 16 (.force 24 27 (.force 49 13 (.force 1 33 (.force 2 3 (.force 50 34 (.fork 14 6 38))))))))),
    (0x8808008000, .force 7 52 (.force 18 30 (.force 19 28 (.force 17 16 (.force 49 13 (.force 1 33 (.force 2 3 (.force 14 6 (.fork 50 34 38))))))))),
    (0x4000000020000, .force 49 13 (.force 18 30 (.force 24 27 (.force 28 19 (.force 20 16 (.force 40 60 (.force 8 56 (.force 52 7 (.fork 4 12 36)))))))))]
    [3, 16, 18, 19, 24, 28, 31, 49] (by decide +kernel)
    ⟨moveForcesPacked 19 28 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006480401_9040010200028),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_9040000210020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_9040000240020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_9040000280020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_9040001200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_9040010200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_9040080200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_b040000200020,
     True.intro⟩

public theorem win_2006400400_80044000200020 : Winning 28 0x2006400400 0x80044000200020 :=
  nodePacked 4 0 false
    [(0x7f6fbb0be006fb4e, .force 28 19 (.force 52 7 (.force 20 36 (.fork 24 16 27)))),
    (0x10009019990080, .force 13 49 (.force 15 48 (.force 12 14 (.force 30 18 (.force 60 45 (.force 3 41 (.force 9 6 (.fork 8 0 11))))))))]
    [0, 34, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400402_2000060000200021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400402_2000070000200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400402_20000e0000200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400402_a000060000200020,
     True.intro⟩

public theorem win_2006400400_800040000200021 : Winning 28 0x2006400400 0x800040000200021 :=
  nodePacked 63 1 false
    [(0x77fe7bdf60067bde, .force 19 28 (.force 27 24 (.force 31 23 (.fork 15 47 48)))),
    (0x8000, .force 19 28 (.force 27 24 (.force 23 31 (.force 3 43 (.force 41 60 (.force 11 56 (.fork 9 8 57))))))),
    (0x800099990000, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56))))),
    (0x1000000000000, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 3 43 (.force 11 15 (.fork 41 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400400_800040008000820 : Winning 28 0x2006400400 0x800040008000820 :=
  nodePacked 43 0 false
    [(0xf7b0f38ff0bf039b, .force 15 48 (.force 13 49 (.force 14 12 (.force 6 2 (.fork 38 50 54))))),
    (0x4e005001007044, .force 7 52 (.force 15 48 (.force 30 18 (.force 28 19 (.force 31 29 (.force 63 47 (.force 3 23 (.fork 60 41 45)))))))),
    (0x1000000008000, .force 13 49 (.force 19 28 (.force 18 30 (.force 17 16 (.force 29 21 (.force 45 61 (.force 41 33 (.force 3 60 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400400_8000c0008000020 : Winning 28 0x2006400400 0x8000c0008000020 :=
  nodePacked 11 0 false
    [(0xf0fff1dff1bff0df, .force 41 56 (.fork 9 8 57)),
    (0x700000000000300, .force 7 52 (.fork 15 3 48))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400c00_8000e0008000020,
     True.intro⟩

public theorem win_2006400400_8000040000200024 : Winning 28 0x2006400400 0x8000040000200024 :=
  nodePacked 0 1 false
    [(0x7ffefbde60067bda, .force 24 27 (.force 28 19 (.force 16 20 (.fork 48 15 32)))),
    (0x1000000008000, .force 24 27 (.force 28 19 (.force 20 16 (.force 40 60 (.force 8 56 (.force 52 7 (.fork 4 12 36))))))),
    (0x199990000, .force 7 52 (.force 15 48 (.force 3 11 (.force 30 18 (.fork 60 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400400_8000040000200028 : Winning 28 0x2006400400 0x8000040000200028 :=
  nodePacked 0 1 false
    [(0x7ffef3de09107bd6, .force 18 30 (.force 19 28 (.force 16 17 (.fork 48 15 32)))),
    (0x1000000008000, .force 24 27 (.force 28 19 (.force 20 16 (.force 60 40 (.force 12 44 (.force 4 8 (.fork 52 7 36))))))),
    (0x190090000, .force 13 49 (.force 27 24 (.force 15 48 (.force 12 14 (.fork 51 38 39))))),
    (0x60060000, .force 24 27 (.force 28 19 (.force 16 20 (.fork 48 15 32))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_8000040000a00028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_80000c0000200028,
     True.intro⟩

public theorem win_2006400400_8000040000200060 : Winning 28 0x2006400400 0x8000040000200060 :=
  nodePacked 0 1 false
    [(0x7ffe7bde60867b0e, .force 28 19 (.force 48 15 (.force 16 32 (.fork 24 20 27)))),
    (0x800199190010, .force 7 52 (.force 15 48 (.force 11 3 (.force 9 8 (.fork 41 56 57))))),
    (0x1000000008000, .force 18 30 (.force 19 28 (.force 17 16 (.force 34 51 (.force 2 50 (.force 49 13 (.fork 1 3 33)))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_80000400002000e0,
     True.intro⟩

public theorem win_2006400400_80000400002000a0 : Winning 28 0x2006400400 0x80000400002000a0 :=
  nodePacked 0 1 false
    [(0x7ffefbde09907b0e, .force 18 30 (.force 19 28 (.force 16 17 (.fork 48 15 32)))),
    (0x1000000008000, .force 18 30 (.force 19 28 (.force 17 16 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 51 34 35))))))),
    (0x1f00f0000, .force 13 49 (.force 15 48 (.force 12 14 (.force 27 24 (.fork 51 38 39)))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_80000400002000b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_80000400002000e0,
     True.intro⟩

public theorem win_2006400400_8000040000200820 : Winning 28 0x2006400400 0x8000040000200820 :=
  nodePacked 0 1 false
    [(0x7ffefbde099073de, .force 18 30 (.force 19 28 (.force 16 17 (.fork 48 15 32)))),
    (0x1000000008000, .force 18 30 (.force 19 28 (.force 17 16 (.force 34 51 (.force 2 50 (.force 49 13 (.fork 1 3 33))))))),
    (0x1f00f0000, .force 13 49 (.force 27 24 (.force 15 48 (.force 51 39 (.fork 12 14 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400400_8000040400200020 : Winning 28 0x2006400400 0x8000040400200020 :=
  nodePacked 0 1 false
    [(0x7ffebb9a60067bde, .force 24 27 (.force 28 19 (.force 16 20 (.fork 48 15 32)))),
    (0x1000000008000, .force 24 27 (.force 28 19 (.force 20 16 (.force 40 60 (.force 8 56 (.force 52 7 (.fork 4 12 36))))))),
    (0x199990000, .force 7 52 (.force 15 48 (.force 3 11 (.force 30 18 (.fork 60 41 45)))))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_8000044400200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400401_80000d0000200020,
     True.intro⟩

public theorem win_2006400400_8000044000200020 : Winning 28 0x2006400400 0x8000044000200020 :=
  nodePacked 0 1 false
    [(0x7f7ebb9a60067bce, .force 24 27 (.force 28 19 (.force 16 20 (.fork 48 15 32)))),
    (0x1000000008000, .force 18 30 (.force 19 28 (.force 17 16 (.force 34 51 (.force 2 50 (.force 49 13 (.fork 1 3 33))))))),
    (0x199990000, .force 7 52 (.force 15 48 (.force 3 11 (.force 30 18 (.fork 60 41 45)))))]
    [4, 34, 46, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_8000044000200030,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_8000044400200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400401_80000e0000200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_8080044000200020,
     True.intro⟩

public theorem win_2006400400_8004040000200020 : Winning 28 0x2006400400 0x8004040000200020 :=
  nodePacked 0 1 false
    [(0x7ffafbde60067bde, .force 24 27 (.force 28 19 (.force 16 20 (.fork 48 15 32)))),
    (0x1000000808000, .force 18 30 (.force 19 28 (.force 17 16 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 51 34 35))))))),
    (0x199190000, .force 7 52 (.force 15 48 (.force 11 3 (.force 9 8 (.fork 41 56 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400400_8008040000200020 : Winning 28 0x2006400400 0x8008040000200020 :=
  nodePacked 0 1 false
    [(0x7776fbde09907bde, .force 18 30 (.force 19 28 (.force 16 17 (.fork 48 15 32)))),
    (0x8000, .force 18 30 (.force 19 28 (.force 16 17 (.force 48 32 (.force 3 33 (.force 52 7 (.fork 60 41 56))))))),
    (0x190090000, .force 7 52 (.force 30 18 (.force 15 48 (.force 60 45 (.fork 3 11 41))))),
    (0x60060000, .force 24 27 (.force 28 19 (.force 16 20 (.fork 48 15 32)))),
    (0x1000000000000, .force 24 27 (.force 28 19 (.force 20 16 (.force 40 60 (.force 8 56 (.force 52 7 (.fork 4 12 36)))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_8088040000200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_8808040000200020,
     True.intro⟩

public theorem win_2006400400_8800040000200020 : Winning 28 0x2006400400 0x8800040000200020 :=
  nodePacked 0 1 false
    [(0x77767bde29907bde, .force 19 28 (.force 48 15 (.force 16 32 (.fork 18 17 30)))),
    (0x1000000008000, .force 18 30 (.force 19 28 (.force 17 16 (.force 49 13 (.force 1 33 (.force 2 3 (.fork 34 50 51))))))),
    (0x8001d00f0000, .force 13 49 (.force 15 48 (.force 12 14 (.force 27 24 (.fork 51 38 39)))))]
    [51, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_8808040000200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400401_8880040000200020,
     True.intro⟩

public theorem win_2006410000_44480100000 : Winning 28 0x2006410000 0x44480100000 :=
  nodePacked 46 0 false
    [(0xffffbb9b09a0ffff, .force 19 28 (.fork 18 17 30)),
    (0x700e0000, .force 15 48 (.force 13 49 (.force 12 14 (.force 7 52 (.force 3 11 (.force 9 6 (.fork 41 57 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006410000_44480800000 : Winning 28 0x2006410000 0x44480800000 :=
  nodePacked 46 0 false
    [(0xffffbb9b0930ffff, .force 19 28 (.fork 18 17 30)),
    (0x300a0000, .force 27 24 (.force 30 18 (.force 13 49 (.force 14 62 (.fork 15 12 48))))),
    (0x40040000, .force 52 7 (.force 48 15 (.force 60 56 (.force 0 32 (.force 20 40 (.force 36 4 (.fork 24 12 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006410000_e0080020000 : Winning 28 0x2006410000 0xe0080020000 :=
  nodePacked 40 0 false
    [(0xfffff0df6024ffff, .force 28 19 (.fork 24 20 27)),
    (0x19880000, .force 48 15 (.force 0 32 (.force 60 20 (.fork 52 7 56)))),
    (0x100000, .force 52 7 (.force 24 27 (.force 56 8 (.fork 48 15 60))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
