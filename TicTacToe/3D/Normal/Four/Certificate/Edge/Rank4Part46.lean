module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200809_20020000082 : Winning 29 0x200809 0x20020000082 :=
  nodePacked 8 2 false
    [(0xfffffdffdfdfe024, .force 9 10 (.fork 12 4 6)),
    (0x1010, .force 63 42 (.force 43 23 (.force 59 27 (.force 10 9 (.force 5 15 (.force 53 37 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 51 17 55))))))))))),
    (0x640, .force 63 42 (.force 43 23 (.force 59 27 (.force 55 51 (.fork 4 12 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20040000082 : Winning 29 0x200809 0x20040000082 :=
  nodePacked 12 2 false
    [(0xfffffdffbfdfe004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20080000022 : Winning 29 0x200809 0x20080000022 :=
  nodePacked 51 2 false
    [(0x7777f1ff7757d5d4, .force 63 42 (.force 43 23 (.fork 59 27 55))),
    (0x8880080008880000, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 9 6 10))))),
    (0x40000000000, .force 17 34 (.force 7 15 (.force 25 29 (.force 38 12 (.force 55 4 (.force 23 39 (.fork 63 43 59)))))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_10040400040004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_14040000040004,
     True.intro⟩

public theorem win_200809_20080000082 : Winning 29 0x200809 0x20080000082 :=
  nodePacked 12 2 false
    [(0xfffffdff7fdfe004, .force 8 4 (.fork 9 6 10)),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 6 9 (.force 22 54 (.fork 23 20 43))))))),
    (0x660, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20080000402 : Winning 29 0x200809 0x20080000402 :=
  nodePacked 51 2 false
    [(0x7377f0ff735ff3f4, .force 63 42 (.force 59 55 (.fork 43 23 27))),
    (0x8c8009000c800000, .force 17 34 (.force 25 29 (.force 12 38 (.force 6 9 (.force 4 8 (.fork 7 5 15)))))),
    (0x40000000000, .force 17 34 (.force 7 15 (.force 25 29 (.force 38 12 (.force 55 4 (.force 23 39 (.fork 63 43 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20080008002 : Winning 29 0x200809 0x20080008002 :=
  nodePacked 12 2 false
    [(0x7fff7dff7fdf60a4, .force 8 4 (.fork 9 6 10)),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 6 9 (.force 22 54 (.fork 23 20 43))))))),
    (0x800000000640, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_8000020080008002,
     True.intro⟩

public theorem win_200809_20100000082 : Winning 29 0x200809 0x20100000082 :=
  nodePacked 12 2 false
    [(0xfffffdfeffdfe004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20100008002 : Winning 29 0x200809 0x20100008002 :=
  nodePacked 12 2 false
    [(0xfffffdfeffdf60a4, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 63 42 (.force 29 46 (.force 43 23 (.force 59 27 (.force 51 55 (.fork 17 25 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20200000082 : Winning 29 0x200809 0x20200000082 :=
  nodePacked 17 2 false
    [(0x7777d1597755f774, .force 63 42 (.force 43 23 (.force 59 27 (.fork 51 34 55)))),
    (0x8880088088880000, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 9 6 10))))),
    (0x400000000, .force 25 29 (.force 42 63 (.force 8 59 (.force 9 10 (.fork 12 4 6))))),
    (0x40000000000, .force 25 29 (.force 51 34 (.force 35 19 (.force 38 12 (.force 55 4 (.force 63 59 (.force 43 23 (.force 39 47 (.force 37 36 (.force 5 53 (.fork 15 10 27))))))))))),
    (0x8000000000000, .force 29 25 (.force 63 42 (.force 12 46 (.force 8 4 (.fork 9 6 10)))))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220809_22200000082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220809_220200000082,
     True.intro⟩

public theorem win_200809_20400000082 : Winning 29 0x200809 0x20400000082 :=
  nodePacked 48 2 false
    [(0x7fde79dafbde7354, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0x802100010020, .force 63 42 (.force 53 58 (.force 43 23 (.force 59 27 (.force 55 51 (.force 52 54 (.force 60 56 (.force 20 40 (.fork 4 36 38))))))))),
    (0x400, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x4008000, .force 18 33 (.force 32 16 (.force 63 42 (.force 43 23 (.force 59 27 (.force 58 53 (.force 56 57 (.force 60 52 (.force 40 20 (.force 36 44 (.fork 24 8 12))))))))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 63 58 (.force 43 23 (.force 27 59 (.force 25 24 (.force 17 29 (.fork 18 19 33)))))))))),
    (0x20000000000000, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8000000000000000, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.force 9 8 (.force 6 12 (.force 2 14 (.force 42 58 (.force 22 62 (.fork 18 30 33))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20400008002 : Winning 29 0x200809 0x20400008002 :=
  nodePacked 8 2 false
    [(0xfffffdfbffdf60a4, .force 9 10 (.fork 12 4 6)),
    (0x1010, .force 10 9 (.force 42 63 (.force 25 59 (.force 26 58 (.force 27 24 (.force 29 17 (.force 31 16 (.force 19 23 (.fork 28 22 30))))))))),
    (0x640, .force 4 12 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 55 38 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20800000082 : Winning 29 0x200809 0x20800000082 :=
  nodePacked 48 2 false
    [(0x7fde6116fbde7354, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0x802100010020, .force 63 42 (.force 53 58 (.force 43 23 (.force 59 27 (.force 55 51 (.force 52 54 (.force 60 56 (.force 20 40 (.fork 4 36 38))))))))),
    (0x400, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x4008000, .force 18 33 (.force 32 16 (.force 63 42 (.force 43 23 (.force 59 27 (.force 58 53 (.force 56 57 (.force 60 52 (.force 40 20 (.force 24 8 (.fork 36 12 44))))))))))),
    (0x8020088000000000, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.force 9 8 (.force 6 12 (.force 14 2 (.force 38 50 (.force 22 54 (.fork 18 30 33)))))))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 63 58 (.force 43 23 (.force 27 59 (.force 25 24 (.force 17 29 (.fork 18 19 33))))))))))]
    [38, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100408009_40002010104,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100408009_800040000010104,
     True.intro⟩

public theorem win_200809_20800008002 : Winning 29 0x200809 0x20800008002 :=
  nodePacked 38 2 false
    [(0x7777f1b7f75f77e4, .force 55 4 (.force 63 42 (.force 43 23 (.fork 59 27 51)))),
    (0x80000000800010, .force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 9 6 (.force 10 8 (.force 26 58 (.force 50 14 (.force 18 2 (.fork 48 33 49)))))))))),
    (0x88080c0008000000, .force 4 55 (.force 12 8 (.force 6 9 (.force 22 54 (.force 20 23 (.force 52 36 (.fork 7 5 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_21000000082 : Winning 29 0x200809 0x21000000082 :=
  nodePacked 12 2 false
    [(0xfffffdefffdfe004, .force 9 6 (.fork 8 4 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_22000000082 : Winning 29 0x200809 0x22000000082 :=
  nodePacked 17 2 false
    [(0x77671118f71df774, .force 51 34 (.force 63 42 (.force 43 23 (.fork 59 27 55)))),
    (0x88c508800000, .force 25 29 (.force 42 63 (.force 8 59 (.force 9 10 (.fork 12 4 6))))),
    (0x8800440000000000, .force 25 29 (.force 51 34 (.force 19 35 (.force 16 18 (.force 22 28 (.force 23 20 (.fork 31 26 27))))))),
    (0x88000000000000, .force 29 25 (.force 63 42 (.force 12 46 (.force 8 4 (.fork 9 6 10)))))]
    [22, 33, 45, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220809_22000400082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220809_22200000082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220809_222000000082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220809_10022000000082,
     True.intro⟩

public theorem win_200809_24000000082 : Winning 29 0x200809 0x24000000082 :=
  nodePacked 48 2 false
    [(0x7bfe69967bde7354, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8400840000008420, .force 18 33 (.force 16 32 (.force 26 31 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0x180010000, .force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))),
    (0x4000000, .force 18 33 (.force 16 32 (.force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 9 10 (.fork 12 4 6)))))))),
    (0x2000000000, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.force 8 9 (.force 25 59 (.force 17 29 (.fork 18 19 33))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100408009_40002010104,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100408009_800040002010004,
     True.intro⟩

public theorem win_200809_24000008002 : Winning 29 0x200809 0x24000008002 :=
  nodePacked 48 2 false
    [(0x6ffc41900b0877f4, .force 18 33 (.force 16 32 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))),
    (0x300070000, .force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 58 53 (.force 57 56 (.force 54 60 (.fork 50 49 62)))))))),
    (0x1002a02074500000, .force 33 18 (.force 32 16 (.force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.fork 35 19 34))))))),
    (0x80800000, .force 18 33 (.force 16 32 (.force 17 19 (.force 34 51 (.force 63 42 (.force 29 25 (.force 12 46 (.force 9 6 (.fork 8 4 10))))))))),
    (0x80000c0000000000, .force 18 33 (.force 16 32 (.force 17 19 (.force 31 26 (.force 29 25 (.force 28 30 (.force 24 20 (.force 34 51 (.force 12 36 (.force 9 6 (.fork 8 4 10)))))))))))]
    [34, 35, 44] (by decide +kernel)
    ⟨moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_7004228000_1011008002000021)),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100408009_1040002000104,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100408009_801040002000004,
     True.intro⟩

public theorem win_200809_24800000002 : Winning 29 0x200809 0x24800000002 :=
  nodePacked 44 2 false
    [(0x7bde69977bde7354, .force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0x421000004010420, .force 15 7 (.force 63 42 (.force 47 31 (.force 46 45 (.force 29 12 (.force 17 25 (.force 51 34 (.force 59 55 (.fork 27 39 43))))))))),
    (0x8000000080000000, .force 15 7 (.force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 40 36 (.force 60 20 (.force 45 30 (.fork 47 42 46))))))))),
    (0x2000000000, .force 15 7 (.force 10 5 (.force 9 8 (.force 6 12 (.force 2 14 (.force 42 63 (.force 26 58 (.force 16 31 (.force 22 62 (.force 48 32 (.fork 18 30 33))))))))))),
    (0x40000000000, .force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 43 23 (.force 27 59 (.force 25 24 (.force 17 29 (.fork 51 34 39))))))))))),
    (0x800000000000, .force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 42 (.force 43 23 (.force 27 59 (.force 25 24 (.force 17 29 (.fork 51 34 39)))))))))))]
    [7, 15] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10040a008_842000004080,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10040a008_842000001080,
     True.intro⟩

