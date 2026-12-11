module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_201809_8000820000008002 : Winning 28 0x201809 0x8000820000008002 :=
  nodePacked 31 2 false
    [(0x7fff7dff7fdf60a4, .force 9 6 (.fork 8 4 10)),
    (0x750, .force 16 26 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.fork 51 34 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201809_80080200000000a0 : Winning 28 0x201809 0x80080200000000a0 :=
  nodePacked 20 1 false
    [(0x24000c002802242, .force 4 8 (.force 36 52 (.force 48 24 (.force 32 16 (.fork 40 44 60))))),
    (0x7537fd3ffd0fc404, .force 4 8 (.force 6 9 (.force 22 23 (.fork 38 54 55)))),
    (0x110, .force 6 9 (.force 22 23 (.force 60 40 (.force 28 44 (.force 25 19 (.force 29 17 (.force 31 30 (.fork 16 24 26)))))))),
    (0x400000, .force 4 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_225009_b000004000002020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_225009_d000004000002020,
     True.intro⟩

public theorem win_201811_8000000000008188 : Winning 28 0x201811 0x8000000000008188 :=
  nodePacked 23 1 false
    [(0x6eee6ece6e0e6666, .force 20 22 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))),
    (0x101113111010000, .force 22 20 (.force 38 55 (.force 6 54 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.force 14 10 (.fork 50 18 26))))))))),
    (0x1010000000000000, .force 22 20 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 54 6 (.force 62 2 (.force 50 58 (.force 48 49 (.force 16 32 (.fork 26 14 31)))))))))))]
    [20, 22, 31, 47] (by decide +kernel)
    ⟨moveForcesPacked 38 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 51 25 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 34 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 46 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_100440700d002_c40300800200d)))),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_508188_1000000000201811,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_508188_1000000010001811,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_508188_1000100000001811,
     True.intro⟩

