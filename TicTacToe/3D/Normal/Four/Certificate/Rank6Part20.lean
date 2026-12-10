module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_202640001_2002000022022 : Winning 27 0x202640001 0x2002000022022 :=
  nodePacked 9 2 false
    [(0xcddcfdddfd99ddd4, .force 41 57 (.fork 3 48 60)),
    (0x3221020000000008, .force 19 28 (.force 23 20 (.force 26 30 (.fork 31 16 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202640001_2002000022202 : Winning 27 0x202640001 0x2002000022202 :=
  nodePacked 5 2 false
    [(0xeffcfcddfd09ddd4, .force 20 23 (.force 60 40 (.fork 3 41 48))),
    (0x1001030000900008, .force 26 30 (.force 42 63 (.fork 10 15 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202681000_1011000010040008 : Winning 27 0x202681000 0x1011000010040008 :=
  nodePacked 56 0 false
    [(0x80444400000011, .force 17 29 (.force 1 49 (.force 41 61 (.force 57 9 (.force 26 11 (.force 27 24 (.fork 23 20 31))))))),
    (0x6e66bbb9cd91eee6, .force 29 17 (.force 63 46 (.force 0 42 (.force 4 8 (.fork 38 51 55))))),
    (0x8000000000000100, .force 17 29 (.force 49 1 (.force 13 37 (.force 23 20 (.force 15 14 (.force 51 38 (.fork 27 31 39))))))),
    (0x20020000, .force 23 20 (.force 31 27 (.force 38 51 (.force 4 55 (.force 0 8 (.force 63 42 (.force 15 47 (.force 5 10 (.fork 6 7 54))))))))),
    (0x8000000000000, .force 29 17 (.force 23 20 (.force 27 31 (.force 24 26 (.force 63 46 (.force 0 42 (.fork 8 4 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202681000_1101000010040008 : Winning 27 0x202681000 0x1101000010040008 :=
  nodePacked 52 0 false
    [(0xeeecffddcd914775, .force 37 7 (.force 49 13 (.fork 17 1 29))),
    (0x200202002a882, .force 20 23 (.force 4 36 (.fork 38 51 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202808300_8021080000040008 : Winning 27 0x202808300 0x8021080000040008 :=
  nodePacked 58 0 false
    [(0x73def3fdf17b70f7, .force 10 11 (.fork 42 26 59)),
    (0xc000c00, .force 59 42 (.fork 57 41 56)),
    (0x800040000000000, .force 11 10 (.force 41 57 (.force 26 56 (.force 27 24 (.force 51 39 (.force 37 45 (.force 12 38 (.fork 13 14 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202808300_8401080000040008 : Winning 27 0x202808300 0x8401080000040008 :=
  nodePacked 53 0 false
    [(0x900200000200c01, .force 57 41 (.force 49 61 (.force 1 17 (.fork 13 5 37)))),
    (0x70ded1ddfd5b70d6, .force 41 57 (.force 37 45 (.force 5 21 (.fork 10 0 11)))),
    (0x2000000020, .force 41 57 (.force 11 10 (.force 59 42 (.force 26 56 (.force 27 24 (.force 31 19 (.force 21 16 (.force 17 29 (.fork 1 49 61))))))))),
    (0x200060000000000, .force 10 11 (.force 5 0 (.force 21 37 (.force 1 13 (.fork 17 29 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_203008009_b021000001000 : Winning 27 0x203008009 0xb021000001000 :=
  nodePacked 50 1 false
    [(0x10e800004046, .force 10 5 (.force 26 27 (.force 42 58 (.force 8 59 (.fork 11 7 9))))),
    (0xfff0ed05f0ff2b90, .force 10 5 (.force 26 27 (.force 14 38 (.fork 2 1 6)))),
    (0x420, .force 2 1 (.force 18 34 (.force 26 27 (.force 38 14 (.force 22 30 (.force 54 6 (.fork 62 42 58))))))),
    (0x4000000, .force 11 7 (.force 10 5 (.force 8 9 (.force 40 56 (.force 42 59 (.force 63 21 (.force 31 47 (.force 23 43 (.force 19 27 (.force 28 22 (.fork 20 16 60))))))))))),
    (0x8000000, .force 11 7 (.force 10 5 (.force 8 9 (.force 42 59 (.force 58 26 (.force 62 54 (.fork 2 1 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_203008009_b022000001000 : Winning 27 0x203008009 0xb022000001000 :=
  nodePacked 50 1 false
    [(0x2020004000206046, .force 11 7 (.force 27 26 (.force 59 43 (.force 8 42 (.force 40 56 (.fork 10 5 9)))))),
    (0xdfd0fd9df0df0990, .force 10 5 (.force 26 27 (.force 2 1 (.fork 14 6 38)))),
    (0x620, .force 2 1 (.force 18 34 (.force 26 27 (.force 38 14 (.force 22 30 (.force 54 6 (.fork 62 42 58))))))),
    (0x4000000, .force 11 7 (.force 10 5 (.force 8 9 (.force 40 56 (.force 59 42 (.force 43 27 (.force 63 23 (.force 60 20 (.force 62 61 (.force 58 54 (.force 30 45 (.force 14 46 (.fork 2 1 6))))))))))))),
    (0x8000000, .force 11 7 (.force 10 5 (.force 8 9 (.force 42 59 (.force 58 26 (.force 62 54 (.fork 2 1 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_203008009_d021000001000 : Winning 27 0x203008009 0xd021000001000 :=
  nodePacked 49 1 false
    [(0x20006, .force 11 7 (.force 10 5 (.force 27 26 (.force 59 43 (.fork 8 9 42))))),
    (0xfff0fdedfcfd6ff0, .fork 1 2 17)]
    [] (by decide +kernel)
    True.intro

public theorem win_203008009_d022000001000 : Winning 27 0x203008009 0xd022000001000 :=
  nodePacked 49 1 false
    [(0x20006, .force 11 7 (.force 10 5 (.force 27 26 (.force 59 43 (.fork 8 9 42))))),
    (0xfff0fdddfcfd6ff0, .fork 1 2 17)]
    [] (by decide +kernel)
    True.intro

public theorem win_203009001_1222004000800 : Winning 27 0x203009001 0x1222004000800 :=
  nodePacked 56 1 false
    [(0xfefedcddf8ff66ee, .fork 8 4 40),
    (0x10000000110, .force 14 13 (.force 51 38 (.force 17 34 (.force 1 49 (.force 10 5 (.fork 2 3 6))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_203009001_1222020002000 : Winning 27 0x203009001 0x1222020002000 :=
  nodePacked 61 1 false
    [(0xdef6dd1dd0ff47fe, .force 27 26 (.fork 51 38 39)),
    (0x10800c000000800, .force 26 27 (.force 10 5 (.force 42 58 (.fork 8 4 59)))),
    (0xc000000, .force 8 4 (.force 42 59 (.force 63 21 (.force 60 62 (.fork 40 20 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_203009001_101222004000000 : Winning 27 0x203009001 0x101222004000000 :=
  nodePacked 11 1 false
    [(0xeeeeddddf8ff60ce, .force 8 4 (.fork 10 5 9)),
    (0x730, .force 3 7 (.force 1 2 (.force 17 49 (.fork 51 34 38))))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_203009801_111222004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_203009801_1101222004000000,
     True.intro⟩

public theorem win_203009001_2001222000002000 : Winning 27 0x203009001 0x2001222000002000 :=
  nodePacked 29 1 false
    [(0x5ffe99dddcdd4ffe, .force 21 17 (.fork 63 42 46)),
    (0x8000440000020000, .force 27 26 (.fork 51 38 39))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_223009001_2001222000202000,
     True.intro⟩

public theorem win_203401001_1000044048008 : Winning 27 0x203401001 0x1000044048008 :=
  nodePacked 37 1 false
    [(0xeff6ced5a8a06776, .force 28 19 (.force 60 44 (.fork 20 16 40))),
    (0x1108101b0800, .force 7 52 (.force 4 8 (.force 6 5 (.fork 38 51 54)))),
    (0x8000000000000, .force 8 4 (.force 40 56 (.force 60 20 (.fork 28 19 44)))),
    (0x1000000000000000, .force 45 41 (.force 49 13 (.force 51 38 (.fork 17 1 34))))]
    [7, 45] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2002441201_1011220200000008,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2002441201_1001220240000008,
     True.intro⟩

public theorem win_203401001_1002044040008 : Winning 27 0x203401001 0x1002044040008 :=
  nodePacked 15 1 false
    [(0xeeeeeccda8a366e6, .force 8 4 (.force 40 56 (.force 60 20 (.fork 28 19 44)))),
    (0x1110131010180910, .force 10 5 (.force 14 13 (.force 6 2 (.fork 38 51 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2040000a9_10002000740000 : Winning 27 0x2040000a9 0x10002000740000 :=
  nodePacked 23 1 false
    [(0xffefffcdfb0b7346, .fork 15 10 11),
    (0x8c00, .force 1 2 (.force 9 13 (.fork 6 4 12))),
    (0x1000000000, .force 4 6 (.fork 15 10 11))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2048000a9_10002000740010,
     True.intro⟩

public theorem win_2040000a9_10002000e40000 : Winning 27 0x2040000a9 0x10002000e40000 :=
  nodePacked 20 1 false
    [(0xffefffddfb0b7356, .fork 15 10 11),
    (0x8c00, .force 6 4 (.force 9 12 (.fork 1 2 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204000129_62000040600 : Winning 27 0x204000129 0x62000040600 :=
  nodePacked 40 1 false
    [(0xecfe68cce8ebe8c6, .force 12 4 (.force 24 56 (.force 36 48 (.force 60 20 (.fork 44 28 32))))),
    (0x1010, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 60 20 (.fork 56 24 52))))))),
    (0x1001101010100000, .force 1 2 (.force 24 56 (.force 17 49 (.force 25 27 (.force 12 4 (.fork 51 34 38)))))),
    (0x100000001000000, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 60 20 (.force 12 4 (.fork 44 28 36)))))))]
    [25, 32, 47, 57] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204880029_2002660400,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204880029_2000660480,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204880029_10002000660400,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204880029_2020660400,
     True.intro⟩

public theorem win_204000129_62002000600 : Winning 27 0x204000129 0x62002000600 :=
  nodePacked 57 1 false
    [(0x200c000c202a0006, .force 48 18 (.force 12 4 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32)))))),
    (0xddf070d0d9d1d8d0, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32)))))]
    [13, 18, 32, 40, 43, 47, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_224080029_2002002660000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_224080029_2002660400,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_224080029_2002660080,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_224080029_2002e60000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_224080029_2002760000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_224080029_10002002660000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_224080029_2002668000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_224080029_2002662000,
     True.intro⟩

public theorem win_204000129_62100000600 : Winning 27 0x204000129 0x62100000600 :=
  nodePacked 47 1 false
    [(0x400e000c000a6006, .force 4 12 (.force 6 7 (.force 18 48 (.force 22 30 (.force 38 54 (.force 21 55 (.force 23 20 (.force 31 16 (.fork 63 15 43))))))))),
    (0xbdf070d0f9b09890, .force 1 2 (.force 18 48 (.force 17 49 (.force 19 16 (.fork 51 34 35))))),
    (0x410040, .force 2 1 (.force 12 4 (.force 18 48 (.force 34 50 (.force 51 17 (.force 35 19 (.force 25 38 (.force 27 24 (.fork 39 15 43))))))))),
    (0x1000000040000, .force 4 12 (.force 7 6 (.force 15 11 (.force 31 63 (.force 21 16 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 35 19 43)))))))))]
    [25, 40, 43, 57] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2080040419_4004610060,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2080040419_4710060,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2080040419_4e10060,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2080040419_40000004610060,
     True.intro⟩

public theorem win_204000129_72000000600 : Winning 27 0x204000129 0x72000000600 :=
  nodePacked 43 1 false
    [(0x200c000c000a0006, .force 18 48 (.force 4 12 (.force 6 7 (.force 22 30 (.force 38 54 (.force 21 55 (.fork 23 20 63))))))),
    (0xddf270d0f9d1f8d0, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))),
    (0x1000000240000, .force 4 12 (.force 23 63 (.force 7 6 (.force 15 11 (.force 39 55 (.force 51 27 (.fork 35 19 47)))))))]
    [25, 32, 47, 57] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204180029_2002e60000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204180029_2000e60080,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204180029_10002000e60000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204180029_2020e60000,
     True.intro⟩

public theorem win_204000129_e2000000600 : Winning 27 0x204000129 0xe2000000600 :=
  nodePacked 40 1 false
    [(0xfcfe70ccf8fbe8c6, .force 48 18 (.force 24 56 (.fork 12 4 36))),
    (0x100001001001010, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))),
    (0x1000000040000, .force 1 2 (.force 17 49 (.force 24 56 (.force 25 27 (.force 21 29 (.force 12 4 (.fork 51 34 38)))))))]
    [25, 32, 47, 57] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204880029_2002760000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204880029_2000760080,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204880029_10002000760000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204880029_2020760000,
     True.intro⟩

public theorem win_204000129_862000000600 : Winning 27 0x204000129 0x862000000600 :=
  nodePacked 32 1 false
    [(0xfdfe70dcf9faf8d6, .fork 48 16 18),
    (0x1000000050000, .force 34 35 (.force 17 51 (.fork 1 2 49)))]
    [25, 40, 43, 57] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2040800a9_10002002660000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2040800a9_10002000e60000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2040800a9_10002000760000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2040800a9_10002020660000,
     True.intro⟩

public theorem win_204000129_200062000000600 : Winning 27 0x204000129 0x200062000000600 :=
  nodePacked 25 1 false
    [(0xfdfe70ccf0fbe8c6, .force 12 4 (.force 24 27 (.fork 48 18 36))),
    (0x1010, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))),
    (0x1001009040000, .force 1 2 (.force 12 4 (.force 17 49 (.fork 51 34 38))))]
    [32, 40, 43, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206000129_200062100000600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206000129_200072000000600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206000129_2000e2000000600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206000129_200862000000600,
     True.intro⟩

public theorem win_204001029_62000040440 : Winning 27 0x204001029 0x62000040440 :=
  nodePacked 14 1 false
    [(0x8002, .force 38 50 (.force 51 25 (.force 35 19 (.fork 34 17 32)))),
    (0x4, .force 13 15 (.force 1 9 (.force 17 49 (.force 34 51 (.force 32 35 (.force 38 50 (.force 48 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))))))))),
    (0xffff70dcfbfb0990, .force 13 15 (.fork 1 2 9)),
    (0x200, .force 13 15 (.force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 38 50 (.force 48 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))))))))),
    (0x2000, .force 4 8 (.force 38 50 (.force 21 55 (.force 16 31 (.force 25 51 (.force 17 29 (.fork 1 2 49)))))))]
    [32, 40, 43, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204005029_62100040440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204005029_72000040440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204005029_e2000040440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204005029_862000040440,
     True.intro⟩

public theorem win_204001029_62000040600 : Winning 27 0x204001029 0x62000040600 :=
  nodePacked 25 1 false
    [(0x400e004400424846, .force 8 4 (.force 24 27 (.force 36 48 (.force 40 56 (.force 60 20 (.fork 44 28 32)))))),
    (0xbff17098f9b9a090, .force 1 2 (.force 17 49 (.fork 51 34 38)))]
    [8, 32, 40, 43, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001029_62000040700,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001029_62100040600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001029_72000040600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001029_e2000040600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001029_862000040600,
     True.intro⟩

public theorem win_204001029_62100040400 : Winning 27 0x204001029 0x62100040400 :=
  nodePacked 47 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xffff70dcfbfb8990, .force 9 6 (.fork 1 2 13))]
    [6, 9, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2080041409_204610220,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2080041409_204610060,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2080041409_204710020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2080041409_204e10020,
     True.intro⟩

public theorem win_204001029_72000040400 : Winning 27 0x204001029 0x72000040400 :=
  nodePacked 43 1 false
    [(0x6006, .force 6 9 (.fork 4 7 8)),
    (0xffff70dcfbfb8990, .force 9 6 (.fork 1 2 13)),
    (0x200, .force 1 2 (.force 63 23 (.force 29 46 (.force 17 49 (.force 25 21 (.fork 51 34 38))))))]
    [6, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000841409_204700220,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000841409_204710020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000841409_284700020,
     True.intro⟩

public theorem win_204001029_e2000040400 : Winning 27 0x204001029 0xe2000040400 :=
  nodePacked 40 1 false
    [(0x6246, .force 8 4 (.force 20 60 (.force 24 56 (.force 16 28 (.fork 48 32 36))))),
    (0xffff70dcfbfb8990, .force 9 6 (.fork 1 2 13))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404001029_446101000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404001029_c46001000400,
     True.intro⟩

public theorem win_204001029_862000040400 : Winning 27 0x204001029 0x862000040400 :=
  nodePacked 32 1 false
    [(0xf7ff70dcf9fbe006, .force 4 8 (.fork 6 7 9)),
    (0x800000002000bd0, .force 34 35 (.force 17 51 (.fork 1 2 49)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304001029_872000040400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304001029_8e2000040400,
     True.intro⟩

public theorem win_204001409_1202040008200 : Winning 27 0x204001409 0x1202040008200 :=
  nodePacked 60 1 false
    [(0xc420060000402026, .force 40 20 (.force 8 4 (.force 24 56 (.force 25 27 (.force 51 38 (.force 34 17 (.fork 35 19 32))))))),
    (0x2bded9ddbbbf49d0, .force 42 58 (.force 2 1 (.fork 22 41 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204001409_1222040008000 : Winning 27 0x204001409 0x1222040008000 :=
  nodePacked 60 1 false
    [(0xeffeddddbbff60a6, .force 8 4 (.fork 9 6 11)),
    (0xb50, .force 42 58 (.force 2 1 (.force 62 22 (.fork 63 21 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204001409_1001202000008200 : Winning 27 0x204001409 0x1001202000008200 :=
  nodePacked 30 1 false
    [(0x440006, .force 42 58 (.force 63 21 (.force 46 29 (.force 38 34 (.fork 14 50 62))))),
    (0x2acedbddbbbb69f0, .force 22 18 (.force 42 58 (.fork 2 1 62))),
    (0xc420040000000000, .force 18 22 (.force 2 1 (.force 50 34 (.fork 14 6 38))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001409_1011202000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001409_1101202000008200,
     True.intro⟩

public theorem win_204001409_1001222000008000 : Winning 27 0x204001409 0x1001222000008000 :=
  nodePacked 30 1 false
    [(0xeeeeddddbbff60a6, .force 8 4 (.fork 9 6 11)),
    (0xb50, .force 2 1 (.force 22 18 (.fork 42 58 62)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001409_1011222000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001409_1101222000008000,
     True.intro⟩

public theorem win_20400800b_9020000200804 : Winning 27 0x20400800b 0x9020000200804 :=
  nodePacked 12 4 false
    [(0xfff0fdfdfbdf0190, .force 5 10 (.fork 9 6 13)),
    (0x4000000004200, .force 49 17 (.force 8 4 (.force 10 5 (.force 42 58 (.force 25 59 (.force 37 13 (.force 47 32 (.force 63 31 (.force 43 23 (.force 46 29 (.force 39 35 (.fork 38 34 36)))))))))))),
    (0x400, .force 13 14 (.force 6 9 (.force 8 4 (.force 49 17 (.force 25 37 (.force 24 27 (.force 40 56 (.force 60 20 (.force 30 45 (.force 22 18 (.fork 28 19 44)))))))))))]
    [5, 6, 13, 49] (by decide +kernel)
    ⟨moveForcesPacked 49 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_6001718000_1010000016800021),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20400900b_9020000200844,
     moveForcesPacked 49 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_6001718000_1000001016800021),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20400900b_b020000200804,
     True.intro⟩

public theorem win_20400800d_40000740002 : Winning 27 0x20400800d 0x40000740002 :=
  nodePacked 23 4 false
    [(0x808888c808080010, .force 37 48 (.force 10 5 (.force 6 14 (.force 9 12 (.force 41 45 (.fork 11 7 8)))))),
    (0x5f777135f3037760, .force 43 63 (.force 7 11 (.force 39 55 (.force 51 27 (.fork 35 19 47))))),
    (0x80, .force 37 48 (.force 10 5 (.force 6 14 (.force 9 12 (.force 41 45 (.fork 11 8 56)))))),
    (0x800, .force 5 10 (.force 48 37 (.force 32 16 (.force 35 34 (.force 19 51 (.force 31 27 (.fork 63 43 47)))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20480800d_60000740002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20480800d_2000040000740002,
     True.intro⟩

public theorem win_20400800d_40000d40002 : Winning 27 0x20400800d 0x40000d40002 :=
  nodePacked 21 4 false
    [(0xfffefbdc73027ff0, .force 16 31 (.fork 48 32 37)),
    (0x1002188090000, .force 10 5 (.force 6 14 (.force 9 12 (.fork 11 7 8))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008049_111020400000800 : Winning 27 0x204008049 0x111020400000800 :=
  nodePacked 60 1 false
    [(0x4426, .force 12 9 (.force 8 4 (.force 28 44 (.force 20 40 (.force 24 16 (.force 25 27 (.force 38 51 (.fork 22 19 54)))))))),
    (0xeeeefdf9fbff3390, .force 10 5 (.fork 2 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008049_1101020400000800 : Winning 27 0x204008049 0x1101020400000800 :=
  nodePacked 52 1 false
    [(0x4006, .force 5 10 (.force 4 7 (.fork 12 8 9))),
    (0xeeeefdf9fbff3390, .force 10 5 (.fork 2 1 14)),
    (0x420, .force 12 9 (.force 8 4 (.force 13 14 (.force 1 2 (.force 49 17 (.force 25 37 (.force 27 24 (.fork 51 38 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008089_2001440802 : Winning 27 0x204008089 0x2001440802 :=
  nodePacked 63 2 false
    [(0x7bdffbddfa9b5154, .force 10 5 (.fork 42 21 58)),
    (0x420040000202620, .force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008089_2001440804 : Winning 27 0x204008089 0x2001440804 :=
  nodePacked 42 1 false
    [(0xfbfbfbd9fabb7352, .fork 10 5 58),
    (0x20, .force 58 10 (.force 63 21 (.force 53 48 (.force 23 43 (.force 39 55 (.force 31 47 (.fork 27 19 51))))))),
    (0x400000000000400, .force 63 21 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000248809_21204020082,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000248809_2021204000082,
     True.intro⟩

public theorem win_204008089_2080440802 : Winning 27 0x204008089 0x2080440802 :=
  nodePacked 51 2 false
    [(0xfff7ffd07bb07774, .force 34 17 (.fork 35 19 32)),
    (0xd000b0000, .force 27 39 (.force 25 24 (.force 5 10 (.force 6 4 (.fork 12 9 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008209_22000001822 : Winning 27 0x204008209 0x22000001822 :=
  nodePacked 21 2 false
    [(0xfffefddc7bda65d4, .force 16 31 (.fork 48 18 32)),
    (0x80010000, .force 18 48 (.force 22 30 (.force 23 20 (.fork 63 42 43)))),
    (0x1000100040000, .force 31 16 (.fork 63 42 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008209_22000001824 : Winning 27 0x204008209 0x22000001824 :=
  nodePacked 21 1 false
    [(0xfffefddc7bda65d2, .force 16 31 (.fork 48 18 32)),
    (0x80010000, .force 18 48 (.force 22 30 (.force 23 20 (.fork 63 42 43)))),
    (0x1000100040000, .force 31 16 (.fork 63 42 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008209_22000041820 : Winning 27 0x204008209 0x22000041820 :=
  nodePacked 21 1 false
    [(0x7fff70dc7bda65d6, .force 63 42 (.fork 31 16 47)),
    (0x8d0180010000, .force 1 2 (.force 17 49 (.force 25 29 (.force 27 24 (.fork 51 34 39))))),
    (0x8000000000000000, .force 16 31 (.force 32 48 (.force 34 35 (.force 1 2 (.fork 17 49 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008209_22000201820 : Winning 27 0x204008209 0x22000201820 :=
  nodePacked 53 1 false
    [(0xa000002022004, .force 48 18 (.force 63 58 (.force 43 23 (.force 47 31 (.force 35 39 (.fork 32 16 34)))))),
    (0xffd4fd90f9d845d0, .force 1 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x10000, .force 1 2 (.force 17 49 (.force 51 34 (.force 19 35 (.force 18 48 (.force 22 30 (.force 27 39 (.fork 25 24 28)))))))),
    (0x4100000000, .force 1 2 (.force 18 48 (.force 17 49 (.force 51 34 (.fork 19 16 35))))),
    (0x400000000, .force 18 48 (.force 22 30 (.force 1 2 (.force 17 49 (.force 19 16 (.force 25 28 (.force 51 35 (.fork 27 24 39)))))))),
    (0x800000000, .force 18 48 (.force 22 30 (.force 1 2 (.force 17 49 (.force 19 16 (.force 25 28 (.force 51 34 (.fork 27 24 39)))))))),
    (0x1000000000000, .force 1 2 (.force 17 49 (.force 51 34 (.force 19 35 (.force 18 16 (.force 22 30 (.force 27 39 (.fork 25 24 28))))))))]
    [1, 18] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1002440000409_8040104440004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1002440000409_8040104440020,
     True.intro⟩

public theorem win_204008209_20022000001820 : Winning 27 0x204008209 0x20022000001820 :=
  nodePacked 21 1 false
    [(0x7fdf79dd7bde65d6, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 1 2 (.force 17 49 (.force 51 34 (.force 27 39 (.fork 25 24 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204009009_1020000022c00 : Winning 27 0x204009009 0x1020000022c00 :=
  nodePacked 63 1 false
    [(0x7ffe79fd7bdc40f6, .force 31 47 (.fork 21 16 42)),
    (0x40000000100, .force 9 6 (.force 29 46 (.force 31 47 (.force 28 30 (.force 16 21 (.force 20 24 (.fork 60 40 44))))))),
    (0x800080010200, .force 8 4 (.force 42 21 (.force 25 59 (.force 27 24 (.fork 51 38 39))))),
    (0x200000, .force 31 47 (.force 23 43 (.force 27 19 (.force 25 24 (.fork 51 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204009009_1020000024c00 : Winning 27 0x204009009 0x1020000024c00 :=
  nodePacked 63 1 false
    [(0x2000000000200006, .force 6 9 (.force 8 4 (.force 31 47 (.force 23 43 (.force 27 19 (.force 25 24 (.fork 51 38 39))))))),
    (0x5ffe79fd7bdc20f0, .force 2 1 (.force 31 47 (.fork 21 16 42))),
    (0x100, .force 9 6 (.force 2 1 (.force 31 47 (.fork 21 16 42)))),
    (0x800080010200, .force 8 4 (.force 42 21 (.force 25 59 (.force 27 24 (.fork 51 38 39))))),
    (0x40000000000, .force 43 23 (.force 47 31 (.force 46 29 (.force 44 45 (.force 35 39 (.force 32 34 (.force 40 36 (.fork 60 20 28))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204009009_1024000020c00 : Winning 27 0x204009009 0x1024000020c00 :=
  nodePacked 60 1 false
    [(0x6000c00020006246, .force 8 4 (.force 40 20 (.force 24 56 (.force 25 27 (.force 30 45 (.force 22 18 (.fork 28 19 44))))))),
    (0xffe0dbd8bdd00b0, .force 44 28 (.force 13 14 (.force 45 30 (.force 29 61 (.fork 46 47 63))))),
    (0x8000000010200100, .force 9 6 (.force 14 13 (.force 30 45 (.force 62 46 (.force 22 18 (.fork 2 1 42)))))),
    (0x200040000000, .force 9 6 (.force 8 4 (.force 40 20 (.force 24 56 (.force 27 25 (.force 51 39 (.force 35 19 (.force 32 34 (.fork 44 28 36)))))))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_22802601000_8000004100802208,
     True.intro⟩

public theorem win_204009009_9020000000c02 : Winning 27 0x204009009 0x9020000000c02 :=
  nodePacked 21 2 false
    [(0x7ff079fd7bde62e4, .force 8 4 (.force 31 16 (.fork 63 42 47))),
    (0x110, .force 9 6 (.force 31 16 (.fork 63 42 47))),
    (0x8000840080010000, .force 4 8 (.force 9 6 (.force 14 13 (.fork 38 50 55))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204209009_b020000000c02,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204209009_d020000000c02,
     True.intro⟩

public theorem win_204009009_9020000004c00 : Winning 27 0x204009009 0x9020000004c00 :=
  nodePacked 60 1 false
    [(0x4ff009b50bde02a2, .force 8 4 (.force 28 44 (.force 30 45 (.force 31 29 (.force 21 16 (.fork 63 42 47)))))),
    (0xa000040000200004, .force 6 9 (.force 8 4 (.force 40 20 (.force 24 56 (.force 25 27 (.force 28 44 (.force 30 45 (.fork 22 18 19)))))))),
    (0xd048b0012110, .force 9 6 (.force 2 1 (.force 30 45 (.force 20 40 (.force 22 18 (.force 42 62 (.fork 21 23 63))))))),
    (0x200040000040, .force 2 1 (.force 28 44 (.force 20 40 (.force 16 24 (.force 21 31 (.force 42 63 (.fork 22 23 62)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_22802601000_44420002208,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_22802601000_444020002208,
     True.intro⟩

public theorem win_204009009_b020000000c00 : Winning 27 0x204009009 0xb020000000c00 :=
  nodePacked 50 1 false
    [(0xfff0fdbdfbff01b6, .force 9 6 (.fork 14 13 38)),
    (0x4000000240, .force 8 4 (.force 2 1 (.force 18 34 (.force 22 30 (.force 42 62 (.force 25 59 (.force 19 28 (.force 16 17 (.fork 21 31 63))))))))),
    (0x6000, .force 2 1 (.force 18 34 (.force 22 30 (.force 62 42 (.force 54 58 (.fork 6 9 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204009009_d020000000c00 : Winning 27 0x204009009 0xd020000000c00 :=
  nodePacked 49 1 false
    [(0x20202, .force 8 4 (.force 13 14 (.force 25 37 (.force 24 27 (.force 40 56 (.force 60 20 (.force 30 45 (.force 22 18 (.fork 28 19 44))))))))),
    (0x4, .force 17 1 (.force 8 4 (.force 6 9 (.force 13 14 (.force 25 37 (.force 21 29 (.fork 42 59 63))))))),
    (0xfff0fdfdfbfd60f0, .fork 1 2 17),
    (0x100, .force 9 6 (.fork 1 2 17))]
    [] (by decide +kernel)
    True.intro

public theorem win_204009041_1004000044018 : Winning 27 0x204009041 0x1004000044018 :=
  nodePacked 21 1 false
    [(0x7ffe3bb97bda2fa6, .force 63 42 (.fork 31 16 47)),
    (0xc40480010000, .force 5 10 (.force 37 53 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204209041_8001004000044018,
     True.intro⟩

public theorem win_204009041_1004000044028 : Winning 27 0x204009041 0x1004000044028 :=
  nodePacked 60 1 false
    [(0xaede9c0dbacb2686, .force 40 20 (.force 45 30 (.force 41 37 (.force 56 11 (.fork 8 4 24))))),
    (0x412001b001100910, .force 28 44 (.force 30 45 (.force 31 29 (.force 21 16 (.fork 63 42 47))))),
    (0x200000, .force 4 8 (.force 44 28 (.force 40 20 (.force 32 36 (.force 45 30 (.force 37 41 (.fork 47 42 46))))))),
    (0x620040000000, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.force 27 25 (.force 51 39 (.force 34 17 (.fork 32 35 36))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204009041_1004000044408 : Winning 27 0x204009041 0x1004000044408 :=
  nodePacked 41 1 false
    [(0xaefe9c0dbaeb22a6, .force 45 37 (.force 60 30 (.force 40 20 (.force 56 11 (.fork 8 4 24))))),
    (0x910, .force 45 37 (.force 60 30 (.force 44 28 (.force 40 20 (.force 46 47 (.force 42 43 (.fork 63 21 29))))))),
    (0x5100419041100000, .force 4 8 (.force 5 7 (.force 37 45 (.force 21 53 (.force 31 16 (.fork 63 42 47)))))),
    (0x202000000000, .force 8 4 (.force 56 11 (.force 24 40 (.force 25 27 (.force 57 9 (.fork 59 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204009101_8001000000042018 : Winning 27 0x204009101 0x8001000000042018 :=
  nodePacked 25 1 false
    [(0x7bd6f73df07b4ee6, .force 27 24 (.fork 51 38 39)),
    (0x800c009000000, .force 10 5 (.fork 42 58 59))]
    [23, 43, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206009101_8001000000842018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206009101_8001080000042018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206009101_8021000000042018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206009101_8401000000042018,
     True.intro⟩

public theorem win_204009101_8001000000840018 : Winning 27 0x204009101 0x8001000000840018 :=
  nodePacked 43 1 false
    [(0x1110070000000ee2, .force 14 13 (.force 38 50 (.force 51 25 (.force 34 17 (.force 35 32 (.fork 39 27 47)))))),
    (0x6acef0fdfb7b4004, .force 10 5 (.force 11 9 (.force 41 56 (.fork 42 40 58))))]
    [13, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000849011_8001080200004108,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000849011_8401080200000108,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000849011_8021080200000108,
     True.intro⟩

public theorem win_204009101_8001080000040018 : Winning 27 0x204009101 0x8001080000040018 :=
  nodePacked 23 1 false
    [(0x1000662, .force 14 13 (.force 38 50 (.force 51 25 (.force 34 17 (.force 32 35 (.force 42 46 (.force 37 47 (.fork 39 27 36)))))))),
    (0xe80cc0a024004, .force 10 5 (.force 11 9 (.force 41 56 (.force 45 37 (.force 60 30 (.force 20 40 (.force 21 22 (.force 16 31 (.fork 28 24 44))))))))),
    (0x7bd07731f0790880, .force 5 10 (.force 13 14 (.force 1 9 (.force 17 49 (.force 51 34 (.force 27 39 (.fork 25 24 38)))))))]
    [13, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204809101_8001080000042018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204809101_8021080000040018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204809101_8401080000040018,
     True.intro⟩

public theorem win_204009101_8021000000040018 : Winning 27 0x204009101 0x8021000000040018 :=
  nodePacked 58 1 false
    [(0x7bdef3fdfb7b6ac6, .fork 10 5 42),
    (0x40000000420, .force 14 13 (.force 38 50 (.force 51 25 (.force 39 27 (.force 37 36 (.force 41 45 (.force 35 44 (.fork 34 17 32))))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_2802205020_124124004000000,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_2802205020_24124004000800,
     True.intro⟩

public theorem win_204009101_8401000000040018 : Winning 27 0x204009101 0x8401000000040018 :=
  nodePacked 53 1 false
    [(0x2, .force 5 10 (.force 37 21 (.force 41 45 (.force 56 11 (.force 24 40 (.force 25 27 (.force 9 57 (.fork 13 14 49)))))))),
    (0x2000000020044, .force 5 10 (.force 37 21 (.force 41 45 (.force 56 11 (.force 24 40 (.force 25 27 (.force 9 57 (.fork 13 1 14)))))))),
    (0x620, .force 14 13 (.force 38 50 (.force 51 25 (.force 39 27 (.force 37 36 (.force 41 45 (.force 35 44 (.fork 34 17 32)))))))),
    (0x7bdcf7ddf9500880, .force 13 14 (.force 5 10 (.force 1 9 (.force 49 17 (.fork 37 21 25))))),
    (0x2002000, .force 5 10 (.force 37 21 (.force 45 41 (.force 60 30 (.force 40 20 (.force 44 28 (.force 47 46 (.fork 32 36 42)))))))),
    (0x4000, .force 5 10 (.force 37 21 (.force 41 45 (.force 56 11 (.force 24 40 (.force 25 27 (.force 9 57 (.fork 13 1 49)))))))),
    (0x2000290000, .force 13 14 (.force 5 10 (.force 1 9 (.force 17 49 (.force 51 34 (.force 27 39 (.fork 25 24 38)))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1002000704800_104024804800000,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1002000704800_104124004800000,
     True.intro⟩

public theorem win_204009201_1020000440028 : Winning 27 0x204009201 0x1020000440028 :=
  nodePacked 60 1 false
    [(0x2ffe0db50bbb0dd6, .force 28 44 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))),
    (0xc000f048f0006000, .force 40 20 (.force 8 4 (.force 24 56 (.force 25 27 (.force 10 11 (.fork 42 58 59))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
