module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_28048_8800400000001 : Winning 29 0x28048 0x8800400000001 :=
  nodePacked 37 1 false
    [(0x202000002007202, .force 48 26 (.force 7 11 (.force 33 18 (.force 22 52 (.fork 41 45 60))))),
    (0xfdf47dd9f9f90db4, .force 12 9 (.force 13 14 (.force 49 25 (.force 33 1 (.fork 48 18 26))))),
    (0x1020204040000, .force 7 11 (.force 4 5 (.force 22 52 (.force 38 54 (.force 39 36 (.fork 55 21 23))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_9000400000001 : Winning 29 0x28048 0x9000400000001 :=
  nodePacked 22 1 false
    [(0xff00ff0afe0c6706, .force 7 11 (.force 4 5 (.force 52 37 (.force 20 36 (.force 21 23 (.fork 38 54 55)))))),
    (0xd0007000b008b0, .force 12 9 (.force 13 14 (.force 60 41 (.force 45 30 (.force 44 28 (.force 46 47 (.fork 29 61 63))))))),
    (0x20008001001000, .force 7 11 (.force 4 5 (.force 38 54 (.force 21 55 (.force 52 37 (.fork 20 23 36))))))]
    [16, 32, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241021_9000200080008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241021_9000a00000008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241021_d000200000008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241021_b000200000008,
     True.intro⟩

public theorem win_28048_a000400000001 : Winning 29 0x28048 0xa000400000001 :=
  nodePacked 22 1 false
    [(0xeee0dddbbbb97736, .force 60 41 (.force 7 11 (.force 30 45 (.force 37 52 (.fork 26 18 48))))),
    (0x110002004040880, .force 60 41 (.force 12 9 (.force 28 44 (.force 25 19 (.force 29 21 (.fork 30 31 45)))))),
    (0x220040000000, .force 7 11 (.force 4 5 (.force 37 52 (.force 38 54 (.force 39 36 (.fork 55 21 23)))))),
    (0x1000000000000000, .force 7 11 (.force 5 4 (.force 12 9 (.force 37 52 (.force 48 26 (.force 36 24 (.fork 38 39 54)))))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241021_d000200000008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241021_7000200000008,
     True.intro⟩

public theorem win_28048_c000400000001 : Winning 29 0x28048 0xc000400000001 :=
  nodePacked 22 1 false
    [(0xeee0dddbbbb97732, .force 7 11 (.force 37 52 (.force 60 41 (.force 30 45 (.fork 26 18 48))))),
    (0x110002004000880, .force 12 9 (.force 60 41 (.force 28 44 (.force 25 19 (.force 29 21 (.fork 30 31 45)))))),
    (0x1000220040000000, .force 7 11 (.force 5 4 (.force 12 9 (.force 13 14 (.force 37 52 (.force 21 53 (.fork 25 29 49)))))))]
    [2, 18, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241021_300020000000a,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241021_3000200020008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241021_b000200000008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241021_7000200000008,
     True.intro⟩

public theorem win_28048_18000400000001 : Winning 29 0x28048 0x18000400000001 :=
  nodePacked 48 1 false
    [(0x6000002007206, .force 18 33 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60))))),
    (0xffe0ffd9f9f90db0, .force 12 9 (.force 13 14 (.force 33 18 (.force 49 1 (.fork 37 25 26))))),
    (0x200040000, .force 37 26 (.force 12 9 (.force 13 14 (.force 25 49 (.force 21 29 (.force 5 53 (.fork 7 4 11))))))),
    (0x2004000000, .force 7 11 (.force 33 18 (.force 1 49 (.force 9 12 (.fork 5 4 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_28000400000001 : Winning 29 0x28048 0x28000400000001 :=
  nodePacked 48 1 false
    [(0x6000200043206, .force 7 11 (.force 4 5 (.force 37 26 (.force 22 52 (.force 38 54 (.force 55 21 (.fork 39 23 36))))))),
    (0xffd0ffd9f9f90db0, .force 12 9 (.force 13 14 (.force 33 18 (.force 49 1 (.fork 37 25 26))))),
    (0x2006004000, .force 7 11 (.force 5 4 (.force 33 18 (.force 1 49 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_48000400000001 : Winning 29 0x28048 0x48000400000001 :=
  nodePacked 60 1 false
    [(0xeea6ddd9bbbd7736, .force 11 7 (.force 41 22 (.force 26 56 (.force 45 30 (.fork 37 33 48))))),
    (0x111022204400880, .force 12 9 (.force 28 44 (.force 14 13 (.force 10 2 (.force 30 45 (.force 29 31 (.fork 46 62 63))))))),
    (0x200040000000, .force 9 12 (.force 41 22 (.force 25 57 (.force 21 29 (.force 1 61 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_88000400000001 : Winning 29 0x28048 0x88000400000001 :=
  nodePacked 63 1 false
    [(0x7000700000007222, .force 31 47 (.force 23 43 (.force 19 27 (.force 16 18 (.force 21 26 (.force 25 29 (.fork 22 20 28))))))),
    (0xf770ffb1ffd0d94, .force 47 31 (.force 12 9 (.force 14 13 (.force 46 29 (.force 30 62 (.fork 45 44 60)))))),
    (0x20000000, .force 23 43 (.force 11 7 (.force 31 47 (.force 19 27 (.force 18 16 (.force 48 33 (.force 26 37 (.force 22 30 (.fork 41 56 60))))))))),
    (0x8000c0000000, .force 7 11 (.force 23 43 (.force 5 4 (.force 12 9 (.force 29 46 (.force 21 25 (.force 22 20 (.fork 37 52 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_108000400000001 : Winning 29 0x28048 0x108000400000001 :=
  nodePacked 60 1 false
    [(0xeee2ddd9bbb97732, .force 30 45 (.force 22 41 (.force 26 18 (.force 7 11 (.fork 37 48 52))))),
    (0x15022204440884, .force 12 9 (.force 28 44 (.force 14 13 (.force 30 45 (.force 29 31 (.fork 46 62 63)))))),
    (0x200040000000, .force 22 41 (.force 12 9 (.force 28 44 (.force 25 19 (.force 13 14 (.force 37 49 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_208000400000001 : Winning 29 0x28048 0x208000400000001 :=
  nodePacked 22 1 false
    [(0xece6dddbb9b97536, .force 60 41 (.force 7 11 (.force 30 45 (.force 37 52 (.fork 26 18 48))))),
    (0x10000000000880, .force 38 54 (.force 60 41 (.force 30 45 (.force 26 18 (.force 14 50 (.force 2 10 (.fork 12 9 13))))))),
    (0x42000200, .force 7 11 (.force 37 52 (.force 48 26 (.force 33 18 (.fork 41 45 60))))),
    (0x101220004040000, .force 7 11 (.force 5 4 (.force 37 52 (.force 21 53 (.force 12 9 (.force 25 29 (.fork 13 14 49))))))),
    (0x2000000000, .force 12 9 (.force 14 13 (.force 2 10 (.force 62 42 (.force 30 46 (.force 38 54 (.fork 60 41 45))))))),
    (0x1000000000000000, .force 54 38 (.force 7 11 (.force 5 4 (.force 12 9 (.force 13 14 (.force 37 52 (.force 21 53 (.fork 25 29 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_408000400000001 : Winning 29 0x28048 0x408000400000001 :=
  nodePacked 21 1 false
    [(0xfbd5ffdbdddd0006, .force 7 11 (.force 5 4 (.force 12 9 (.force 13 14 (.force 25 29 (.fork 37 49 53)))))),
    (0x20000008b0, .force 12 9 (.force 13 14 (.force 29 25 (.force 45 61 (.force 63 46 (.force 31 47 (.fork 30 28 60))))))),
    (0x22000022007700, .force 7 11 (.force 4 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_808000400000001 : Winning 29 0x28048 0x808000400000001 :=
  nodePacked 63 1 false
    [(0x6000400020007202, .force 23 43 (.force 11 7 (.force 31 47 (.force 19 27 (.force 18 16 (.force 48 33 (.force 26 37 (.force 22 30 (.fork 41 56 60))))))))),
    (0x7f70ffb1ffd0d94, .force 12 9 (.force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60)))))),
    (0x80000020, .force 12 9 (.force 13 14 (.force 29 46 (.force 21 25 (.force 61 45 (.force 41 1 (.fork 60 22 62))))))),
    (0x1000200040000000, .force 7 11 (.force 43 23 (.force 5 4 (.force 12 9 (.force 29 46 (.force 21 25 (.force 37 53 (.force 26 48 (.fork 31 16 47))))))))),
    (0x900000000000, .force 12 9 (.force 14 13 (.force 2 10 (.force 46 29 (.force 62 30 (.force 22 42 (.fork 60 41 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_2008000400000001 : Winning 29 0x28048 0x2008000400000001 :=
  nodePacked 48 1 false
    [(0x6000200043206, .force 7 11 (.force 4 5 (.force 37 26 (.force 22 52 (.force 38 54 (.force 39 36 (.fork 55 21 23))))))),
    (0xdff0fdd9f9d90db0, .force 12 9 (.force 13 14 (.force 33 18 (.force 49 1 (.fork 37 25 26))))),
    (0x22006204000, .force 7 11 (.force 5 4 (.force 33 18 (.force 1 49 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_4008000400000001 : Winning 29 0x28048 0x4008000400000001 :=
  nodePacked 48 1 false
    [(0x6000000003336, .force 18 33 (.force 26 37 (.force 11 7 (.force 41 56 (.fork 22 30 60))))),
    (0x200040880, .force 12 9 (.force 36 24 (.force 13 14 (.force 37 26 (.force 38 39 (.force 25 49 (.force 22 54 (.force 28 19 (.fork 60 41 44))))))))),
    (0xbff0fff9fff94400, .force 7 11 (.force 5 4 (.force 33 18 (.force 1 49 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8008000400000001 : Winning 29 0x28048 0x8008000400000001 :=
  nodePacked 38 1 false
    [(0x6507fb8bff0d7706, .force 7 11 (.force 4 5 (.force 22 54 (.force 52 37 (.force 20 36 (.fork 21 23 55)))))),
    (0x300010009008b0, .force 12 9 (.force 22 54 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 14 13 50)))))),
    (0x1040000000400000, .force 7 11 (.force 12 9 (.force 14 13 (.force 26 50 (.force 48 37 (.force 24 36 (.force 25 27 (.force 21 29 (.fork 4 5 55))))))))),
    (0x200002000000000, .force 12 9 (.force 14 13 (.force 26 50 (.force 11 7 (.force 41 56 (.fork 22 54 60))))))]
    [21, 42, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_200501001_1002000048008,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_200501001_1000004048008,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_200501001_1000000048088,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_200501001_1000000048808,
     True.intro⟩

public theorem win_28081_22200008 : Winning 29 0x28081 0x22200008 :=
  nodePacked 37 1 false
    [(0xff07ff0bd58d7b06, .force 5 10 (.force 6 4 (.force 22 52 (.force 38 54 (.force 51 34 (.fork 39 27 36)))))),
    (0xe0009000000470, .force 51 34 (.force 48 26 (.force 49 50 (.force 33 1 (.force 52 22 (.force 60 56 (.fork 45 30 41))))))),
    (0x10000008500000, .force 10 5 (.force 34 51 (.force 26 48 (.force 42 58 (.force 32 47 (.force 38 46 (.force 36 39 (.force 44 40 (.fork 35 33 41))))))))),
    (0x8004400000000, .force 5 10 (.force 48 26 (.force 16 32 (.force 52 22 (.force 60 56 (.force 20 40 (.fork 4 6 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28081_22200800 : Winning 29 0x28081 0x22200800 :=
  nodePacked 3 1 false
    [(0x2002202000007676, .force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63))))),
    (0xdffddfdfdddd0100, .force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28208_22200040 : Winning 29 0x28208 0x22200040 :=
  nodePacked 0 1 false
    [(0xffffffffdddd7006, .force 11 7 (.fork 10 5 8)),
    (0xdb0, .force 2 1 (.force 34 51 (.force 18 50 (.force 16 19 (.fork 48 32 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28208_22200080 : Winning 29 0x28208 0x22200080 :=
  nodePacked 0 1 false
    [(0xffdfffdfdddd6006, .force 10 5 (.force 8 11 (.fork 12 4 6))),
    (0x20002000001d70, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28208_8000400000003 : Winning 29 0x28208 0x8000400000003 :=
  nodePacked 25 2 false
    [(0xecf6ddd0b9b97574, .force 41 57 (.force 60 22 (.force 45 30 (.force 37 33 (.force 11 7 (.fork 26 48 56)))))),
    (0x1101000944440880, .force 57 41 (.force 12 6 (.force 13 14 (.force 49 37 (.force 61 53 (.fork 29 21 45)))))),
    (0x200222200000000, .force 12 6 (.force 11 7 (.force 8 10 (.force 59 42 (.force 43 27 (.force 63 23 (.fork 29 21 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28208_8000400000005 : Winning 29 0x28208 0x8000400000005 :=
  nodePacked 41 1 false
    [(0xeee2fdd0bbb97572, .force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))),
    (0x111002b44400880, .force 25 57 (.force 21 29 (.force 1 61 (.force 13 5 (.fork 12 6 14))))),
    (0x1000000000000000, .force 11 7 (.force 8 10 (.force 56 26 (.force 40 24 (.force 42 43 (.fork 25 57 59))))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_341001_1000700000008,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_341001_1000b00000008,
     True.intro⟩

public theorem win_28208_8000400000021 : Winning 29 0x28208 0x8000400000021 :=
  nodePacked 25 1 false
    [(0xe0b7f1fbf0fd7006, .force 11 7 (.force 8 10 (.force 41 57 (.force 26 56 (.force 27 24 (.fork 59 42 43)))))),
    (0xd400c0009000dd0, .force 21 29 (.force 41 57 (.force 60 22 (.force 1 61 (.force 45 30 (.fork 33 37 49)))))),
    (0x1200020004000000, .force 12 6 (.force 29 21 (.force 63 46 (.force 23 43 (.force 31 47 (.force 19 27 (.fork 28 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28208_8000400000041 : Winning 29 0x28208 0x8000400000041 :=
  nodePacked 25 1 false
    [(0x3042202b20002002, .force 11 7 (.force 8 10 (.force 59 42 (.force 27 43 (.force 26 24 (.fork 41 56 57)))))),
    (0xcdb5ddd0dddd5d94, .force 21 29 (.force 41 57 (.force 1 61 (.force 49 33 (.fork 13 5 37))))),
    (0x200020, .force 41 57 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 48 (.fork 11 7 56)))))),
    (0x200020000000000, .force 11 7 (.force 8 10 (.force 59 42 (.force 43 27 (.force 29 21 (.force 63 23 (.force 31 47 (.force 30 28 (.force 46 12 (.force 60 45 (.fork 62 14 61)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28208_8000400000081 : Winning 29 0x28208 0x8000400000081 :=
  nodePacked 48 1 false
    [(0x6000000007076, .force 26 37 (.force 18 33 (.force 19 16 (.force 22 30 (.force 25 28 (.fork 41 57 60)))))),
    (0xfff0fff9fff90d00, .force 33 18 (.force 1 49 (.force 13 5 (.fork 12 6 14)))),
    (0x200040000, .force 37 26 (.force 12 6 (.force 13 14 (.force 25 49 (.force 21 29 (.fork 5 1 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28208_8000400000401 : Winning 29 0x28208 0x8000400000401 :=
  nodePacked 48 1 false
    [(0x6000200047066, .force 11 7 (.force 26 37 (.force 41 56 (.force 25 57 (.force 21 29 (.force 31 16 (.force 63 47 (.force 23 43 (.fork 22 20 60))))))))),
    (0xfff0fff9fff90990, .force 33 18 (.force 1 49 (.force 13 5 (.fork 12 6 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28208_8000400001001 : Winning 29 0x28208 0x8000400001001 :=
  nodePacked 41 1 false
    [(0xeee6dd99b9bd6466, .force 60 22 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48))))),
    (0x111204044400880, .force 25 57 (.force 21 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x1000002200000000, .force 11 7 (.force 8 10 (.force 56 26 (.force 40 24 (.force 42 43 (.fork 25 57 59))))))]
    [4, 8, 25] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_341001_1101000200000008,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_341001_1011000200000008,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_341001_1001000200400008,
     True.intro⟩

public theorem win_28208_8000400002001 : Winning 29 0x28208 0x8000400002001 :=
  nodePacked 41 1 false
    [(0xeee6ddd9bbbd5576, .force 60 22 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48))))),
    (0x111002204000880, .force 12 6 (.force 25 57 (.force 60 22 (.force 28 44 (.force 30 45 (.fork 29 21 31)))))),
    (0x200040400000, .force 11 7 (.force 25 57 (.force 26 56 (.force 27 24 (.force 8 10 (.fork 59 42 43)))))),
    (0x1000000000000000, .force 11 7 (.force 10 8 (.force 26 56 (.force 48 37 (.force 12 6 (.force 24 36 (.fork 25 27 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28208_8000400004001 : Winning 29 0x28208 0x8000400004001 :=
  nodePacked 25 1 false
    [(0x2022002220202022, .force 11 7 (.force 8 10 (.force 41 57 (.force 26 56 (.force 27 24 (.fork 59 42 43)))))),
    (0xcd95fdd9dddd1dd4, .force 21 29 (.force 41 57 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x1240020000000000, .force 12 6 (.force 11 7 (.force 29 21 (.force 63 46 (.force 43 23 (.force 59 27 (.fork 8 10 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28208_8000600000001 : Winning 29 0x28208 0x8000600000001 :=
  nodePacked 41 1 false
    [(0xe0b7f0f0d0dd7076, .force 11 7 (.force 25 57 (.force 21 29 (.force 26 56 (.force 27 24 (.force 59 43 (.fork 8 10 42))))))),
    (0xf0009000f200d80, .force 12 6 (.force 14 13 (.force 60 22 (.force 28 44 (.force 30 45 (.force 46 62 (.fork 29 31 63))))))),
    (0x1040040020000000, .force 12 6 (.force 14 13 (.force 11 7 (.force 26 56 (.force 48 37 (.force 24 36 (.fork 25 27 57)))))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_341001_3000200020008,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_341001_100020002000a,
     True.intro⟩

public theorem win_28208_8002400000001 : Winning 29 0x28208 0x8002400000001 :=
  nodePacked 63 1 false
    [(0x2db70edb0fed0db6, .force 47 31 (.force 12 6 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0x400020105040, .force 11 7 (.force 23 43 (.force 31 47 (.force 19 27 (.force 16 18 (.force 26 21 (.force 41 56 (.force 25 57 (.fork 22 28 60))))))))),
    (0x5240b100d0002000, .force 11 7 (.force 43 23 (.force 8 10 (.force 12 6 (.force 29 46 (.force 25 21 (.fork 59 27 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28208_a000400000001 : Winning 29 0x28208 0xa000400000001 :=
  nodePacked 41 1 false
    [(0xeee0ddd9bbbd7576, .force 60 22 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48))))),
    (0x110202244400880, .force 25 57 (.force 21 29 (.force 12 6 (.force 13 14 (.fork 1 5 61))))),
    (0x1000000000000000, .force 12 6 (.force 13 14 (.force 1 5 (.force 21 61 (.fork 25 29 57)))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_341001_9000200080008,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_341001_1000a00080008,
     True.intro⟩

public theorem win_29001_1020000200002 : Winning 29 0x29001 0x1020000200002 :=
  nodePacked 61 2 false
    [(0x100000004000fdc, .force 13 14 (.force 51 34 (.force 45 29 (.force 60 30 (.force 57 54 (.force 49 53 (.fork 25 37 38))))))),
    (0x20, .force 13 14 (.force 51 34 (.force 25 38 (.force 45 29 (.force 60 30 (.force 57 54 (.fork 49 37 53))))))),
    (0x20002000002000, .force 5 10 (.force 4 8 (.force 7 6 (.force 51 34 (.force 39 27 (.force 55 23 (.force 63 59 (.force 29 46 (.force 31 47 (.force 28 30 (.fork 60 44 62))))))))))),
    (0x4000, .force 10 5 (.force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 42 58 (.fork 8 4 59))))))),
    (0xde5efd9ffbdd0000, .force 8 4 (.force 10 5 (.force 9 11 (.force 14 13 (.fork 6 2 3))))),
    (0x4000000000, .force 13 14 (.force 5 10 (.force 4 8 (.force 51 34 (.force 45 29 (.force 60 30 (.force 20 40 (.force 52 36 (.force 54 57 (.force 55 53 (.fork 63 59 62))))))))))),
    (0x80000000000000, .force 10 5 (.force 51 34 (.force 8 4 (.force 38 25 (.force 9 11 (.force 14 13 (.fork 6 2 3)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_1020000200020 : Winning 29 0x29001 0x1020000200020 :=
  nodePacked 37 1 false
    [(0xdff6fd0bf5dd6fdc, .force 51 34 (.force 39 27 (.fork 38 25 36))),
    (0x2000000, .force 4 8 (.force 13 14 (.force 51 34 (.force 39 27 (.force 36 38 (.force 20 52 (.force 60 40 (.force 45 30 (.force 44 28 (.force 46 47 (.fork 29 61 63))))))))))),
    (0x9008000000, .force 13 14 (.force 25 49 (.fork 51 34 38))),
    (0x8004400000000, .force 4 8 (.force 13 14 (.force 49 25 (.force 1 33 (.force 3 2 (.force 7 11 (.force 52 22 (.force 20 36 (.force 60 40 (.force 45 30 (.force 29 61 (.force 46 63 (.fork 44 28 47)))))))))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202009008_8020000200202,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202009008_2008020000200200,
     True.intro⟩

public theorem win_29001_1020002000020 : Winning 29 0x29001 0x1020002000020 :=
  nodePacked 9 1 false
    [(0xeefefdfdf9b90082, .force 6 3 (.force 8 4 (.force 10 11 (.fork 14 2 13)))),
    (0x1000000200046514, .force 3 6 (.force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63))))))),
    (0x100000004400008, .force 51 34 (.force 27 39 (.force 8 4 (.force 11 10 (.force 59 43 (.force 63 55 (.force 46 29 (.force 47 31 (.force 45 44 (.force 14 13 (.fork 30 60 62)))))))))))]
    [6, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29201_1020002000060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29201_1020002000820,
     True.intro⟩

public theorem win_29001_1020002000040 : Winning 29 0x29001 0x1020002000040 :=
  nodePacked 63 1 false
    [(0x8044400200002, .force 31 47 (.force 29 46 (.force 30 28 (.force 13 14 (.fork 45 60 61))))),
    (0x5df6b9bbdddd6dbc, .force 42 21 (.force 46 29 (.fork 34 38 51))),
    (0x2000400020000000, .force 51 34 (.force 39 27 (.force 47 31 (.force 43 35 (.force 55 59 (.fork 23 3 7))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600800_8040010080008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600800_8040810000008,
     True.intro⟩

public theorem win_29001_1020002000200 : Winning 29 0x29001 0x1020002000200 :=
  nodePacked 57 1 false
    [(0xe420c00000206002, .force 51 34 (.force 60 54 (.force 28 44 (.force 20 40 (.force 16 24 (.force 27 39 (.force 19 18 (.force 31 23 (.fork 30 29 45))))))))),
    (0x9960dfb8ddd0dfc, .force 13 14 (.force 51 34 (.force 60 54 (.force 45 30 (.force 29 61 (.force 46 63 (.fork 44 28 47))))))),
    (0x100070000000, .force 51 34 (.force 39 27 (.force 4 8 (.force 60 54 (.force 20 40 (.force 36 52 (.force 38 37 (.force 55 21 (.force 7 23 (.fork 5 6 10)))))))))),
    (0x200000000000, .force 51 34 (.force 60 54 (.force 13 14 (.force 28 44 (.force 20 40 (.force 16 24 (.force 27 39 (.force 19 18 (.force 31 23 (.force 29 30 (.fork 63 46 47)))))))))))]
    [34, 51, 54, 60] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_102600004_4001004000010001,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_102600004_1044000010001,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_102600004_1804000010001,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_102600004_1006000010001,
     True.intro⟩

public theorem win_29001_1020002004000 : Winning 29 0x29001 0x1020002004000 :=
  nodePacked 9 1 false
    [(0xfffefdfffdfd20ce, .force 8 4 (.fork 10 5 11)),
    (0x910, .force 5 10 (.force 1 13 (.fork 3 2 6))),
    (0x420, .force 3 6 (.force 2 1 (.force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_1020400000010 : Winning 29 0x29001 0x1020400000010 :=
  nodePacked 21 1 false
    [(0x7dfeb9fbdddd6dee, .force 29 25 (.fork 63 42 46)),
    (0x200000002000200, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62)))))),
    (0x8000440020000000, .force 5 10 (.force 13 14 (.force 1 9 (.force 49 33 (.fork 37 25 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_1020400000100 : Winning 29 0x29001 0x1020400000100 :=
  nodePacked 63 1 false
    [(0x7ffeb9bbdddd6efe, .force 29 46 (.fork 21 25 42)),
    (0x44002200000, .force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))),
    (0x400020000000, .force 13 14 (.force 5 10 (.force 42 21 (.force 47 31 (.force 37 32 (.force 49 25 (.fork 1 9 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_1024000000010 : Winning 29 0x29001 0x1024000000010 :=
  nodePacked 21 1 false
    [(0x7dfea9b7dddd6dee, .force 29 25 (.fork 63 42 46)),
    (0x8200440000000200, .force 5 10 (.force 13 14 (.force 25 29 (.fork 37 49 53)))),
    (0x22000000, .force 14 13 (.force 63 42 (.force 31 47 (.force 16 26 (.force 19 18 (.force 27 23 (.fork 51 34 39)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229001_1024800000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229001_1124000000010,
     True.intro⟩

public theorem win_29001_1024000000020 : Winning 29 0x29001 0x1024000000020 :=
  nodePacked 63 1 false
    [(0x7ffea9b3dddd6fde, .force 29 46 (.fork 21 25 42)),
    (0x40402200000, .force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))),
    (0x20000000, .force 31 47 (.force 21 42 (.force 16 26 (.force 19 18 (.force 27 23 (.fork 51 34 39)))))),
    (0x400000000000, .force 31 47 (.force 21 42 (.force 34 51 (.force 29 25 (.force 30 28 (.force 13 14 (.fork 45 60 61)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600800_1208040080000000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600800_1048040080000000,
     True.intro⟩

public theorem win_29001_1024000000100 : Winning 29 0x29001 0x1024000000100 :=
  nodePacked 60 1 false
    [(0x4bde0dbf0ffd0efe, .force 44 28 (.force 45 30 (.force 46 47 (.force 29 63 (.fork 13 14 61))))),
    (0x2000, .force 45 30 (.force 40 20 (.force 44 28 (.force 32 36 (.force 51 34 (.force 47 46 (.force 42 37 (.force 39 27 (.fork 63 21 31))))))))),
    (0x4000, .force 51 34 (.force 5 10 (.force 57 54 (.force 45 30 (.force 44 28 (.force 46 47 (.force 29 63 (.force 21 25 (.force 53 37 (.fork 61 13 49)))))))))),
    (0x420800090000000, .force 13 14 (.force 45 30 (.force 29 61 (.force 21 25 (.fork 63 42 46))))),
    (0xa000600060000000, .force 13 14 (.force 5 10 (.force 40 20 (.force 44 28 (.force 32 36 (.force 34 51 (.force 33 35 (.fork 1 9 49))))))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002600004_8000000024101000,
     True.intro⟩

public theorem win_29001_1024000000200 : Winning 29 0x29001 0x1024000000200 :=
  nodePacked 25 1 false
    [(0x77fee9b7dddd6cee, .force 8 4 (.force 21 29 (.fork 42 59 63))),
    (0x8800040000000110, .force 13 14 (.force 21 29 (.force 37 49 (.fork 5 10 53)))),
    (0x20200000, .force 51 34 (.force 27 39 (.force 26 24 (.force 13 14 (.force 10 5 (.force 42 58 (.fork 8 4 59)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_508009_1124000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_508009_1024800000040,
     True.intro⟩

public theorem win_29001_1024000000400 : Winning 29 0x29001 0x1024000000400 :=
  nodePacked 63 1 false
    [(0x7ffea9b3dddd6bfe, .force 29 46 (.fork 21 25 42)),
    (0x40402200000, .force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))),
    (0x400020000000, .force 4 8 (.force 51 34 (.force 42 21 (.force 55 59 (.force 39 27 (.force 7 23 (.force 6 5 (.fork 3 9 11))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600800_1208040000010000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600800_1048040000010000,
     True.intro⟩

public theorem win_29001_1024000002000 : Winning 29 0x29001 0x1024000002000 :=
  nodePacked 21 1 false
    [(0x7ffea0b3dddd4ffe, .force 63 42 (.fork 29 25 46)),
    (0x8000090022000000, .force 4 8 (.force 5 10 (.force 7 6 (.force 11 3 (.force 51 34 (.force 39 27 (.force 23 55 (.force 22 20 (.fork 37 52 53))))))))),
    (0x440400000000, .force 4 8 (.force 5 10 (.force 7 6 (.force 25 29 (.force 37 53 (.force 22 52 (.force 20 23 (.force 28 19 (.fork 60 40 44)))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229001_1024800002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229001_1124000002000,
     True.intro⟩

public theorem win_29001_1024000004000 : Winning 29 0x29001 0x1024000004000 :=
  nodePacked 60 1 false
    [(0x10000000b92, .force 51 34 (.force 5 10 (.force 57 54 (.force 45 30 (.force 44 28 (.force 46 47 (.force 29 63 (.force 21 25 (.force 53 37 (.fork 61 13 49)))))))))),
    (0xe0322003f19d000c, .force 51 34 (.force 8 4 (.force 27 39 (.force 10 5 (.force 11 9 (.force 59 43 (.force 57 54 (.force 58 56 (.fork 42 25 26))))))))),
    (0x2460, .force 51 34 (.force 20 40 (.force 30 45 (.force 4 8 (.force 52 36 (.force 54 57 (.force 55 53 (.force 63 59 (.force 31 47 (.fork 29 28 46)))))))))),
    (0xfc0cc0008600000, .force 5 10 (.force 4 8 (.force 40 20 (.force 44 28 (.force 32 36 (.force 6 7 (.force 9 3 (.force 1 13 (.force 33 49 (.fork 34 35 51)))))))))),
    (0x2002000000, .force 51 34 (.force 39 27 (.force 5 10 (.force 4 8 (.force 6 7 (.force 45 30 (.force 44 28 (.force 46 47 (.force 29 63 (.force 13 61 (.fork 9 1 3))))))))))),
    (0x8009c00000000, .force 44 28 (.force 45 30 (.force 5 10 (.force 8 4 (.force 46 47 (.force 29 63 (.force 13 61 (.force 1 9 (.force 49 33 (.fork 25 21 37))))))))))]
    [26, 44, 50] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002600004_8001004020001000,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002600004_8020000024001000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002600004_8001404020000000,
     True.intro⟩

public theorem win_29001_1024800000000 : Winning 29 0x29001 0x1024800000000 :=
  nodePacked 44 1 false
    [(0x80000000200f7e, .force 60 28 (.force 45 30 (.force 46 47 (.force 13 14 (.fork 29 61 63))))),
    (0xff7eedb7ffdd0080, .force 8 4 (.force 14 13 (.force 10 5 (.force 6 2 (.fork 9 3 11))))),
    (0x2000, .force 4 8 (.force 5 10 (.force 7 6 (.force 51 34 (.force 39 27 (.force 55 23 (.force 63 59 (.force 46 29 (.fork 47 31 45))))))))),
    (0x4000, .force 4 8 (.force 5 10 (.force 6 7 (.force 9 3 (.force 13 1 (.force 60 28 (.force 45 30 (.force 46 47 (.fork 29 61 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_1124000000000 : Winning 29 0x29001 0x1124000000000 :=
  nodePacked 35 1 false
    [(0x6666, .force 4 8 (.force 51 34 (.force 3 19 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55))))))),
    (0x80000000200918, .force 34 51 (.force 33 32 (.force 5 10 (.force 13 14 (.fork 1 9 49))))),
    (0xff7eedb7ffdd0080, .force 14 13 (.force 10 5 (.force 6 2 (.force 8 4 (.fork 9 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_9020000000010 : Winning 29 0x29001 0x9020000000010 :=
  nodePacked 60 1 false
    [(0x4ff00dff0ffd0fee, .force 44 28 (.force 13 14 (.force 45 30 (.force 46 47 (.fork 29 61 63))))),
    (0x2000600060006000, .force 28 44 (.force 20 40 (.force 16 24 (.force 19 18 (.force 22 25 (.force 21 23 (.force 26 31 (.force 10 5 (.fork 42 58 63))))))))),
    (0x8000900090000000, .force 13 14 (.force 5 10 (.force 1 9 (.force 49 33 (.force 25 37 (.force 45 30 (.fork 29 21 61)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002600004_40004801400,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002600004_1444000800000,
     True.intro⟩

public theorem win_29001_9020000000020 : Winning 29 0x29001 0x9020000000020 :=
  nodePacked 63 1 false
    [(0x7ff0b9ffdddd6fde, .force 29 46 (.fork 21 25 42)),
    (0x40002200000, .force 31 47 (.force 29 46 (.force 30 28 (.force 13 14 (.fork 45 60 61))))),
    (0x400020000000, .force 31 47 (.force 21 42 (.force 26 16 (.force 4 8 (.force 38 55 (.fork 14 13 50))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600800_80e0080000000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600800_8070080000000,
     True.intro⟩

public theorem win_29001_9020000000040 : Winning 29 0x29001 0x9020000000040 :=
  nodePacked 63 1 false
    [(0x7ff0b9ffdddd6fbe, .force 29 46 (.fork 21 25 42)),
    (0x40002200000, .force 31 47 (.force 29 46 (.force 30 28 (.force 13 14 (.fork 45 60 61))))),
    (0x400020000000, .force 31 47 (.force 21 42 (.force 26 16 (.force 14 13 (.force 4 8 (.fork 38 50 55))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600800_80e0010000000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600800_8070010000000,
     True.intro⟩

public theorem win_29001_9020000000100 : Winning 29 0x29001 0x9020000000100 :=
  nodePacked 63 1 false
    [(0x7ff0b9ffdddd6efe, .force 29 46 (.fork 21 25 42)),
    (0x40002200000, .force 14 13 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60))))),
    (0x20000000, .force 10 5 (.force 14 13 (.force 2 6 (.force 42 21 (.force 62 22 (.force 30 46 (.fork 60 45 61))))))),
    (0x400000000000, .force 21 42 (.force 5 10 (.force 37 53 (.force 25 29 (.fork 13 14 49)))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600800_80e0000040000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600800_8070000040000,
     True.intro⟩

public theorem win_29001_9020000000200 : Winning 29 0x29001 0x9020000000200 :=
  nodePacked 25 1 false
    [(0x77f0f9ffdddd6cee, .force 8 4 (.force 21 29 (.fork 42 59 63))),
    (0x8800040000000010, .force 5 10 (.force 13 14 (.force 21 29 (.fork 37 49 53)))),
    (0x100, .force 13 14 (.force 29 21 (.force 63 46 (.force 31 47 (.force 30 28 (.fork 45 60 61)))))),
    (0x20000000, .force 8 4 (.force 13 14 (.force 42 59 (.force 63 21 (.force 47 31 (.fork 37 32 49))))))]
    [21, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_508009_1001004000200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_508009_1011004000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_508009_1101004000000040,
     True.intro⟩

public theorem win_29001_9020000000400 : Winning 29 0x29001 0x9020000000400 :=
  nodePacked 63 1 false
    [(0x7ff0b9ffdddd6bfe, .force 29 46 (.fork 21 25 42)),
    (0x40002200000, .force 14 13 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60))))),
    (0x400020000000, .force 8 4 (.force 42 21 (.force 25 59 (.force 47 31 (.force 37 32 (.fork 13 14 49))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600800_80e0000010000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600800_8070000010000,
     True.intro⟩

public theorem win_29001_9020000002000 : Winning 29 0x29001 0x9020000002000 :=
  nodePacked 25 1 false
    [(0x7770f9ffdddd4eee, .force 8 4 (.force 42 59 (.fork 21 29 63))),
    (0x880000000000110, .force 21 29 (.force 63 42 (.force 31 47 (.force 16 26 (.force 19 18 (.force 22 28 (.fork 23 20 27))))))),
    (0x20200000, .force 8 4 (.force 10 5 (.force 9 11 (.force 6 3 (.force 2 14 (.force 42 59 (.force 22 62 (.force 19 28 (.force 18 16 (.fork 26 30 58)))))))))),
    (0x8000040000000000, .force 4 8 (.force 5 10 (.force 7 6 (.force 11 3 (.force 21 29 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_508009_1011004000000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_508009_1101004000000080,
     True.intro⟩

public theorem win_29001_9020000004000 : Winning 29 0x29001 0x9020000004000 :=
  nodePacked 60 1 false
    [(0x2000600060000002, .force 28 44 (.force 20 40 (.force 16 24 (.force 19 18 (.force 22 25 (.force 21 23 (.force 26 31 (.force 10 5 (.fork 42 58 63))))))))),
    (0xcff0008400002ffc, .force 28 44 (.force 20 40 (.force 24 16 (.force 30 45 (.force 29 31 (.force 25 21 (.force 26 27 (.fork 22 18 19)))))))),
    (0x99719dd10000, .force 5 10 (.force 45 30 (.force 4 8 (.force 6 7 (.force 9 3 (.force 13 1 (.force 29 61 (.force 21 25 (.fork 63 42 46))))))))),
    (0x40a020c0000, .force 5 10 (.force 4 8 (.force 6 7 (.force 45 30 (.force 44 28 (.force 46 47 (.force 29 63 (.force 13 61 (.fork 9 1 3))))))))),
    (0x200000, .force 5 10 (.force 4 8 (.force 6 7 (.force 9 3 (.force 45 30 (.force 44 28 (.force 46 47 (.force 29 63 (.fork 13 1 61)))))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002600004_1044420000000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002600004_1444020000000,
     True.intro⟩

public theorem win_29001_b020000000000 : Winning 29 0x29001 0xb020000000000 :=
  nodePacked 50 1 false
    [(0x2ea, .force 14 13 (.force 4 8 (.force 38 26 (.force 21 55 (.force 63 42 (.fork 29 25 46)))))),
    (0xfff0fdfffffd0004, .force 4 8 (.force 5 10 (.force 6 7 (.force 13 14 (.fork 9 1 3))))),
    (0x10, .force 14 13 (.force 26 38 (.force 10 5 (.force 6 2 (.force 9 3 (.force 8 11 (.force 42 58 (.force 25 59 (.fork 21 29 63))))))))),
    (0x900, .force 14 13 (.force 26 38 (.force 10 5 (.force 2 6 (.force 18 34 (.force 22 30 (.fork 42 58 62))))))),
    (0x2000, .force 10 5 (.force 8 4 (.force 9 11 (.force 6 3 (.force 14 2 (.force 26 38 (.force 42 58 (.force 25 59 (.fork 21 29 63)))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206402000_8000222000080000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206402000_8000222000040000,
     True.intro⟩

public theorem win_29001_d020000000000 : Winning 29 0x29001 0xd020000000000 :=
  nodePacked 49 1 false
    [(0x4062a, .force 13 14 (.force 25 37 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0xfff0ddddfff909d4, .force 5 10 (.force 1 33 (.fork 13 9 14))),
    (0x6000, .force 5 10 (.force 4 8 (.force 6 7 (.force 1 33 (.fork 3 2 9))))),
    (0x202200000000, .force 5 10 (.force 4 8 (.force 6 7 (.force 13 14 (.fork 9 1 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_201020002000000 : Winning 29 0x29001 0x201020002000000 :=
  nodePacked 9 1 false
    [(0x6422, .force 3 6 (.force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))),
    (0xfdfefdfffdfd09dc, .force 5 10 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_2001020000200000 : Winning 29 0x29001 0x2001020000200000 :=
  nodePacked 1 2 false
    [(0xdffefdffffdd09dc, .force 5 10 (.fork 13 9 14)),
    (0x6620, .force 3 2 (.force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91001_12400002 : Winning 29 0x91001 0x12400002 :=
  nodePacked 15 2 false
    [(0x84, .force 4 8 (.force 5 10 (.force 48 32 (.force 37 26 (.force 21 53 (.force 38 55 (.fork 36 24 39))))))),
    (0x1000020000006f78, .force 17 18 (.force 48 32 (.force 51 34 (.force 27 39 (.force 31 23 (.force 63 47 (.fork 21 26 42))))))),
    (0xeffffdffedb60000, .force 8 4 (.force 10 5 (.force 9 11 (.force 6 3 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91001_12400004 : Winning 29 0x91001 0x12400004 :=
  nodePacked 42 1 false
    [(0x7777bbbbed90eeea, .force 4 8 (.force 21 63 (.force 38 55 (.force 34 46 (.fork 17 18 51))))),
    (0x888404400060110, .force 48 32 (.force 21 63 (.force 26 31 (.force 10 58 (.fork 15 5 37))))),
    (0x8000000000200000, .force 8 4 (.force 32 48 (.force 17 18 (.force 34 51 (.force 38 46 (.force 37 47 (.force 36 39 (.force 44 40 (.fork 35 33 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91001_12400008 : Winning 29 0x91001 0x12400008 :=
  nodePacked 21 1 false
    [(0x6777b1bbed10eee6, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 17 18 51))))),
    (0x888484400860110, .force 26 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x40000000000, .force 26 31 (.force 48 32 (.force 36 24 (.force 37 15 (.force 5 53 (.force 38 39 (.fork 4 8 55))))))),
    (0x8000000000000000, .force 4 8 (.force 17 18 (.force 26 31 (.force 38 55 (.force 14 50 (.force 15 13 (.fork 48 32 37)))))))]
    [41, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_291001_20012400008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_291001_1000000012400008,
     True.intro⟩

public theorem win_91001_12400010 : Winning 29 0x91001 0x12400010 :=
  nodePacked 3 1 false
    [(0xfffefffcedb0efe6, .force 48 32 (.fork 18 17 33)),
    (0x20000, .force 2 1 (.force 6 9 (.force 14 10 (.force 48 32 (.force 33 18 (.force 51 35 (.force 50 49 (.force 26 38 (.fork 15 13 37))))))))),
    (0x40000, .force 2 1 (.force 6 9 (.force 14 10 (.force 48 32 (.force 24 36 (.force 51 35 (.force 50 49 (.force 26 38 (.fork 15 13 37))))))))),
    (0x1000300000000, .force 51 35 (.fork 17 18 34))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