public theorem win_201821_2000000708 : Winning 28 0x201821 0x2000000708 :=
  nodePacked 25 1 false
    [(0xfff7ff9bdddde0d6, .force 17 29 (.fork 51 34 38)),
    (0x20020000, .force 63 42 (.force 51 38 (.force 59 55 (.force 27 43 (.force 26 24 (.force 31 16 (.fork 15 39 47))))))),
    (0x8004400000000, .force 29 17 (.fork 63 42 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_201821_40000000708 : Winning 28 0x201821 0x40000000708 :=
  nodePacked 25 1 false
    [(0xfbf7fbbbd9dde0d6, .force 17 29 (.fork 51 34 38)),
    (0x4420020000, .force 37 53 (.force 13 49 (.force 15 14 (.force 26 48 (.force 24 27 (.force 16 31 (.force 28 20 (.force 19 22 (.force 41 56 (.force 60 44 (.fork 45 30 33))))))))))),
    (0x8000000000000, .force 29 17 (.force 37 53 (.force 13 49 (.force 15 14 (.force 63 46 (.force 31 47 (.fork 26 16 48)))))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602049_20002008222,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602049_200020000008222,
     True.intro⟩

public theorem win_201821_20000000000708 : Winning 28 0x201821 0x20000000000708 :=
  nodePacked 25 1 false
    [(0x7fdfbbffdddde0d6, .force 29 17 (.fork 63 42 46)),
    (0x20020000, .force 63 42 (.force 51 38 (.force 59 55 (.force 27 43 (.force 26 24 (.force 31 16 (.fork 15 39 47))))))),
    (0x8000440000000000, .force 17 29 (.fork 51 34 38))]
    [] (by decide +kernel)
    True.intro

public theorem win_201821_400000000000708 : Winning 28 0x201821 0x400000000000708 :=
  nodePacked 26 1 false
    [(0xfbdeffde7bde60d6, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x21002180018000, .force 63 42 (.force 29 46 (.force 25 17 (.force 27 24 (.force 59 43 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201821_8000000000000708 : Winning 28 0x201821 0x8000000000000708 :=
  nodePacked 4 1 false
    [(0x7f0ff70fff0fa002, .force 7 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53))))),
    (0x5040c4, .force 37 53 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 32 47 (.force 48 16 (.fork 36 24 39)))))))),
    (0x40001000000000, .force 7 6 (.force 37 53 (.force 22 52 (.force 55 38 (.fork 23 20 39))))),
    (0x2000000000, .force 6 7 (.force 38 55 (.force 22 54 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.force 50 18 (.force 14 26 (.force 13 15 (.force 48 49 (.force 16 32 (.force 24 36 (.fork 20 23 28)))))))))))))),
    (0x80008000000000, .force 7 6 (.force 37 53 (.force 52 22 (.force 36 20 (.force 48 24 (.force 16 32 (.fork 26 15 31))))))),
    (0x10000000000000, .force 6 7 (.force 37 53 (.force 38 55 (.force 54 22 (.force 39 36 (.force 51 25 (.force 15 27 (.force 14 13 (.fork 26 48 50)))))))))]
    [23, 38, 43, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201831_8000000000800708,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201831_8000004000000708,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201831_8000080000000708,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201831_8020000000000708,
     True.intro⟩

public theorem win_201a08_22002000060 : Winning 28 0x201a08 0x22002000060 :=
  nodePacked 0 1 false
    [(0xfffdddddfddfc006, .fork 8 4 10),
    (0x10, .force 7 15 (.force 1 2 (.force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))))),
    (0x480, .force 4 8 (.force 55 38 (.force 63 42 (.force 59 51 (.fork 43 23 27))))),
    (0x100, .force 2 1 (.force 7 15 (.force 42 63 (.force 22 62 (.force 23 20 (.force 55 39 (.force 38 4 (.force 34 46 (.force 18 50 (.force 51 17 (.force 19 35 (.force 31 27 (.fork 26 16 30)))))))))))))]
    [13, 33, 45, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201a09_22002002060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201a09_22202000060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201a09_222002000060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201a09_2022002000060,
     True.intro⟩

public theorem win_20800b_7000000014 : Winning 28 0x20800b 0x7000000014 :=
  nodePacked 39 5 false
    [(0x7f6ff30fff4f7760, .force 7 11 (.force 23 55 (.fork 63 42 43))),
    (0x80000000800880, .force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))),
    (0x80000c0000000000, .force 7 11 (.force 23 55 (.force 41 61 (.fork 22 20 60))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202001109_222020002010,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202001109_2000222000002010,
     True.intro⟩

public theorem win_20800b_e000000014 : Winning 28 0x20800b 0xe000000014 :=
  nodePacked 36 5 false
    [(0xffff10fff0f7fe0, .force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))),
    (0x3000020000d00000, .force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.force 48 32 (.force 33 18 (.force 24 12 (.force 17 49 (.fork 25 27 29))))))))),
    (0xc0000c0000000000, .force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 32 48 (.force 40 44 (.fork 60 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800b_24800000014 : Winning 28 0x20800b 0x24800000014 :=
  nodePacked 44 5 false
    [(0x460, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0x8000000180010080, .force 5 10 (.force 13 9 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))),
    (0x7bdee9967bde7b00, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x421000004000000, .force 11 7 (.force 63 42 (.force 47 31 (.force 46 45 (.force 12 29 (.force 9 6 (.fork 5 10 13))))))),
    (0x2000000000, .force 10 5 (.force 7 11 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 33 18 (.force 17 49 (.force 25 29 (.force 27 24 (.fork 51 34 39))))))))))),
    (0x40000000000, .force 5 10 (.force 13 9 (.force 11 7 (.force 37 53 (.force 25 49 (.force 17 29 (.force 26 48 (.force 27 24 (.fork 51 34 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800b_124000000014 : Winning 28 0x20800b 0x124000000014 :=
  nodePacked 35 5 false
    [(0x3fff21337f1f7fe0, .force 63 42 (.force 43 23 (.fork 47 31 39))),
    (0xc000c88080c00000, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 33 18 34))))),
    (0x40400000000, .force 51 19 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800b_8080008000804 : Winning 28 0x20800b 0x8080008000804 :=
  nodePacked 59 4 false
    [(0x8000040007003010, .force 5 10 (.force 41 61 (.force 37 53 (.force 45 33 (.fork 60 22 30))))),
    (0x4760, .force 41 61 (.force 22 60 (.force 63 42 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37))))))),
    (0x77f7f3fff0df0080, .force 42 63 (.force 8 25 (.force 12 4 (.force 13 14 (.fork 9 5 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800b_8088800000004 : Winning 28 0x20800b 0x8088800000004 :=
  nodePacked 47 4 false
    [(0x7ff773777fdf7ff0, .fork 63 31 42),
    (0x8000040080000000, .force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800b_8880800000004 : Winning 28 0x20800b 0x8880800000004 :=
  nodePacked 39 4 false
    [(0x800000008003770, .force 41 61 (.force 22 60 (.force 23 20 (.fork 7 11 55)))),
    (0x880, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0xf7f77777f7df4000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800b_8888000000004 : Winning 28 0x20800b 0x8888000000004 :=
  nodePacked 35 4 false
    [(0x800000008003770, .force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))),
    (0x880, .force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0xf7f77777f7df4000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800b_8000000008880004 : Winning 28 0x20800b 0x8000000008880004 :=
  nodePacked 31 4 false
    [(0x7bdeffdf73563b90, .force 5 10 (.force 37 53 (.fork 26 16 48))),
    (0x421002000004460, .force 11 7 (.force 41 61 (.fork 26 16 56))),
    (0x4010000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800b_8000000080880004 : Winning 28 0x20800b 0x8000000080880004 :=
  nodePacked 27 4 false
    [(0x3ff0, .force 39 51 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 36 38 44))))))))),
    (0x7fffffff77574000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800b_8000000088080004 : Winning 28 0x20800b 0x8000000088080004 :=
  nodePacked 23 4 false
    [(0x4ffffdff77077ff0, .force 22 20 (.fork 41 60 61)),
    (0x3000020000500000, .force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800b_8000008000800084 : Winning 28 0x20800b 0x8000008000800084 :=
  nodePacked 55 4 false
    [(0x5000007350, .force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53))))),
    (0x20, .force 4 38 (.force 41 61 (.force 60 22 (.force 20 40 (.force 12 8 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x2000000400, .force 38 4 (.force 41 61 (.force 35 44 (.force 51 19 (.force 25 12 (.fork 17 29 34)))))),
    (0x7f7fff0fff5f0800, .force 4 38 (.force 5 10 (.force 12 8 (.fork 9 6 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800b_8088000000800004 : Winning 28 0x20800b 0x8088000000800004 :=
  nodePacked 59 4 false
    [(0x7e70, .force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26)))))))),
    (0x7777ffffff5f0100, .force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_20e208000_222021002000,
     True.intro⟩

public theorem win_20800b_8088000008000004 : Winning 28 0x20800b 0x8088000008000004 :=
  nodePacked 59 4 false
    [(0x7ef0, .force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26)))))))),
    (0x7777fffff7df0100, .force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800b_8088008000000004 : Winning 28 0x20800b 0x8088008000000004 :=
  nodePacked 59 4 false
    [(0x3b50, .force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53))))),
    (0x420, .force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 48 (.fork 11 7 56)))))),
    (0x7777ff7fffdf4000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_20e208000_2000222021000000,
     True.intro⟩

public theorem win_20800b_8808000000800004 : Winning 28 0x20800b 0x8808000000800004 :=
  nodePacked 55 4 false
    [(0x40020036f0, .force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 40 20 (.force 42 43 (.force 32 47 (.fork 48 16 26)))))))),
    (0x7777ffbffd5f4900, .force 4 38 (.force 5 10 (.force 6 7 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800b_8808000008000004 : Winning 28 0x20800b 0x8808000008000004 :=
  nodePacked 55 4 false
    [(0x84000007770, .force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))),
    (0x7777f7bff7df0080, .force 5 10 (.force 13 9 (.force 4 38 (.fork 12 8 14))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_202e00008_222020102000,
     True.intro⟩

public theorem win_20800b_8808008000000004 : Winning 28 0x20800b 0x8808008000000004 :=
  nodePacked 55 4 false
    [(0x4000004770, .force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))),
    (0x80008000880, .force 5 10 (.force 9 13 (.force 4 38 (.fork 12 6 8)))),
    (0x7777f73ff7df3000, .force 7 11 (.force 5 10 (.fork 4 6 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800d_4000400052 : Winning 28 0x20800d 0x4000400052 :=
  nodePacked 54 5 false
    [(0x421002104010420, .force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))),
    (0x7b9e7b9efb9e7b80, .force 5 10 (.force 42 63 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x8000840000000000, .force 7 11 (.force 5 10 (.force 53 37 (.force 55 52 (.force 39 23 (.force 51 27 (.force 19 35 (.force 34 17 (.force 50 18 (.force 57 60 (.fork 49 48 61)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800d_24002001002 : Winning 28 0x20800d 0x24002001002 :=
  nodePacked 51 4 false
    [(0xfdf2fdb0ed906df0, .force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))),
    (0x50007104f0000, .force 7 11 (.force 39 27 (.force 23 55 (.fork 63 42 43))))]
    [9, 35, 57] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2002621000_80010000a4008000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2002621000_8021000024008000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2002621000_8001800024008000,
     True.intro⟩

public theorem win_20800d_24800000082 : Winning 28 0x20800d 0x24800000082 :=
  nodePacked 44 4 false
    [(0x7bde69977bde7b50, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x802004000420, .force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 28 12 (.force 25 19 (.force 29 17 (.fork 30 31 45)))))))),
    (0x421000000010000, .force 10 5 (.force 6 14 (.force 63 42 (.force 47 31 (.force 46 45 (.fork 12 9 29)))))),
    (0x8000000080000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 40 36 (.force 20 60 (.force 22 23 (.fork 42 47 62))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100409808_862000004080,
     True.intro⟩

public theorem win_20800d_24800001002 : Winning 28 0x20800d 0x24800001002 :=
  nodePacked 44 4 false
    [(0x7bd6698778de6bd0, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421000000000420, .force 7 11 (.force 42 63 (.force 22 62 (.force 20 23 (.force 52 37 (.force 36 4 (.fork 40 32 60))))))),
    (0x801085010000, .force 5 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52))))),
    (0x2000000000, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 22 62 (.force 18 30 (.fork 48 32 33))))))),
    (0x8000040000000000, .force 5 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 20 23 (.force 40 60 (.force 32 36 (.fork 48 16 26)))))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100409808_842000200081,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100409808_8000842000000081,
     True.intro⟩

public theorem win_20800d_64000000082 : Winning 28 0x20800d 0x64000000082 :=
  nodePacked 34 4 false
    [(0xfbdae091fbdb3b50, .force 5 10 (.force 18 50 (.force 37 53 (.fork 48 26 33)))),
    (0x420000004004420, .force 51 17 (.force 35 19 (.force 33 32 (.fork 18 48 50)))),
    (0x4000000040000, .force 5 10 (.force 37 53 (.force 26 48 (.force 51 17 (.force 27 39 (.force 31 16 (.fork 19 23 35))))))),
    (0x200000000, .force 18 50 (.force 17 51 (.force 16 19 (.force 26 31 (.fork 48 32 37))))),
    (0x2000000000, .force 18 50 (.force 17 51 (.force 16 19 (.force 26 31 (.fork 48 32 33)))))]
    [35, 40, 43, 44, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20040100b_62100000014,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20040100b_e2000000014,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20040100b_72000000014,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20040100b_862000000014,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20040100b_8062000000014,
     True.intro⟩

public theorem win_20800d_124000000082 : Winning 28 0x20800d 0x124000000082 :=
  nodePacked 35 4 false
    [(0x7f7f21337f5f7f70, .force 63 42 (.force 43 23 (.fork 47 31 39))),
    (0x8080cc8080800000, .force 51 19 (.force 34 17 (.force 18 50 (.fork 33 32 48)))),
    (0x400000000, .force 51 19 (.force 39 27 (.force 43 47 (.fork 63 23 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800d_124000001002 : Winning 28 0x20800d 0x124000001002 :=
  nodePacked 35 4 false
    [(0xeff2eca0efd06ff0, .force 51 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))),
    (0x50117000f0000, .force 7 11 (.force 5 10 (.force 37 53 (.force 22 52 (.fork 42 62 63)))))]
    [28, 51, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040100b_842080008004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040100b_1842000008004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040100b_8000842000008004,
     True.intro⟩

public theorem win_20800d_8024000001002 : Winning 28 0x20800d 0x8024000001002 :=
  nodePacked 25 4 false
    [(0x880000020002ff0, .force 63 42 (.force 31 47 (.force 26 16 (.force 27 24 (.fork 23 19 43))))),
    (0x7777a9b7dddf4000, .force 10 5 (.force 11 7 (.force 42 63 (.fork 8 9 59)))),
    (0x40000000000, .force 5 10 (.force 7 11 (.force 4 6 (.force 17 29 (.force 37 53 (.force 22 52 (.force 26 48 (.force 16 31 (.fork 18 19 30))))))))),
    (0x8000400000000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 33 (.fork 17 19 29))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609101_1000124000000018,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609101_1000024800000018,
     True.intro⟩

public theorem win_20800d_40004000400012 : Winning 28 0x20800d 0x40004000400012 :=
  nodePacked 6 5 false
    [(0x4420, .force 63 42 (.force 23 43 (.force 31 47 (.force 27 19 (.force 7 11 (.fork 39 51 55)))))),
    (0xffbfffbfff9f3b80, .fork 10 5 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_20800d_2000024800000002 : Winning 28 0x20800d 0x2000024800000002 :=
  nodePacked 44 4 false
    [(0x5bd0, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0xdfffedb7ffdf2000, .force 11 7 (.force 10 5 (.force 9 8 (.fork 6 12 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800d_2000124000000002 : Winning 28 0x20800d 0x2000124000000002 :=
  nodePacked 35 4 false
    [(0x5fff21337f5f7ff0, .force 63 42 (.force 43 23 (.fork 47 31 39))),
    (0x8000cc8480800000, .force 11 7 (.force 10 5 (.force 9 8 (.fork 6 12 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800d_4044000000000802 : Winning 28 0x20800d 0x4044000000000802 :=
  nodePacked 58 4 false
    [(0xbbbfbfffbdf73d0, .force 42 63 (.fork 10 5 26)),
    (0x420, .force 63 42 (.force 31 47 (.force 26 16 (.fork 48 37 53)))),
    (0x3000000004000000, .force 63 42 (.force 53 48 (.fork 5 10 37))),
    (0x8000040000000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 18 33 (.force 16 32 (.force 17 19 (.force 25 29 (.force 13 49 (.force 12 14 (.force 38 51 (.fork 4 8 55)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800d_4404000000000802 : Winning 28 0x20800d 0x4404000000000802 :=
  nodePacked 54 4 false
    [(0x80404040407370, .force 63 42 (.force 23 43 (.force 31 47 (.force 26 16 (.force 27 19 (.force 25 24 (.force 17 29 (.fork 51 34 39)))))))),
    (0xbb3bbfbfbf9f0080, .force 10 5 (.force 6 14 (.force 38 22 (.force 4 55 (.fork 12 8 9)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_102621000_e20880000,
     True.intro⟩

public theorem win_20800d_e000020000000002 : Winning 28 0x20800d 0xe000020000000002 :=
  nodePacked 60 4 false
    [(0x5ff0, .force 30 45 (.force 20 40 (.force 22 23 (.force 26 18 (.force 16 31 (.fork 48 32 37)))))),
    (0xffffdffffdf2000, .force 11 7 (.force 10 5 (.force 9 8 (.fork 6 12 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_2480102 : Winning 28 0x208019 0x2480102 :=
  nodePacked 28 2 false
    [(0xf7fffbffed977004, .force 5 10 (.fork 7 6 11)),
    (0xee0, .force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 39 27 (.force 37 36 (.force 32 47 (.fork 48 16 26)))))))),
    (0x800000000000000, .force 42 63 (.force 5 10 (.fork 7 6 11)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289003_40012400014,
     True.intro⟩

public theorem win_208019_12400102 : Winning 28 0x208019 0x12400102 :=
  nodePacked 19 2 false
    [(0xf7fffbffed977004, .force 5 10 (.fork 7 6 11)),
    (0x800000000000ee0, .force 42 63 (.force 38 55 (.force 51 35 (.fork 34 17 46))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288019_40012400102,
     True.intro⟩

public theorem win_208019_6002001002 : Winning 28 0x208019 0x6002001002 :=
  nodePacked 51 2 false
    [(0xfff5ff0ffddf4304, .force 7 11 (.fork 5 6 10)),
    (0x1000000ce0, .force 39 27 (.force 35 19 (.force 43 47 (.fork 63 23 42))))]
    [13, 39, 49] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002600048_800c000809000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002600048_800400080b000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002600048_8004008809000,
     True.intro⟩

public theorem win_208019_7000001002 : Winning 28 0x208019 0x7000001002 :=
  nodePacked 39 2 false
    [(0xfff6ff0ffcdf6304, .force 7 11 (.fork 5 6 10)),
    (0x2000ce0, .force 51 27 (.force 35 19 (.force 43 47 (.fork 63 23 42))))]
    [24, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202003009_222040008100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202003009_1000222000008100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202003009_1222000008100,
     True.intro⟩

public theorem win_208019_e000001002 : Winning 28 0x208019 0xe000001002 :=
  nodePacked 36 2 false
    [(0xfff7ff0ffddf6304, .force 5 10 (.fork 7 6 11)),
    (0xce0, .force 63 42 (.force 23 43 (.fork 20 22 52)))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209003_222000400018,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209003_1000222000000018,
     True.intro⟩

public theorem win_208019_22000400180 : Winning 28 0x208019 0x22000400180 :=
  nodePacked 52 1 false
    [(0x8400c000806246, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 60 56 (.fork 20 36 40))))))),
    (0x400000004000420, .force 63 42 (.force 36 20 (.force 55 38 (.force 54 53 (.force 47 31 (.force 43 23 (.force 35 39 (.fork 51 19 59)))))))),
    (0x7b6bd91dfb1f1800, .force 2 1 (.force 38 55 (.force 10 5 (.force 14 6 (.force 26 50 (.fork 42 58 63)))))),
    (0x8000040000000000, .force 20 36 (.force 2 1 (.force 10 5 (.force 14 6 (.force 38 55 (.force 26 50 (.force 16 31 (.force 24 28 (.force 25 27 (.fork 12 13 51))))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_204620001_1011000020040008,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_204620001_1101000020040008,
     True.intro⟩

public theorem win_208019_22004001800 : Winning 28 0x208019 0x22004001800 :=
  nodePacked 56 1 false
    [(0x7011010020500006, .force 63 42 (.force 43 23 (.force 47 31 (.force 55 38 (.force 51 59 (.fork 35 19 39)))))),
    (0xeee98cddb0f67e0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.fork 52 36 48)))))),
    (0x401000800000, .force 10 5 (.force 2 1 (.force 6 14 (.force 38 55 (.force 22 54 (.fork 42 62 63)))))),
    (0x8000040000000000, .force 10 5 (.force 2 1 (.force 6 14 (.force 38 55 (.force 22 54 (.force 20 23 (.force 52 36 (.fork 60 40 48))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_226401000_1101000000240008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_226401000_1011000000240008,
     True.intro⟩

public theorem win_208019_22200000120 : Winning 28 0x208019 0x22200000120 :=
  nodePacked 45 1 false
    [(0x7002010040122206, .force 11 7 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 55 38 51))))),
    (0xffdd8ddbf0d5cc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 30 40))))),
    (0x8000040000400000, .force 7 11 (.force 1 2 (.force 60 30 (.force 55 38 (.force 39 23 (.force 51 27 (.force 54 57 (.force 52 53 (.fork 20 36 40))))))))),
    (0x800000, .force 11 7 (.force 30 60 (.force 63 42 (.force 47 31 (.force 46 44 (.force 12 29 (.fork 14 13 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_22200000140 : Winning 28 0x208019 0x22200000140 :=
  nodePacked 45 1 false
    [(0x763f0000f91f7026, .force 7 11 (.force 63 42 (.force 55 38 (.fork 23 39 43)))),
    (0x9c0d8dd06000e80, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 30 40))))),
    (0x10000c00000, .force 10 5 (.force 1 2 (.force 30 60 (.force 42 63 (.force 26 58 (.force 38 55 (.force 14 50 (.fork 46 34 62)))))))),
    (0x8000040000000000, .force 60 30 (.force 7 11 (.force 55 38 (.force 39 23 (.force 51 27 (.force 54 57 (.force 52 53 (.fork 20 36 40))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_22200000180 : Winning 28 0x208019 0x22200000180 :=
  nodePacked 45 1 false
    [(0x4002000000020006, .force 60 30 (.force 20 40 (.force 23 22 (.force 52 36 (.fork 63 42 43))))),
    (0x2eedd8ddbe0d7e60, .force 2 1 (.force 42 63 (.force 60 30 (.force 20 40 (.fork 22 23 62))))),
    (0x1100010041900000, .force 10 5 (.force 2 1 (.force 14 6 (.force 42 63 (.force 26 58 (.fork 38 50 55)))))),
    (0x8000040000000000, .force 10 5 (.force 2 1 (.force 6 14 (.force 38 55 (.force 22 54 (.force 60 30 (.fork 20 23 40)))))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202009108_222004000810,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202009108_100222000000810,
     True.intro⟩

public theorem win_208019_22200001002 : Winning 28 0x208019 0x22200001002 :=
  nodePacked 45 2 false
    [(0xfffdddddffdd6304, .force 5 10 (.fork 7 6 11)),
    (0xce0, .force 60 30 (.force 20 40 (.force 23 22 (.force 52 36 (.fork 63 42 43)))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202009108_222020002001,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202009108_2000222000002001,
     True.intro⟩

public theorem win_208019_22200001020 : Winning 28 0x208019 0x22200001020 :=
  nodePacked 45 1 false
    [(0x7e770000f95f6746, .force 7 11 (.force 63 42 (.force 55 38 (.fork 23 39 43)))),
    (0x18898dd06000880, .force 2 1 (.force 42 63 (.force 60 30 (.force 20 40 (.fork 22 23 62))))),
    (0x10000800000, .force 7 11 (.force 2 1 (.force 30 60 (.force 42 63 (.force 38 55 (.force 46 34 (.fork 62 14 22))))))),
    (0x8000440000000000, .force 7 11 (.force 1 2 (.force 60 30 (.force 55 38 (.force 39 23 (.force 51 27 (.force 54 57 (.force 52 53 (.fork 20 36 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_22200001040 : Winning 28 0x208019 0x22200001040 :=
  nodePacked 45 1 false
    [(0x7e370000f91f6726, .force 7 11 (.force 63 42 (.force 55 38 (.fork 23 39 43)))),
    (0x1c898dd06000880, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 30 (.fork 20 23 40))))),
    (0x10000c00000, .force 10 5 (.force 1 2 (.force 30 60 (.force 42 63 (.force 26 58 (.force 38 55 (.force 14 50 (.fork 46 34 62)))))))),
    (0x8000440000000000, .force 10 5 (.force 7 11 (.force 60 30 (.force 55 38 (.force 39 23 (.force 51 27 (.force 54 57 (.force 52 53 (.fork 20 36 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_22200001400 : Winning 28 0x208019 0x22200001400 :=
  nodePacked 45 1 false
    [(0x7a770000f95f6066, .force 7 11 (.force 63 42 (.force 55 38 (.fork 23 39 43)))),
    (0x58898dd06000b80, .force 2 1 (.force 42 63 (.force 60 30 (.force 20 40 (.fork 22 23 62))))),
    (0x800000, .force 7 11 (.force 5 6 (.force 60 30 (.force 63 42 (.force 61 62 (.force 13 29 (.fork 1 2 9))))))),
    (0x410000000000, .force 11 7 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 55 38 51))))),
    (0x8000040000000000, .force 7 11 (.force 6 5 (.force 1 2 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 30 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_22200001800 : Winning 28 0x208019 0x22200001800 :=
  nodePacked 45 1 false
    [(0x6eefd0ddbb0b6766, .force 60 30 (.force 20 40 (.force 23 22 (.fork 63 42 43)))),
    (0x90000c00080, .force 10 5 (.force 2 1 (.force 14 6 (.force 30 60 (.force 46 62 (.force 38 55 (.fork 42 34 63))))))),
    (0x1010000040140000, .force 5 10 (.force 7 6 (.force 63 42 (.force 55 38 (.fork 23 39 43))))),
    (0x8000040000000000, .force 10 5 (.force 38 55 (.force 60 30 (.force 2 1 (.force 6 14 (.force 22 54 (.fork 20 23 40)))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202009108_222000400081,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202009108_10222000000081,
     True.intro⟩

public theorem win_208019_40002400006 : Winning 28 0x208019 0x40002400006 :=
  nodePacked 62 5 false
    [(0x420, .force 7 11 (.force 55 38 (.force 23 39 (.force 63 43 (.force 60 61 (.force 47 31 (.force 45 30 (.force 46 44 (.fork 12 8 29))))))))),
    (0x800000000000040, .force 8 12 (.force 10 5 (.fork 11 7 9))),
    (0x880, .force 38 55 (.force 5 10 (.force 37 53 (.force 26 48 (.force 14 50 (.fork 12 8 13)))))),
    (0xb7fffbffed977200, .force 7 11 (.fork 5 6 10))]
    [8, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_20c608000_1000041041008,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_20c608000_1000040041048,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_20c608000_1000040041208,
     True.intro⟩

public theorem win_208019_40002400102 : Winning 28 0x208019 0x40002400102 :=
  nodePacked 59 2 false
    [(0x660, .force 11 7 (.force 43 27 (.force 63 23 (.fork 55 38 51)))),
    (0x880, .force 55 38 (.force 51 63 (.force 27 39 (.force 19 35 (.force 31 23 (.force 16 26 (.fork 17 18 34))))))),
    (0xb7fffbffed977000, .force 7 11 (.fork 5 6 10))]
    [2, 19, 28, 62] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_246208000_1000009041008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_246208000_1000008041208,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_246208000_1000008041048,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_246208000_1001008041008,
     True.intro⟩

public theorem win_208019_40002480002 : Winning 28 0x208019 0x40002480002 :=
  nodePacked 28 2 false
    [(0x20, .force 55 38 (.force 7 11 (.force 23 39 (.force 63 43 (.force 47 31 (.force 59 51 (.force 12 8 (.force 46 29 (.fork 44 45 60))))))))),
    (0x8000000000008c0, .force 8 12 (.force 5 10 (.force 37 53 (.force 26 48 (.force 16 31 (.force 20 24 (.force 36 52 (.fork 38 39 55)))))))),
    (0xb7fffbffed977200, .force 7 11 (.fork 5 6 10)),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9)))]
    [2, 8, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289003_40012400110,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289003_40012400014,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289003_800040012400010,
     True.intro⟩

public theorem win_208019_40012400002 : Winning 28 0x208019 0x40012400002 :=
  nodePacked 19 2 false
    [(0x800000000000ce0, .force 8 12 (.force 38 55 (.force 51 35 (.force 17 34 (.force 16 18 (.force 26 31 (.fork 48 32 37))))))),
    (0xb7fffbffed977200, .force 7 11 (.fork 5 6 10))]
    [2, 8, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288019_40012400006,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288019_40012400102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288019_4000040012400002,
     True.intro⟩

public theorem win_208019_42000001024 : Winning 28 0x208019 0x42000001024 :=
  nodePacked 22 1 false
    [(0xefff78deff0f6fc2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 11 7 (.force 41 60 (.force 26 56 (.force 18 30 (.force 48 33 (.fork 16 31 32)))))),
    (0x1000030000000000, .force 7 11 (.force 23 20 (.fork 55 38 39)))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601089_24800008042,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601089_124000008042,
     True.intro⟩

public theorem win_208019_42002000022 : Winning 28 0x208019 0x42002000022 :=
  nodePacked 13 2 false
    [(0xf7ff7bdefddf0ec4, .fork 12 8 14)]
    [8, 12, 14, 32, 47, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209083_42000400034,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209083_42000400038,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209083_42000400830,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209083_42100400030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209083_842000400030,
     moveForcesPacked 8 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209087_4000042000400038),
     True.intro⟩

public theorem win_208019_42002000120 : Winning 28 0x208019 0x42002000120 :=
  nodePacked 59 1 false
    [(0x77753b0af55f5046, .force 7 11 (.force 55 38 (.force 51 63 (.fork 39 23 27)))),
    (0x8800880, .force 2 1 (.force 55 38 (.force 51 63 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))),
    (0x8840d400000600, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 11 7 (.fork 43 27 63)))))),
    (0x8000000000000000, .force 11 7 (.force 27 43 (.force 1 2 (.force 51 39 (.force 41 61 (.force 35 19 (.fork 38 44 55)))))))]
    [13, 32, 47, 49] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_246208000_8001000080840008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_246208000_8401000080040008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_246208000_8021000080040008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_246208000_8001080080040008,
     True.intro⟩

public theorem win_208019_42002002020 : Winning 28 0x208019 0x42002002020 :=
  nodePacked 49 1 false
    [(0x7000220020400004, .force 7 11 (.force 55 38 (.force 39 23 (.force 51 27 (.force 48 50 (.force 33 18 (.force 34 17 (.fork 32 16 35)))))))),
    (0x77d591edd0f5640, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 11 (.fork 55 38 39)))))),
    (0x8800008000900880, .force 8 12 (.force 38 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 17 33 34))))))),
    (0x80004000000000, .force 1 2 (.force 11 7 (.force 33 17 (.force 18 48 (.force 41 61 (.force 22 60 (.fork 26 30 56)))))))]
    [1, 8, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206300001_8001000000070008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206300001_8001000000850008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206300001_8021000000050008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206300001_8401000000050008,
     True.intro⟩

end TicTacToe.Qubic