public theorem win_200809_28000000082 : Winning 29 0x200809 0x28000000082 :=
  nodePacked 51 2 false
    [(0x7777f03bdd5de764, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0x800000022001010, .force 19 35 (.force 17 34 (.force 16 18 (.force 31 26 (.force 63 42 (.fork 23 27 43)))))),
    (0x400020000, .force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))),
    (0x84000000000, .force 17 34 (.force 35 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 9 10 (.fork 12 4 6))))))),
    (0x8000050000000000, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 25 29 (.force 24 27 (.fork 28 20 22)))))))]
    [23, 55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_40001110004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_40011010004,
     True.intro⟩

public theorem win_200809_28000008002 : Winning 29 0x200809 0x28000008002 :=
  nodePacked 51 2 false
    [(0x7777f17ff75f7774, .force 63 42 (.force 43 23 (.fork 59 27 55))),
    (0x8880080008800080, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 9 6 10))))),
    (0x40000000000, .force 19 35 (.force 17 34 (.force 16 18 (.force 25 29 (.force 22 28 (.force 23 20 (.fork 31 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_28000800002 : Winning 29 0x200809 0x28000800002 :=
  nodePacked 38 2 false
    [(0xff77fd3ff75f6404, .force 7 15 (.force 4 55 (.force 12 8 (.fork 6 5 9)))),
    (0x80000000000010, .force 7 15 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 33 32 (.force 18 48 (.force 2 50 (.force 22 62 (.force 12 25 (.fork 6 9 54))))))))))),
    (0x80083e0, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x8000000001000, .force 42 63 (.force 55 4 (.force 15 7 (.force 5 10 (.force 37 53 (.force 48 26 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_30000000082 : Winning 29 0x200809 0x30000000082 :=
  nodePacked 51 2 false
    [(0x7777f07ff75ff774, .force 63 42 (.force 43 23 (.fork 59 27 55))),
    (0x8880008008800000, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 9 6 10))))),
    (0x80000000000, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_e0000010004,
     True.intro⟩

public theorem win_200809_60000000082 : Winning 29 0x200809 0x60000000082 :=
  nodePacked 43 2 false
    [(0x777721b045057674, .force 27 59 (.force 23 63 (.force 19 31 (.force 22 20 (.force 51 35 (.force 17 34 (.fork 25 28 29))))))),
    (0x404e20028000, .force 27 59 (.force 23 63 (.force 31 19 (.force 16 26 (.force 48 32 (.force 20 22 (.force 60 40 (.force 52 56 (.force 36 4 (.fork 24 12 28)))))))))),
    (0x10100000, .force 27 59 (.force 23 63 (.force 19 31 (.force 51 35 (.force 15 39 (.force 5 10 (.force 17 34 (.force 18 16 (.force 37 53 (.fork 48 26 33)))))))))),
    (0x900100400000, .force 27 59 (.force 23 63 (.force 31 19 (.force 26 16 (.force 25 24 (.force 17 29 (.force 51 34 (.force 15 39 (.force 5 10 (.fork 37 48 53))))))))))]
    [8, 19, 23, 25, 27, 31, 51, 55, 59, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400800a_22000002804,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400800a_22000080804,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400800a_22000040804,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400800a_22002000804,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400800a_22000020804,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400800a_22000010804,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400800a_8022000000804,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400800a_4022000000804,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400800a_2022000000804,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400800a_1022000000804,
     True.intro⟩

public theorem win_200809_60000008002 : Winning 29 0x200809 0x60000008002 :=
  nodePacked 12 2 false
    [(0xfffff0ffffdf60a4, .force 8 4 (.fork 9 6 10)),
    (0x640, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 43 23 (.force 27 59 (.force 26 24 (.force 16 31 (.force 48 32 (.force 33 18 (.force 53 58 (.force 37 5 (.force 13 49 (.force 39 36 (.force 47 35 (.force 61 45 (.force 60 62 (.force 28 44 (.force 40 20 (.force 22 19 (.fork 52 7 56))))))))))))))))))))))]
    [4, 8, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_60000008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_60000008102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_70000008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_e0000008002,
     True.intro⟩

public theorem win_200809_60000100002 : Winning 29 0x200809 0x60000100002 :=
  nodePacked 43 2 false
    [(0x7bde71df6a4e7354, .force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 23 47)))))),
    (0x420, .force 27 59 (.force 23 63 (.force 19 31 (.force 51 35 (.fork 15 7 39))))),
    (0x80, .force 27 59 (.force 23 63 (.force 19 31 (.force 51 35 (.force 15 39 (.force 10 5 (.force 17 34 (.force 9 8 (.force 25 29 (.fork 12 6 38)))))))))),
    (0x8000, .force 63 23 (.force 59 27 (.force 51 55 (.force 19 35 (.force 17 34 (.force 25 29 (.force 22 28 (.force 16 18 (.force 38 12 (.force 32 48 (.force 54 6 (.force 60 57 (.force 62 61 (.force 50 58 (.fork 26 14 31))))))))))))))),
    (0x8421802095010000, .force 15 7 (.force 10 5 (.force 27 59 (.force 51 39 (.force 17 34 (.force 9 8 (.force 25 29 (.fork 12 6 38)))))))),
    (0x800000, .force 15 7 (.force 5 10 (.force 37 53 (.force 27 59 (.force 26 48 (.force 31 16 (.force 39 51 (.fork 47 35 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_60000800002 : Winning 29 0x200809 0x60000800002 :=
  nodePacked 51 2 false
    [(0xff77b03bdd5d6004, .force 17 34 (.force 25 29 (.force 15 7 (.force 10 5 (.force 9 8 (.fork 12 6 38)))))),
    (0x800080000097f0, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 25 29 (.force 24 27 (.fork 28 20 22))))))),
    (0x400420020000, .force 15 7 (.force 5 10 (.force 39 27 (.force 37 53 (.force 38 36 (.force 4 55 (.fork 12 8 25))))))),
    (0x4002000000, .force 35 19 (.force 15 7 (.force 5 10 (.force 37 53 (.force 34 17 (.force 33 32 (.fork 48 18 26)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_e0000100004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_70000100004,
     True.intro⟩

public theorem win_200809_60008000002 : Winning 29 0x200809 0x60008000002 :=
  nodePacked 51 2 false
    [(0xfff7b0bbd5dd6004, .force 17 34 (.force 25 29 (.force 15 7 (.force 10 5 (.force 9 8 (.fork 12 6 38)))))),
    (0x404022001350, .force 35 19 (.force 34 17 (.force 33 32 (.force 15 7 (.force 5 10 (.force 37 53 (.fork 48 18 26))))))),
    (0x84a0, .force 19 35 (.force 17 34 (.force 18 16 (.force 25 29 (.force 22 28 (.force 20 23 (.force 38 12 (.force 54 6 (.fork 60 40 57))))))))),
    (0x400020000, .force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 55 59 (.force 38 4 (.force 14 50 (.fork 12 13 25))))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_e1000000004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_71000000004,
     True.intro⟩

public theorem win_200809_60080000002 : Winning 29 0x200809 0x60080000002 :=
  nodePacked 51 2 false
    [(0x7777b03b0d5d0764, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 7 15 (.fork 23 39 43))))))),
    (0x888040c072007010, .force 35 19 (.force 34 17 (.force 33 32 (.force 15 7 (.force 5 10 (.force 37 53 (.fork 48 18 26))))))),
    (0x80, .force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.force 25 29 (.force 22 28 (.force 30 26 (.force 38 12 (.force 55 4 (.force 63 59 (.fork 23 20 43))))))))))),
    (0x8000, .force 19 35 (.force 17 34 (.force 18 16 (.force 25 29 (.force 22 28 (.force 30 26 (.force 20 23 (.force 38 12 (.force 55 4 (.force 54 6 (.fork 60 40 57))))))))))),
    (0x400820000, .force 19 35 (.force 15 7 (.force 5 10 (.force 39 27 (.force 37 53 (.force 38 36 (.force 4 55 (.fork 12 8 25))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_100e0000000004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_10070000000004,
     True.intro⟩

public theorem win_200809_61000000002 : Winning 29 0x200809 0x61000000002 :=
  nodePacked 43 2 false
    [(0x7bde71cf7a5e6354, .force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 23 47)))))),
    (0x4210020050114a0, .force 27 59 (.force 23 63 (.force 22 20 (.force 19 31 (.force 51 35 (.force 17 34 (.fork 25 28 29))))))),
    (0x8000, .force 63 23 (.force 59 27 (.force 51 55 (.force 19 35 (.force 17 34 (.force 25 29 (.force 28 22 (.force 16 18 (.force 20 24 (.force 60 40 (.fork 12 38 44))))))))))),
    (0x800000, .force 15 7 (.force 5 10 (.force 37 53 (.force 27 59 (.force 26 48 (.force 39 51 (.force 31 16 (.fork 47 35 63)))))))),
    (0x80000000, .force 15 7 (.force 10 5 (.force 27 59 (.force 23 63 (.force 22 20 (.force 51 39 (.force 19 35 (.force 25 28 (.fork 17 29 34))))))))),
    (0x8000800000000000, .force 15 7 (.force 27 59 (.force 51 39 (.force 19 35 (.force 17 34 (.force 16 18 (.fork 31 23 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_68000000002 : Winning 29 0x200809 0x68000000002 :=
  nodePacked 43 2 false
    [(0x7b5e715f7b5e7354, .force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 23 47)))))),
    (0x4210020040104a0, .force 27 59 (.force 23 63 (.force 22 20 (.force 19 31 (.force 51 35 (.force 17 34 (.fork 25 28 29))))))),
    (0x800000008000, .force 27 59 (.force 23 63 (.force 20 22 (.force 60 40 (.force 31 19 (.force 16 26 (.force 28 24 (.force 12 44 (.force 8 4 (.fork 9 6 10)))))))))),
    (0x80000000, .force 15 7 (.force 10 5 (.force 9 8 (.force 6 12 (.force 14 2 (.force 23 63 (.force 22 20 (.force 38 54 (.force 26 50 (.force 18 30 (.fork 48 33 37))))))))))),
    (0x80000000000000, .force 15 7 (.force 23 63 (.force 10 5 (.force 9 8 (.force 6 12 (.force 14 2 (.force 22 20 (.force 38 54 (.force 26 50 (.force 31 16 (.fork 27 19 59)))))))))))]
    [23, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400800a_22400040800,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400800a_1022400000800,
     True.intro⟩

public theorem win_200809_70000000002 : Winning 29 0x200809 0x70000000002 :=
  nodePacked 43 2 false
    [(0x7bde70df7b5e7354, .force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 23 47)))))),
    (0x4210020040104a0, .force 27 59 (.force 23 63 (.force 22 20 (.force 19 31 (.force 51 35 (.force 17 34 (.fork 25 28 29))))))),
    (0x8000, .force 63 23 (.force 59 27 (.force 51 55 (.force 19 35 (.force 17 34 (.force 18 16 (.force 25 29 (.force 22 28 (.force 30 26 (.force 38 12 (.force 54 6 (.force 60 57 (.force 62 61 (.force 58 50 (.fork 48 33 53))))))))))))))),
    (0x80800000, .force 27 59 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 25 24 (.force 13 49 (.force 12 14 (.fork 51 38 39))))))))),
    (0x8000800000000000, .force 15 7 (.force 27 59 (.force 51 39 (.force 19 35 (.force 17 34 (.force 16 18 (.fork 31 23 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_a0000000022 : Winning 29 0x200809 0xa0000000022 :=
  nodePacked 9 2 false
    [(0xfffff0ffffdfe084, .force 8 10 (.fork 12 4 6)),
    (0x10000001050, .force 42 63 (.force 10 8 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 7 37)))))),
    (0x400, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.fork 34 17 46))))))]
    [8, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a09_a0000000122,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a09_e0000000022,
     True.intro⟩

public theorem win_200809_a0000000082 : Winning 29 0x200809 0xa0000000082 :=
  nodePacked 25 2 false
    [(0x7777f1fffddfe024, .force 42 63 (.force 8 59 (.force 9 10 (.fork 12 4 6)))),
    (0x8880000000001750, .force 17 29 (.force 51 34 (.force 19 35 (.force 16 18 (.force 22 28 (.force 31 26 (.fork 23 20 27)))))))]
    [42, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_605001_444000002010,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004228008_1000020410021),
     True.intro⟩

public theorem win_200809_a0000000402 : Winning 29 0x200809 0xa0000000402 :=
  nodePacked 48 2 false
    [(0xfffef0de7bde7374, .force 16 32 (.force 26 31 (.fork 15 7 37))),
    (0x2004008080, .force 33 18 (.force 32 16 (.force 34 35 (.force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25)))))))),
    (0x180010000, .force 15 7 (.force 37 26 (.force 53 5 (.fork 63 42 58)))),
    (0x10000000000, .force 42 63 (.force 32 16 (.force 15 7 (.fork 37 26 47))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100408009_70200000004,
     True.intro⟩

public theorem win_200809_a0000008002 : Winning 29 0x200809 0xa0000008002 :=
  nodePacked 8 2 false
    [(0xfffff0ffffdf60a4, .force 9 10 (.fork 12 4 6)),
    (0x1010, .force 42 63 (.force 10 9 (.force 25 59 (.force 26 58 (.force 27 24 (.force 31 16 (.force 19 23 (.force 28 22 (.fork 29 17 30))))))))),
    (0x10000000640, .force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.fork 12 4 38)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200909_e0000008002,
     True.intro⟩

public theorem win_200809_e0000000002 : Winning 29 0x200809 0xe0000000002 :=
  nodePacked 40 2 false
    [(0xef2e508cbb0f7704, .force 7 15 (.force 20 60 (.force 22 23 (.force 52 37 (.force 4 36 (.force 38 55 (.fork 6 5 54))))))),
    (0xc0005000c00010, .force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 60 20 (.force 30 45 (.force 63 47 (.force 62 61 (.force 46 14 (.fork 29 12 28))))))))))),
    (0x2000000020, .force 7 15 (.force 20 60 (.force 23 22 (.force 55 39 (.force 4 38 (.force 36 52 (.force 12 8 (.force 48 24 (.fork 32 16 44))))))))),
    (0xa00040000040, .force 15 7 (.force 5 10 (.force 20 60 (.force 22 23 (.force 37 53 (.force 26 48 (.force 16 31 (.force 28 24 (.force 19 25 (.force 17 18 (.fork 51 34 35))))))))))),
    (0x11000304000000, .force 7 15 (.force 20 60 (.force 23 22 (.force 55 39 (.force 4 38 (.force 12 8 (.fork 6 5 9)))))))]
    [7, 15, 20, 60] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20040a008_222000004080,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20040a008_222000001080,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20040a008_222000040080,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20040a008_1222000000080,
     True.intro⟩

