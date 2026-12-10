module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_206008402_2000222000202000 : Winning 27 0x206008402 0x2000222000202000 :=
  nodePacked 29 0 false
    [(0xdfd0dd0dd0dd0bdd, .force 27 24 (.force 49 17 (.force 51 39 (.force 38 12 (.fork 50 14 48))))),
    (0xf00d009025000, .force 42 58 (.force 8 59 (.force 11 9 (.force 3 7 (.fork 0 2 5))))),
    (0x20000000000000, .force 5 0 (.force 27 24 (.force 49 17 (.force 51 39 (.force 50 48 (.fork 38 12 14))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_226008402_2000222000202020,
     True.intro⟩

public theorem win_206008402_2000222020200000 : Winning 27 0x206008402 0x2000222020200000 :=
  nodePacked 13 0 false
    [(0x201, .force 12 14 (.force 27 24 (.fork 51 38 39))),
    (0xdfffddddd9df59dc, .fork 5 0 9)]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20600a402_2000222020200020,
     True.intro⟩

public theorem win_206028001_114d0000 : Winning 27 0x206028001 0x114d0000 :=
  nodePacked 20 1 false
    [(0x3002000002002, .force 10 5 (.force 42 58 (.fork 21 29 63))),
    (0xfffcffdde8a05ffc, .force 49 1 (.fork 37 13 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_2060a8000_9000008240008 : Winning 27 0x2060a8000 0x9000008240008 :=
  nodePacked 60 0 false
    [(0xcff0ddddb1d15ff5, .force 45 30 (.force 37 41 (.fork 49 1 13))),
    (0x2000000002, .force 28 22 (.force 12 44 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63)))))),
    (0x4000000002000, .force 49 1 (.force 45 30 (.force 41 37 (.force 9 57 (.force 11 56 (.force 8 10 (.force 28 22 (.force 44 12 (.force 46 47 (.force 38 35 (.fork 42 34 59))))))))))),
    (0x2000220040000000, .force 28 22 (.force 12 44 (.force 13 14 (.fork 49 1 37))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_10902401001_1164400000100,
     True.intro⟩

public theorem win_2060a8000_b000008040008 : Winning 27 0x2060a8000 0xb000008040008 :=
  nodePacked 50 0 false
    [(0xefb00db501910fb7, .force 28 22 (.force 14 38 (.force 12 13 (.force 60 44 (.force 30 45 (.fork 29 21 31)))))),
    (0x40b20800000040, .force 14 38 (.force 12 13 (.force 29 21 (.force 46 63 (.force 30 62 (.fork 28 22 31)))))),
    (0x400000005000, .force 21 29 (.force 31 16 (.force 63 47 (.force 0 42 (.force 10 5 (.force 22 28 (.force 20 23 (.force 60 40 (.force 61 62 (.force 41 1 (.fork 45 30 37))))))))))),
    (0x2000, .force 29 21 (.force 28 22 (.force 30 31 (.force 60 45 (.force 12 44 (.force 46 63 (.fork 14 38 62))))))),
    (0x200000, .force 14 38 (.force 12 13 (.force 28 22 (.force 60 44 (.force 30 45 (.force 46 62 (.fork 29 31 63))))))),
    (0x1000000050400000, .force 21 29 (.force 14 38 (.force 31 16 (.force 63 47 (.force 0 42 (.force 5 10 (.force 37 53 (.force 41 45 (.force 13 12 (.fork 9 1 57)))))))))),
    (0x20000000, .force 14 38 (.force 12 13 (.force 28 22 (.force 60 44 (.force 45 30 (.force 41 37 (.force 9 57 (.force 11 56 (.force 8 10 (.force 0 4 (.force 40 20 (.fork 42 43 59)))))))))))),
    (0x80000000, .force 14 38 (.force 12 13 (.force 28 22 (.force 60 44 (.force 30 45 (.force 46 62 (.fork 29 21 63))))))),
    (0x4000000000, .force 29 21 (.force 28 22 (.force 30 31 (.force 60 45 (.force 12 44 (.force 46 63 (.fork 14 13 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200021_1002000048088 : Winning 27 0x206200021 0x1002000048088 :=
  nodePacked 11 1 false
    [(0x3102020020020002, .force 27 24 (.force 59 43 (.fork 42 8 63))),
    (0xceecfdddd9997754, .force 17 29 (.force 41 56 (.fork 1 49 61)))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206200821_1002000448088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206200821_11002000048088,
     True.intro⟩

public theorem win_206200021_1002000048808 : Winning 27 0x206200021 0x1002000048808 :=
  nodePacked 7 1 false
    [(0xff76ff9df9db6406, .force 4 6 (.force 38 55 (.fork 12 8 51))),
    (0x80004000001150, .force 17 29 (.force 1 49 (.force 41 61 (.fork 9 13 57)))),
    (0x8000000000200, .force 63 42 (.force 29 17 (.force 12 46 (.fork 4 6 8))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200300_1000009041008 : Winning 27 0x206200300 0x1000009041008 :=
  nodePacked 36 0 false
    [(0xf3fef3edf0dbe0f7, .force 42 59 (.fork 10 11 58)),
    (0xc000c0000000c00, .force 41 57 (.force 1 61 (.fork 17 29 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200300_1001008041008 : Winning 27 0x206200300 0x1001008041008 :=
  nodePacked 24 0 false
    [(0xf3fef3edf0dbe0f7, .force 42 59 (.fork 10 11 58)),
    (0xc000c0000000c00, .force 41 57 (.force 1 61 (.fork 17 29 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206202001_200000002104a : Winning 27 0x206202001 0x200000002104a :=
  nodePacked 9 2 false
    [(0x7375b3fdd95dc0b4, .force 42 63 (.force 8 59 (.fork 10 11 58))),
    (0x8c884c0020800d00, .force 16 31 (.force 41 57 (.force 37 45 (.fork 48 15 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206202001_200000002120a : Winning 27 0x206202001 0x200000002120a :=
  nodePacked 6 2 false
    [(0x7bfc7bdc79dc4994, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x1000000000420, .force 16 31 (.force 24 27 (.force 42 63 (.force 8 59 (.force 40 56 (.fork 20 28 60)))))),
    (0x8400040000008000, .force 16 31 (.force 24 27 (.force 20 28 (.force 32 48 (.force 35 34 (.force 40 60 (.force 44 36 (.force 38 41 (.fork 22 23 54))))))))),
    (0x802180010000, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 5 7 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206202001_b000000020022 : Winning 27 0x206202001 0xb000000020022 :=
  nodePacked 50 2 false
    [(0x7770fbadf8dd8ecc, .force 38 14 (.force 4 55 (.force 8 12 (.fork 42 59 63)))),
    (0x880001001000110, .force 31 16 (.force 14 38 (.force 63 42 (.fork 15 12 47)))),
    (0x4000005000, .force 16 31 (.force 24 27 (.force 20 28 (.force 42 63 (.force 58 10 (.force 62 54 (.fork 22 2 23))))))),
    (0x8000040000000000, .force 16 31 (.force 24 27 (.force 20 28 (.force 60 40 (.force 14 38 (.force 15 12 (.force 30 45 (.fork 22 18 23))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206202001_b400000020002 : Winning 27 0x206202001 0xb400000020002 :=
  nodePacked 50 2 false
    [(0x3770bbad98dd8eec, .force 38 14 (.force 4 55 (.force 8 12 (.fork 42 59 63)))),
    (0x4880001061000110, .force 31 16 (.force 63 42 (.force 15 47 (.fork 14 12 38)))),
    (0x8000040000001000, .force 16 31 (.force 24 27 (.force 20 28 (.force 38 14 (.force 23 22 (.force 55 4 (.force 39 7 (.force 37 36 (.force 41 45 (.force 56 11 (.fork 40 8 60))))))))))),
    (0x4000004000, .force 16 31 (.force 24 27 (.force 28 20 (.force 42 63 (.force 58 10 (.force 62 54 (.fork 22 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206202001_e000000020022 : Winning 27 0x206202001 0xe000000020022 :=
  nodePacked 48 2 false
    [(0xfff0fffc79dcdfdc, .fork 16 31 32),
    (0x180010000, .force 24 27 (.force 15 37 (.fork 12 14 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206202001_e400000020002 : Winning 27 0x206202001 0xe400000020002 :=
  nodePacked 48 2 false
    [(0xfff0bffc79dcdffc, .fork 16 31 32),
    (0x180010000, .force 24 27 (.force 15 37 (.fork 12 14 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206203000_1002000048088 : Winning 27 0x206203000 0x1002000048088 :=
  nodePacked 11 0 false
    [(0xcceefdddf99b4555, .force 41 56 (.force 1 61 (.fork 9 5 57))),
    (0x3300020000000222, .force 27 24 (.force 38 51 (.force 4 55 (.force 59 43 (.fork 8 0 42)))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206203800_1002000448088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206203800_11002000048088,
     True.intro⟩

public theorem win_206203000_1002000048808 : Winning 27 0x206203000 0x1002000048808 :=
  nodePacked 7 0 false
    [(0xddd0fdddd9d94555, .force 17 29 (.force 1 49 (.force 41 61 (.fork 9 5 57)))),
    (0x222e020000000222, .force 27 24 (.force 29 17 (.force 31 16 (.force 19 23 (.fork 28 22 30))))),
    (0x20020000, .force 27 24 (.force 38 51 (.force 55 4 (.force 23 39 (.fork 31 16 19)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206208002_1000222040000008 : Winning 27 0x206208002 0x1000222040000008 :=
  nodePacked 22 0 false
    [(0xeffddddd999d7ff5, .fork 17 29 49),
    (0x2000020020000, .force 20 23 (.force 16 31 (.fork 28 19 24)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206208002_1000222040400000 : Winning 27 0x206208002 0x1000222040400000 :=
  nodePacked 3 0 false
    [(0xeffddddd999d7775, .force 7 11 (.fork 17 29 49)),
    (0x2000020020800, .force 0 2 (.force 10 5 (.fork 42 58 63)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20620800a_1000222040400080,
     True.intro⟩

public theorem win_206208200_222000400408 : Winning 27 0x206208200 0x222000400408 :=
  nodePacked 60 0 false
    [(0x6fef09dc09906977, .force 29 17 (.force 31 16 (.force 28 30 (.force 63 47 (.fork 12 44 46))))),
    (0x20021000, .force 27 24 (.force 51 39 (.force 31 16 (.force 63 47 (.force 59 55 (.fork 42 0 8)))))),
    (0x8000d401d00d0000, .force 27 24 (.force 17 29 (.force 1 49 (.force 13 5 (.force 12 14 (.fork 51 38 39))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1000802401003_1208020000082008,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1000802401003_1048020000082008,
     True.intro⟩

public theorem win_206208200_222000400480 : Winning 27 0x206208200 0x222000400480 :=
  nodePacked 52 0 false
    [(0xcfe5dd1dd09d0901, .force 17 29 (.force 1 49 (.force 13 5 (.force 12 14 (.force 27 24 (.fork 51 38 39)))))),
    (0x2002000020027076, .force 31 16 (.force 63 47 (.force 42 0 (.force 27 24 (.force 51 39 (.fork 59 8 55)))))),
    (0x800c001000000, .force 17 29 (.force 1 49 (.force 13 5 (.force 16 31 (.force 12 14 (.force 18 19 (.fork 3 6 48))))))),
    (0x8000000, .force 29 17 (.force 31 16 (.force 63 47 (.force 42 0 (.force 59 8 (.force 51 55 (.fork 12 38 46)))))))]
    [3, 60] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1002008004019_1800c00000b000,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1002008004019_1800800200b000,
     True.intro⟩

public theorem win_206208200_10222000400400 : Winning 27 0x206208200 0x10222000400400 :=
  nodePacked 7 0 false
    [(0x6707dd5d70167977, .force 27 24 (.force 39 51 (.force 23 55 (.fork 31 16 19)))),
    (0x98e8008089890000, .force 3 11 (.force 6 12 (.force 5 4 (.force 1 13 (.fork 17 29 49)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206208280_10222000400408,
     True.intro⟩

public theorem win_206208200_1000222000400400 : Winning 27 0x206208200 0x1000222000400400 :=
  nodePacked 3 0 false
    [(0xeeeedddd59907977, .force 16 31 (.force 18 48 (.fork 17 19 29))),
    (0x1110000a00f0000, .force 7 11 (.force 12 6 (.force 38 51 (.fork 14 13 50))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206208208_1000222000400480,
     True.intro⟩

public theorem win_206208400_2000222020000002 : Winning 27 0x206208400 0x2000222020000002 :=
  nodePacked 13 0 false
    [(0x8400040000000021, .force 12 14 (.force 27 24 (.fork 51 38 39))),
    (0x5bffd9ddd9df5bdc, .force 0 5 (.fork 42 58 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_206280001_b000000420002 : Winning 27 0x206280001 0xb000000420002 :=
  nodePacked 50 2 false
    [(0xfff0fffd7014fffc, .force 31 16 (.fork 27 23 24)),
    (0x89810000, .force 42 63 (.force 59 8 (.force 58 10 (.force 56 57 (.force 38 14 (.force 34 46 (.force 35 32 (.fork 41 11 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206280001_b000010020002 : Winning 27 0x206280001 0xb000010020002 :=
  nodePacked 50 2 false
    [(0xfff0fffd6044fffc, .force 31 16 (.fork 27 23 24)),
    (0x89910000, .force 42 63 (.force 58 10 (.force 62 54 (.force 2 22 (.force 38 14 (.fork 34 18 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206280001_e000000420002 : Winning 27 0x206280001 0xe000000420002 :=
  nodePacked 48 2 false
    [(0xfff0fffc7994fffc, .fork 16 31 32),
    (0x180010000, .force 63 42 (.force 53 58 (.fork 37 5 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206280001_e000010020002 : Winning 27 0x206280001 0xe000010020002 :=
  nodePacked 48 2 false
    [(0xfff0fffc69d4fffc, .fork 16 31 32),
    (0x180010000, .force 15 37 (.force 10 5 (.fork 42 58 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206280008_222000410080 : Winning 27 0x206280008 0x222000410080 :=
  nodePacked 52 0 false
    [(0xffe0dd95f992af77, .force 48 18 (.force 51 35 (.force 38 12 (.fork 50 14 49)))),
    (0x9004800041000, .force 17 29 (.force 27 24 (.force 23 31 (.force 1 49 (.force 0 2 (.fork 63 42 43)))))),
    (0x6000000004000, .force 51 35 (.force 48 18 (.force 24 27 (.fork 12 36 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206280008_222080400080 : Winning 27 0x206280008 0x222080400080 :=
  nodePacked 52 0 false
    [(0xffeedddd5990ff77, .force 18 48 (.fork 17 16 29)),
    (0x20030000, .force 48 18 (.force 51 35 (.force 38 12 (.fork 50 14 49)))),
    (0x1000000040000, .force 51 35 (.force 17 29 (.force 1 49 (.fork 0 2 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206280008_10222000410000 : Winning 27 0x206280008 0x10222000410000 :=
  nodePacked 7 0 false
    [(0xdfe0ddd5d990df75, .force 17 29 (.force 48 18 (.force 49 1 (.fork 51 35 50)))),
    (0x200f000820062002, .force 11 15 (.force 27 24 (.force 43 59 (.fork 23 31 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206280008_10222080400000 : Winning 27 0x206280008 0x10222080400000 :=
  nodePacked 7 0 false
    [(0xeeeedddd5990ff77, .force 18 48 (.fork 17 16 29)),
    (0x1101000020070000, .force 15 11 (.force 27 24 (.fork 51 35 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206280008_1000222000400080 : Winning 27 0x206280008 0x1000222000400080 :=
  nodePacked 52 0 false
    [(0xefefdddd30167f77, .force 27 24 (.fork 31 16 23)),
    (0x89810000, .force 51 35 (.force 48 18 (.force 50 49 (.fork 38 12 14))))]
    [15, 30] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2800601210_1208124002000000,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2800601210_248124002000000,
     True.intro⟩

public theorem win_206280008_1000222000408000 : Winning 27 0x206280008 0x1000222000408000 :=
  nodePacked 30 0 false
    [(0xefefdddd09947f77, .force 29 17 (.fork 31 16 28)),
    (0xb0030000, .force 24 27 (.force 48 18 (.force 12 36 (.fork 51 35 38))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246280008_1000222000408080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246280008_1010222000408000,
     True.intro⟩

public theorem win_206280008_1000222040400000 : Winning 27 0x206280008 0x1000222040400000 :=
  nodePacked 15 0 false
    [(0xefe7dd55b0977f77, .force 27 24 (.fork 51 35 39)),
    (0x18008809000000, .force 7 11 (.force 16 31 (.fork 17 18 29)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206288008_1000222040400080,
     True.intro⟩

public theorem win_206280008_1010222000400000 : Winning 27 0x206280008 0x1010222000400000 :=
  nodePacked 7 0 false
    [(0xefeedddd30127f77, .force 48 18 (.force 27 24 (.fork 31 16 23))),
    (0xc9850000, .force 15 11 (.force 17 29 (.force 1 49 (.force 0 2 (.fork 51 34 35)))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206280088_1010222000408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206280088_1011222000400000,
     True.intro⟩

public theorem win_206280080_10222000400008 : Winning 27 0x206280080 0x10222000400008 :=
  nodePacked 60 0 false
    [(0xefefdddd7016ff77, .force 27 24 (.fork 31 16 23)),
    (0x10000, .force 27 24 (.force 17 29 (.force 23 31 (.force 55 39 (.force 38 4 (.force 51 12 (.force 63 59 (.fork 0 34 42)))))))),
    (0x9800000, .force 16 31 (.fork 17 18 29)),
    (0x80000000, .force 17 29 (.force 24 27 (.force 16 18 (.force 28 20 (.force 12 44 (.force 38 51 (.force 48 36 (.force 4 55 (.fork 0 8 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206280080_1010222000400000 : Winning 27 0x206280080 0x1010222000400000 :=
  nodePacked 3 0 false
    [(0xefeedddd30127f77, .force 48 18 (.force 27 24 (.fork 31 16 23))),
    (0xc9850000, .force 15 11 (.force 17 29 (.force 1 49 (.force 0 2 (.fork 51 34 35)))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206280088_1010222000408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206280088_1011222000400000,
     True.intro⟩

public theorem win_206400201_1222000018000 : Winning 27 0x206400201 0x1222000018000 :=
  nodePacked 12 1 false
    [(0xefb0dd1db1be6db6, .force 38 51 (.fork 6 3 54)),
    (0x104e00c008000048, .force 30 18 (.force 8 4 (.force 42 59 (.fork 10 11 58))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206401201_1222040018000,
     True.intro⟩

public theorem win_206400201_1222000048000 : Winning 27 0x206400201 0x1222000048000 :=
  nodePacked 3 1 false
    [(0xeff6dd95a9b36db6, .force 12 6 (.force 19 28 (.fork 51 35 38))),
    (0x8004810081040, .force 2 1 (.force 42 62 (.force 8 59 (.fork 10 11 58))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206400209_1222040048000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206400209_1001222000048000,
     True.intro⟩

public theorem win_206400201_1222000088000 : Winning 27 0x206400201 0x1222000088000 :=
  nodePacked 21 1 false
    [(0x635659dd399770fe, .force 42 63 (.force 8 59 (.fork 10 11 58))),
    (0x888000000000d00, .force 17 29 (.force 42 63 (.force 2 62 (.fork 1 3 49)))),
    (0x8420840080000000, .force 17 29 (.force 1 49 (.force 3 2 (.force 12 6 (.fork 51 34 38))))),
    (0x1000000000000000, .force 30 18 (.force 42 63 (.force 8 59 (.fork 10 11 58))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206600201_1222040088000,
     True.intro⟩

public theorem win_206400201_1222040008000 : Winning 27 0x206400201 0x1222040008000 :=
  nodePacked 60 1 false
    [(0xeffed0dda0a67dfe, .force 20 40 (.force 28 19 (.fork 24 16 27))),
    (0xd0009110000, .force 28 19 (.force 12 44 (.force 6 3 (.fork 38 51 54)))),
    (0x10080000, .force 40 20 (.force 24 27 (.force 8 56 (.force 42 59 (.fork 10 11 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206400201_1222080008000 : Winning 27 0x206400201 0x1222080008000 :=
  nodePacked 42 1 false
    [(0x73fe59dd39bb70fe, .force 30 18 (.force 8 59 (.fork 10 11 58))),
    (0xc00000000000d00, .force 2 62 (.force 19 28 (.force 3 1 (.force 51 35 (.fork 12 6 38))))),
    (0x800000040000, .force 63 21 (.force 8 59 (.fork 10 11 58)))]
    [30, 63] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_200a600408_a420040004000001,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_200a600408_b400040004000001,
     True.intro⟩

public theorem win_20640c000_2002000022022 : Winning 27 0x20640c000 0x2002000022022 :=
  nodePacked 9 0 false
    [(0xffd1ff1df09d0ddd, .force 27 24 (.force 38 50 (.fork 51 12 39))),
    (0xc00c009001000, .force 18 30 (.force 41 57 (.fork 3 48 60)))]
    [21, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20640c200_2002000222022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20640c200_22002000022022,
     True.intro⟩

public theorem win_20640c000_2002000022202 : Winning 27 0x20640c000 0x2002000022202 :=
  nodePacked 5 0 false
    [(0x440804040000044d, .force 24 27 (.force 28 19 (.force 16 20 (.force 30 18 (.fork 31 21 29))))),
    (0xbbf5fbd9f9bd1990, .force 10 0 (.force 42 58 (.fork 2 6 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206410200_1000001041048 : Winning 27 0x206410200 0x1000001041048 :=
  nodePacked 36 0 false
    [(0xdddcfded5898edb5, .force 21 31 (.force 41 57 (.force 1 61 (.fork 17 29 49)))),
    (0x20000a0220002, .force 28 19 (.force 41 57 (.force 11 56 (.force 8 10 (.force 37 45 (.force 38 39 (.force 35 44 (.force 32 34 (.fork 42 47 59))))))))),
    (0x2220020000000000, .force 21 31 (.force 20 23 (.force 17 29 (.force 52 4 (.force 49 1 (.fork 37 7 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206411000_1000001040888 : Winning 27 0x206411000 0x1000001040888 :=
  nodePacked 15 0 false
    [(0xfff2ffbdf8ba0777, .force 14 13 (.fork 38 50 51)),
    (0xc004000006000, .force 31 21 (.force 63 47 (.force 29 46 (.fork 28 19 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206411000_1000001048088 : Winning 27 0x206411000 0x1000001048088 :=
  nodePacked 11 0 false
    [(0x4eec7cfd58986675, .force 21 31 (.force 41 56 (.force 1 61 (.fork 17 29 49)))),
    (0xa0128100a0220102, .force 28 19 (.force 51 38 (.force 60 44 (.force 57 54 (.fork 41 9 56))))),
    (0x1100020000000000, .force 21 31 (.force 23 20 (.force 29 17 (.force 63 46 (.force 0 42 (.force 38 51 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206411000_421000001040008 : Winning 27 0x206411000 0x421000001040008 :=
  nodePacked 63 0 false
    [(0x7bdebffd5898eff7, .force 29 46 (.fork 21 17 31)),
    (0x4000a0220000, .force 51 38 (.force 28 19 (.force 60 44 (.force 62 61 (.force 42 2 (.fork 59 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206411000_1011000010040008 : Winning 27 0x206411000 0x1011000010040008 :=
  nodePacked 56 0 false
    [(0xeecfdfd09986775, .force 41 11 (.force 21 31 (.force 1 61 (.fork 17 29 49)))),
    (0xe0020000e0228082, .force 24 27 (.force 8 40 (.force 42 59 (.force 11 41 (.fork 10 9 58))))),
    (0x20000000800, .force 24 27 (.force 8 40 (.force 0 4 (.force 21 31 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206411000_1101000010040008 : Winning 27 0x206411000 0x1101000010040008 :=
  nodePacked 52 0 false
    [(0xeeecffdd09984775, .force 21 31 (.force 37 7 (.force 49 13 (.fork 17 1 29)))),
    (0x200200002a882, .force 21 31 (.force 20 23 (.force 4 36 (.fork 38 51 55)))),
    (0xe0200000, .force 37 7 (.force 13 49 (.force 51 38 (.force 15 14 (.fork 27 24 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206411000_8001000001840008 : Winning 27 0x206411000 0x8001000001840008 :=
  nodePacked 43 0 false
    [(0x2060226007, .force 28 19 (.force 44 60 (.force 38 51 (.force 35 41 (.force 34 32 (.force 47 39 (.fork 46 42 45))))))),
    (0x7350779500100ff0, .force 21 31 (.force 17 29 (.force 38 51 (.force 49 1 (.force 13 37 (.fork 14 15 50)))))),
    (0x8000, .force 28 19 (.force 44 60 (.force 38 51 (.force 35 41 (.force 34 32 (.force 46 42 (.fork 47 39 45))))))),
    (0x806800008000000, .force 31 21 (.force 28 19 (.force 30 29 (.force 51 38 (.force 60 44 (.force 45 15 (.force 41 37 (.fork 57 9 54)))))))),
    (0x80004800000000, .force 21 31 (.force 17 29 (.force 1 49 (.force 41 61 (.force 42 40 (.force 45 37 (.force 59 8 (.force 56 11 (.fork 58 10 57)))))))))]
    [19, 28, 31, 51, 53, 58] (by decide +kernel)
    ⟨moveForcesPacked 51 38 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1004024408204_8000402000045048),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10406288000_1008000088120001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10406288000_1008000018120001,
     moveForcesPacked 19 28 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10406298000_1009000088120001),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10406288000_1048000008120001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10406288000_1208000008120001,
     True.intro⟩

public theorem win_206411000_8001080001040008 : Winning 27 0x206411000 0x8001080001040008 :=
  nodePacked 23 0 false
    [(0x7bdef7fd780aeff7, .fork 21 20 31),
    (0x80300000, .force 28 19 (.force 44 60 (.force 38 51 (.force 35 41 (.force 34 32 (.force 42 46 (.force 50 14 (.force 54 6 (.fork 58 10 62)))))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206c11000_8021080001040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206c11000_8401080001040008,
     True.intro⟩

public theorem win_206411000_8021000001040008 : Winning 27 0x206411000 0x8021000001040008 :=
  nodePacked 58 0 false
    [(0x3312f7b5f832afb7, .force 38 51 (.force 50 14 (.fork 54 6 62))),
    (0x40cc004000004040, .force 19 28 (.force 42 10 (.force 59 8 (.force 56 57 (.force 11 41 (.force 31 21 (.fork 27 23 43))))))),
    (0x800000800080000, .force 42 10 (.force 62 2 (.force 50 54 (.fork 38 14 51))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym169 (by decide +kernel) (by decide +kernel) win_2402308002_1208010000020021,
     transportedSparse sym169 (by decide +kernel) (by decide +kernel) win_2402308002_1048010000020021,
     True.intro⟩

public theorem win_206411000_8401000001040008 : Winning 27 0x206411000 0x8401000001040008 :=
  nodePacked 53 0 false
    [(0x7bdc77dd58184dd5, .force 21 31 (.force 37 5 (.force 49 13 (.fork 17 1 29)))),
    (0x2002020022222, .force 38 51 (.force 50 14 (.force 54 6 (.force 21 31 (.fork 55 4 52))))),
    (0x800080208000, .force 28 19 (.force 60 44 (.force 51 38 (.force 57 54 (.force 41 9 (.force 49 61 (.fork 37 13 45)))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6021400018_8021401000001040,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6021400018_8401401000001040,
     True.intro⟩

public theorem win_206501000_1000222040800000 : Winning 27 0x206501000 0x1000222040800000 :=
  nodePacked 15 0 false
    [(0xefffdddd20266fff, .force 24 27 (.fork 28 16 19)),
    (0x99090000, .force 14 13 (.fork 38 50 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_206610000_1004081040008 : Winning 27 0x206610000 0x1004081040008 :=
  nodePacked 12 0 false
    [(0x8000840000000005, .force 17 29 (.force 1 49 (.force 28 19 (.force 41 61 (.force 45 37 (.force 60 44 (.force 15 30 (.force 13 14 (.fork 9 5 57))))))))),
    (0xff609b14010eff2, .force 28 19 (.force 29 17 (.force 60 44 (.force 63 46 (.force 62 61 (.fork 42 0 2)))))),
    (0x4008520c08880000, .force 17 29 (.force 49 1 (.force 37 13 (.force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 10 15 (.fork 42 58 63))))))))),
    (0x1000200010000000, .force 29 17 (.force 63 46 (.force 42 0 (.force 2 62 (.force 8 59 (.force 10 58 (.force 14 6 (.force 13 15 (.force 37 49 (.force 5 53 (.fork 9 1 11))))))))))),
    (0x2000000000000000, .force 28 19 (.force 29 17 (.force 60 44 (.force 63 46 (.force 42 0 (.force 58 10 (.force 59 8 (.force 51 55 (.fork 57 54 56)))))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206611000_1004081060008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206611000_10040a1040008,
     True.intro⟩

public theorem win_206610000_11000081040008 : Winning 27 0x206610000 0x11000081040008 :=
  nodePacked 12 0 false
    [(0x8000440000000001, .force 17 29 (.force 1 49 (.force 23 20 (.force 28 19 (.force 41 61 (.force 51 38 (.force 57 9 (.fork 60 44 54)))))))),
    (0x20020002, .force 38 51 (.force 4 55 (.force 0 8 (.force 50 14 (.force 54 6 (.force 58 62 (.fork 42 10 63))))))),
    (0x888000000000004, .force 20 23 (.force 29 17 (.force 63 46 (.force 0 42 (.force 8 4 (.force 60 40 (.fork 28 19 44))))))),
    (0x6666bbbd5898eef0, .force 51 38 (.force 29 17 (.force 63 46 (.force 42 0 (.fork 59 8 55))))),
    (0x4000000100, .force 23 20 (.force 28 19 (.force 29 17 (.force 60 44 (.force 63 46 (.force 42 0 (.fork 62 2 61)))))))]
    [56, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206611000_111000081040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206611000_1011000081040008,
     True.intro⟩

public theorem win_206610000_1001000081040008 : Winning 27 0x206610000 0x1001000081040008 :=
  nodePacked 12 0 false
    [(0x20020001, .force 20 23 (.force 38 51 (.force 4 55 (.force 50 14 (.force 52 36 (.force 7 37 (.fork 6 5 54))))))),
    (0x6666bbb95898eef6, .force 51 38 (.force 29 17 (.force 63 46 (.force 59 55 (.fork 42 0 8))))),
    (0x8880440400000100, .force 17 29 (.force 38 51 (.force 49 1 (.force 13 37 (.fork 14 15 50))))),
    (0x4000000000, .force 29 17 (.force 63 46 (.force 42 0 (.force 2 62 (.force 10 58 (.force 14 6 (.force 13 15 (.force 37 49 (.fork 45 41 61))))))))),
    (0x8000000000000, .force 17 29 (.force 20 23 (.force 49 1 (.force 37 13 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206611000_1011000081040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206611000_1101000081040008,
     True.intro⟩

public theorem win_20c018008_9000d00000001 : Winning 27 0x20c018008 0x9000d00000001 :=
  nodePacked 17 1 false
    [(0xa3200002, .force 11 7 (.force 18 19 (.force 22 30 (.fork 41 56 60)))),
    (0xfff4fff050dc7ff4, .force 49 1 (.force 21 31 (.fork 25 24 29)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c038008_b000d00000001,
     True.intro⟩

public theorem win_20c028001_90000000d0008 : Winning 27 0x20c028001 0x90000000d0008 :=
  nodePacked 35 1 false
    [(0x7bf0fbe5c0c06bd6, .force 10 5 (.force 25 24 (.force 21 29 (.fork 42 58 63)))),
    (0x404000000000420, .force 49 1 (.force 25 24 (.force 13 37 (.force 12 14 (.force 8 4 (.force 21 29 (.fork 42 59 63))))))),
    (0x1033101000, .force 10 5 (.force 32 34 (.force 42 58 (.force 47 37 (.fork 63 21 31))))),
    (0x8000040000200000, .force 49 1 (.force 25 24 (.force 37 13 (.force 41 45 (.force 9 57 (.force 11 56 (.fork 10 5 8)))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_503041008_d0000000b0001,
     True.intro⟩

public theorem win_20c028008_9000d00000001 : Winning 27 0x20c028008 0x9000d00000001 :=
  nodePacked 16 1 false
    [(0xa3200002, .force 11 7 (.force 18 19 (.force 22 30 (.fork 41 56 60)))),
    (0xfff4fff050dc7ff4, .force 49 1 (.force 21 31 (.fork 25 24 29)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c038008_b000d00000001,
     True.intro⟩

public theorem win_20e208000_1040001041008 : Winning 27 0x20e208000 0x1040001041008 :=
  nodePacked 36 0 false
    [(0x8000000020020001, .force 39 51 (.force 37 38 (.force 41 45 (.force 9 57 (.force 1 61 (.fork 13 5 49)))))),
    (0x7ffef3ec00006db6, .force 29 17 (.force 31 16 (.force 19 23 (.fork 28 22 30)))),
    (0x801d0d90000, .force 17 29 (.force 49 1 (.force 37 13 (.fork 39 38 51))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120e208000_1040001041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120e208000_1040001041208,
     True.intro⟩

public theorem win_20e208000_1041001040008 : Winning 27 0x20e208000 0x1041001040008 :=
  nodePacked 12 0 false
    [(0xfff6fb2df0db6ff7, .fork 51 38 39),
    (0x800c000000000, .force 13 14 (.force 17 29 (.fork 49 1 37)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