public theorem win_200809_120000000082 : Winning 29 0x200809 0x120000000082 :=
  nodePacked 51 2 false
    [(0x7777e137f75ff774, .force 63 42 (.force 43 23 (.fork 59 27 55))),
    (0x8880088008800000, .force 17 34 (.force 35 19 (.force 25 29 (.force 12 38 (.force 9 6 (.fork 8 4 10)))))),
    (0x4000000000, .force 35 19 (.force 63 42 (.force 59 55 (.fork 43 23 27)))),
    (0x40000000000, .force 17 34 (.force 25 29 (.force 19 35 (.force 38 12 (.force 16 18 (.force 26 31 (.force 50 14 (.fork 48 32 49))))))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_800040000010104,
     True.intro⟩

public theorem win_200809_124000000002 : Winning 29 0x200809 0x124000000002 :=
  nodePacked 35 2 false
    [(0x7777a1b37757f7f4, .force 51 19 (.force 63 42 (.force 43 23 (.fork 59 27 55)))),
    (0x888480408880000, .force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0x8000040080000000, .force 15 7 (.force 5 10 (.force 37 53 (.force 51 19 (.force 34 17 (.force 33 32 (.fork 48 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_220000000082 : Winning 29 0x200809 0x220000000082 :=
  nodePacked 37 2 false
    [(0x7fde59defbde7354, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x20000000000420, .force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 25 29 (.force 13 49 (.force 15 26 (.force 12 14 (.fork 8 4 59))))))))))),
    (0x8000, .force 53 5 (.force 63 42 (.force 48 58 (.force 33 18 (.force 32 16 (.force 35 34 (.force 43 23 (.force 59 27 (.fork 51 19 55))))))))),
    (0x1800104010000, .force 5 53 (.force 10 15 (.force 8 9 (.force 4 12 (.force 55 38 (.force 63 42 (.force 43 23 (.fork 59 27 51)))))))),
    (0x40000000000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 43 23 (.force 27 59 (.force 25 24 (.force 17 29 (.fork 51 34 39)))))))))),
    (0x8000000000000000, .force 5 53 (.force 15 10 (.force 48 26 (.force 18 33 (.force 16 32 (.force 17 19 (.force 25 29 (.force 13 49 (.force 12 14 (.fork 51 34 38))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_220200000002 : Winning 29 0x200809 0x220200000002 :=
  nodePacked 37 2 false
    [(0xffddddddffdd7354, .force 5 53 (.fork 15 7 10)),
    (0x20000000008020, .force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 17 34 (.force 25 29 (.force 38 12 (.force 39 36 (.fork 35 19 47))))))))),
    (0x80, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x400, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 7 26)))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_104400009_400040000000444,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_104400009_400040000004404,
     True.intro⟩

public theorem win_200809_222000000002 : Winning 29 0x200809 0x222000000002 :=
  nodePacked 33 2 false
    [(0x7fee59dc3b9a7774, .force 48 18 (.force 16 32 (.force 15 7 (.force 31 26 (.fork 63 42 47))))),
    (0x10800000408080, .force 48 18 (.force 32 16 (.force 34 35 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 51 17 55))))))),
    (0x1000144050000, .force 15 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0x8000040080000000, .force 18 48 (.force 15 7 (.force 10 5 (.force 9 8 (.force 6 12 (.force 2 14 (.force 34 50 (.force 51 17 (.fork 35 19 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_420000000082 : Winning 29 0x200809 0x420000000082 :=
  nodePacked 48 2 false
    [(0x7bfe39de5bde6354, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x400802024009420, .force 33 18 (.force 32 16 (.force 34 35 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 51 17 55))))))),
    (0x180010000, .force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))),
    (0x8000040000000000, .force 18 33 (.force 16 32 (.force 26 31 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_420000008002 : Winning 29 0x200809 0x420000008002 :=
  nodePacked 12 2 false
    [(0xffffbdffffdf60a4, .force 8 4 (.fork 9 6 10)),
    (0x110, .force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 17 34 (.force 38 25 (.force 19 35 (.force 16 18 (.force 26 31 (.force 50 14 (.fork 48 32 49))))))))))),
    (0x640, .force 42 63 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_820000000082 : Winning 29 0x200809 0x820000000082 :=
  nodePacked 12 2 false
    [(0xffff7dffffdfe004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_1020000000082 : Winning 29 0x200809 0x1020000000082 :=
  nodePacked 12 2 false
    [(0xfffefdffffdfe004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_1020000800002 : Winning 29 0x200809 0x1020000800002 :=
  nodePacked 12 2 false
    [(0xfffefdffff5fe0a4, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 15 7 (.force 13 14 (.force 63 42 (.force 29 46 (.force 31 47 (.force 30 28 (.fork 45 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_2020000000082 : Winning 29 0x200809 0x2020000000082 :=
  nodePacked 51 2 false
    [(0x7775f17df75df774, .force 63 42 (.force 43 23 (.fork 59 27 55))),
    (0x8880088208800000, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 9 6 10))))),
    (0x40000000000, .force 19 35 (.force 17 34 (.force 16 18 (.force 25 29 (.force 22 28 (.force 31 26 (.fork 23 20 27)))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_40000014044,
     True.intro⟩

public theorem win_200809_4020000000082 : Winning 29 0x200809 0x4020000000082 :=
  nodePacked 12 2 false
    [(0xfffbfdffffdfe004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_4020000008002 : Winning 29 0x200809 0x4020000008002 :=
  nodePacked 12 2 false
    [(0xfffbfdffffdf60a4, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 63 42 (.force 29 46 (.force 43 23 (.force 59 27 (.force 51 55 (.fork 17 25 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_8020000000082 : Winning 29 0x200809 0x8020000000082 :=
  nodePacked 48 2 false
    [(0xff74dd500000f774, .force 18 33 (.force 16 32 (.force 26 31 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0x80000db3090000, .force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))),
    (0x220a240c60000, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.force 8 9 (.force 12 4 (.force 24 36 (.fork 25 27 59)))))))),
    (0xc100000, .force 18 33 (.force 16 32 (.force 17 19 (.force 29 25 (.force 63 42 (.force 12 46 (.force 9 6 (.fork 8 4 10))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_8020000008002 : Winning 29 0x200809 0x8020000008002 :=
  nodePacked 12 2 false
    [(0xfff7fd7ff7df60a4, .force 8 4 (.fork 9 6 10)),
    (0x10, .force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 27 59 (.force 24 26 (.force 48 36 (.force 8 10 (.force 58 53 (.force 16 32 (.force 20 28 (.fork 40 56 60))))))))))))),
    (0x240, .force 8 4 (.force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 27 59 (.force 24 26 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 48 32 36))))))))))),
    (0x500, .force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 27 59 (.force 26 24 (.force 16 31 (.force 48 32 (.force 53 58 (.force 37 5 (.force 18 33 (.force 49 13 (.force 22 30 (.force 28 19 (.force 60 44 (.fork 52 7 56)))))))))))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_8020008008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_8028000008002,
     True.intro⟩

public theorem win_200809_10020000000082 : Winning 29 0x200809 0x10020000000082 :=
  nodePacked 51 2 false
    [(0x7767f15ff71ff774, .force 63 42 (.force 43 23 (.fork 59 27 55))),
    (0x8880088008800000, .force 17 34 (.force 25 29 (.force 12 38 (.force 9 6 (.fork 8 4 10))))),
    (0x40000000000, .force 19 35 (.force 17 34 (.force 16 18 (.force 25 29 (.force 22 28 (.force 31 26 (.fork 23 20 27)))))))]
    [22, 37] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_40080210004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_40084010004,
     True.intro⟩

public theorem win_200809_20020000000082 : Winning 29 0x200809 0x20020000000082 :=
  nodePacked 12 2 false
    [(0xffdffdffffdfe004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_40020000000082 : Winning 29 0x200809 0x40020000000082 :=
  nodePacked 12 2 false
    [(0xffbffdffffdfe004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 43 23 (.force 59 27 (.force 29 46 (.force 25 17 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_80020000000082 : Winning 29 0x200809 0x80020000000082 :=
  nodePacked 51 2 false
    [(0x7777b93bdd5de664, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x404422021110, .force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.fork 27 15 59))))),
    (0x8800040000000000, .force 19 35 (.force 17 34 (.force 16 18 (.force 25 29 (.force 22 28 (.force 31 26 (.fork 23 20 27)))))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_40010110004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_40011010004,
     True.intro⟩

public theorem win_200809_80020000008002 : Winning 29 0x200809 0x80020000008002 :=
  nodePacked 12 2 false
    [(0xff7ffdffffdf60a4, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 27 59 (.force 26 24 (.force 31 16 (.force 28 30 (.force 19 22 (.fork 51 35 38))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_80020000800002 : Winning 29 0x200809 0x80020000800002 :=
  nodePacked 51 2 false
    [(0xff77a9b3dd5d6024, .force 7 15 (.force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 9 6 10)))))),
    (0x504c22021350, .force 15 7 (.force 39 27 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))),
    (0x40000008400, .force 19 35 (.force 17 34 (.force 16 18 (.force 25 29 (.force 28 22 (.force 26 31 (.fork 24 20 27)))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_40010110004,
     True.intro⟩

public theorem win_200809_80028000000002 : Winning 29 0x200809 0x80028000000002 :=
  nodePacked 23 2 false
    [(0x7f7ff17fff5ff7f4, .fork 63 42 43),
    (0x40000000000, .force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 43 47)))))),
    (0x80000000000, .force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0x8000000000000000, .force 15 7 (.force 5 10 (.force 22 20 (.force 37 53 (.force 48 26 (.force 18 33 (.force 16 32 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_80060000000002 : Winning 29 0x200809 0x80060000000002 :=
  nodePacked 51 2 false
    [(0x7777603777577774, .force 19 35 (.force 15 7 (.force 27 39 (.force 23 31 (.fork 43 59 63))))),
    (0x8000808080, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 25 29 (.force 24 27 (.fork 28 20 22))))))),
    (0x8800900888080000, .force 17 34 (.force 25 29 (.force 15 7 (.force 10 5 (.force 9 8 (.fork 12 6 38)))))),
    (0x4000000000, .force 35 19 (.force 34 17 (.force 33 32 (.force 15 7 (.force 5 10 (.force 37 53 (.fork 48 18 26)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_e0010000004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_70010000004,
     True.intro⟩

public theorem win_200809_100000000100082 : Winning 29 0x200809 0x100000000100082 :=
  nodePacked 12 2 false
    [(0xfeffffffffcfe004, .force 9 6 (.fork 8 4 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 43 23 (.force 59 27 (.force 17 25 (.fork 51 34 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_100000000100084 : Winning 29 0x200809 0x100000000100084 :=
  nodePacked 12 1 false
    [(0xfeffffffffcfa002, .force 9 6 (.fork 8 4 10)),
    (0x4770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_100000000400082 : Winning 29 0x200809 0x100000000400082 :=
  nodePacked 37 2 false
    [(0x7ede7bde7b9e7354, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000420, .force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 35 34 (.force 41 45 (.force 40 43 (.fork 44 36 38)))))))),
    (0x8000, .force 53 5 (.force 63 42 (.force 48 58 (.force 33 18 (.force 32 16 (.force 35 34 (.force 43 23 (.force 59 27 (.fork 51 19 55))))))))),
    (0x1800184010000, .force 5 53 (.force 10 15 (.force 8 9 (.force 4 12 (.force 55 38 (.force 63 42 (.force 43 23 (.fork 59 27 51)))))))),
    (0x40000000000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 27 19 (.force 25 24 (.force 17 29 (.fork 51 34 39)))))))))),
    (0x8000000000000000, .force 5 53 (.force 15 10 (.force 48 26 (.force 18 33 (.force 16 32 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_100000000408002 : Winning 29 0x200809 0x100000000408002 :=
  nodePacked 12 2 false
    [(0xfeffffffff9f60a4, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 17 34 (.fork 29 25 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_100020000000082 : Winning 29 0x200809 0x100020000000082 :=
  nodePacked 12 2 false
    [(0xfefffdffffdfe004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
