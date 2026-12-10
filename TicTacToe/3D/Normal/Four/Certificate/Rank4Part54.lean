module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_218001_8001000080000080 : Winning 29 0x218001 0x8001000080000080 :=
  nodePacked 12 1 false
    [(0x6a4e, .force 4 8 (.force 38 55 (.force 51 25 (.force 39 27 (.force 37 36 (.fork 5 10 53)))))),
    (0x10, .force 5 10 (.force 13 14 (.force 1 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))),
    (0x420, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 51 25 (.force 17 34 (.force 18 19 (.force 22 30 (.force 54 6 (.force 60 57 (.fork 20 23 40))))))))))),
    (0x7bdeffff7fde0000, .force 8 4 (.force 14 13 (.force 10 5 (.force 6 2 (.fork 9 3 11)))))]
    [8, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_218009_8001000080002004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_218009_8021000080002000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_218009_8401000080002000,
     True.intro⟩

public theorem win_218001_8001008080000000 : Winning 29 0x218001 0x8001008080000000 :=
  nodePacked 20 1 false
    [(0x6b5ed67f20007f76, .force 22 23 (.force 60 40 (.force 30 45 (.force 18 26 (.force 19 17 (.fork 28 24 25)))))),
    (0x8008000cc80088, .force 5 10 (.force 28 24 (.force 60 40 (.force 12 44 (.force 13 14 (.force 1 9 (.force 45 30 (.fork 61 29 41)))))))),
    (0x200053060000, .force 22 23 (.force 60 40 (.force 3 41 (.force 7 11 (.force 37 52 (.fork 5 10 53)))))),
    (0x1000010000000000, .force 5 10 (.force 28 24 (.force 22 23 (.force 19 25 (.force 17 18 (.force 51 34 (.force 3 35 (.force 7 11 (.fork 37 52 53)))))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_238001_8021200080000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_238001_8401200080000000,
     True.intro⟩

public theorem win_218001_8020000080000080 : Winning 29 0x218001 0x8020000080000080 :=
  nodePacked 12 1 false
    [(0x400000000006f7e, .force 48 32 (.force 24 36 (.force 26 37 (.force 25 27 (.force 17 29 (.fork 51 34 38)))))),
    (0x7bdeffff7fde0000, .force 8 4 (.force 14 13 (.force 10 5 (.force 6 2 (.fork 9 3 11)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_218009_8021000080002000,
     True.intro⟩

public theorem win_218001_8020008080000000 : Winning 29 0x218001 0x8020008080000000 :=
  nodePacked 20 1 false
    [(0x6eceee6e6ece6eee, .force 48 32 (.force 60 40 (.force 52 56 (.force 36 4 (.fork 24 12 28))))),
    (0x1110111000001110, .force 28 24 (.force 22 23 (.force 19 25 (.force 18 17 (.force 26 30 (.fork 48 32 37)))))),
    (0x111000000, .force 5 10 (.force 60 40 (.force 22 23 (.force 3 41 (.force 7 11 (.force 4 6 (.fork 52 36 37)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_238001_8021200080000000,
     True.intro⟩

public theorem win_221001_800000002000048 : Winning 29 0x221001 0x800000002000048 :=
  nodePacked 48 1 false
    [(0x775673de795c6b96, .force 42 63 (.force 32 16 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0x100010020, .force 4 8 (.force 42 63 (.force 36 24 (.force 20 52 (.force 38 55 (.force 51 34 (.force 37 39 (.force 50 49 (.fork 26 14 15))))))))),
    (0x80a88c2084808400, .force 8 4 (.force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221001_8000000020040010 : Winning 29 0x221001 0x8000000020040010 :=
  nodePacked 48 1 false
    [(0x7ff0ff0bd8d90fee, .force 36 24 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.fork 37 15 39)))))),
    (0x200a00400e000, .force 16 32 (.force 24 36 (.force 20 28 (.force 22 23 (.force 51 34 (.force 38 25 (.force 54 6 (.fork 60 40 57)))))))),
    (0xc005403000000, .force 16 32 (.force 26 31 (.force 15 37 (.force 5 10 (.force 13 14 (.force 1 9 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221001_8000000020040100 : Winning 29 0x221001 0x8000000020040100 :=
  nodePacked 48 1 false
    [(0x77f0fb9a59d88efe, .force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.fork 16 31 32))))),
    (0x180012000, .force 36 24 (.force 51 34 (.force 50 49 (.force 38 25 (.force 37 39 (.fork 26 14 15)))))),
    (0x806042004004000, .force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.force 4 52 (.force 38 55 (.fork 51 25 34))))))),
    (0x8004402000000, .force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.force 52 4 (.force 22 23 (.force 37 7 (.force 5 53 (.fork 15 10 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221001_8000000022040000 : Winning 29 0x221001 0x8000000022040000 :=
  nodePacked 48 1 false
    [(0x6eeefeeeccc8eeee, .force 16 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x1110011001100110, .force 16 32 (.force 26 31 (.force 51 34 (.force 50 49 (.force 14 38 (.fork 15 13 37)))))),
    (0x110010000, .force 4 8 (.force 38 55 (.force 36 24 (.force 37 39 (.force 5 53 (.fork 15 10 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221001_8000000420040000 : Winning 29 0x221001 0x8000000420040000 :=
  nodePacked 37 1 false
    [(0x40300020200e642, .force 53 5 (.force 4 8 (.force 55 38 (.force 52 54 (.force 22 7 (.fork 20 23 36)))))),
    (0x7bd8ffd9ddd90998, .force 5 53 (.force 15 10 (.force 13 14 (.force 49 25 (.fork 1 9 33))))),
    (0x20000000000020, .force 4 8 (.force 38 55 (.force 36 39 (.force 48 24 (.force 26 15 (.fork 16 31 32))))))]
    [2, 50] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_601003_2022040000000004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_601003_2202040000000004,
     True.intro⟩

public theorem win_221001_8000004020040000 : Winning 29 0x221001 0x8000004020040000 :=
  nodePacked 5 1 false
    [(0x8602, .force 4 8 (.force 7 6 (.force 37 53 (.force 22 52 (.force 20 23 (.force 51 34 (.force 60 40 (.force 28 44 (.force 19 25 (.fork 3 35 41)))))))))),
    (0x4044, .force 8 4 (.force 10 15 (.force 9 11 (.force 1 13 (.force 33 49 (.force 37 53 (.fork 41 45 61))))))),
    (0x998, .force 15 10 (.force 13 14 (.force 37 53 (.force 49 25 (.fork 1 9 33))))),
    (0x7fffffbfdfd92000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221001_8008000020040000 : Winning 29 0x221001 0x8008000020040000 :=
  nodePacked 5 1 false
    [(0xee0a, .force 37 53 (.force 4 8 (.force 55 38 (.force 7 6 (.force 22 52 (.fork 23 20 39)))))),
    (0x7777ffffdfd90004, .force 15 10 (.force 4 8 (.force 6 7 (.force 13 14 (.fork 9 1 3))))),
    (0x1d0, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 36 24 (.force 38 39 (.force 42 47 (.force 34 46 (.force 35 33 (.fork 44 40 41))))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221021_8088000020040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221021_8808000020040000,
     True.intro⟩

public theorem win_221001_8080000020040000 : Winning 29 0x221001 0x8080000020040000 :=
  nodePacked 5 1 false
    [(0x800000000006bda, .force 51 34 (.force 15 10 (.force 38 25 (.force 39 27 (.fork 37 36 53))))),
    (0x8404, .force 4 8 (.force 7 6 (.force 37 53 (.force 52 22 (.force 36 20 (.force 38 39 (.fork 51 25 34))))))),
    (0x7777ffffdfd90000, .force 15 10 (.force 4 8 (.force 13 14 (.force 9 1 (.fork 6 3 7)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221021_8088000020040000,
     True.intro⟩

public theorem win_224001_20000444 : Winning 29 0x224001 0x20000444 :=
  nodePacked 26 1 false
    [(0xff73ffbbd9d9a0aa, .force 38 50 (.force 4 55 (.force 12 8 (.fork 51 25 34)))),
    (0x8c004402041b10, .force 16 31 (.force 48 32 (.force 37 15 (.force 63 42 (.fork 53 5 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224001_40000000444 : Winning 29 0x224001 0x40000000444 :=
  nodePacked 22 1 false
    [(0xfbfffbff4000bbba, .force 23 20 (.force 25 29 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0x99090000, .force 51 34 (.force 20 23 (.force 60 40 (.force 57 54 (.force 25 29 (.fork 41 3 9)))))),
    (0x20040000, .force 20 23 (.force 34 51 (.force 60 40 (.force 41 3 (.force 1 61 (.force 33 49 (.force 35 32 (.force 44 38 (.force 12 28 (.force 15 13 (.fork 45 30 37))))))))))),
    (0x900000, .force 51 34 (.force 25 29 (.force 38 12 (.force 4 55 (.force 26 50 (.force 18 30 (.fork 16 19 31))))))),
    (0x2000000, .force 20 23 (.force 34 51 (.force 60 40 (.force 41 3 (.force 1 61 (.force 33 49 (.force 35 32 (.force 37 45 (.force 38 44 (.force 36 39 (.fork 4 52 55)))))))))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_624001_40004000444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_624001_400040000000444,
     True.intro⟩

public theorem win_224001_4000400040001000 : Winning 29 0x224001 0x4000400040001000 :=
  nodePacked 26 1 false
    [(0x3333bbbbbb9dafea, .force 63 42 (.force 38 50 (.force 55 4 (.fork 51 34 59)))),
    (0x8cc004400400014, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8400040000000000, .force 29 25 (.force 16 31 (.force 18 19 (.force 48 32 (.force 3 33 (.force 2 1 (.fork 50 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224001_4000400042000000 : Winning 29 0x224001 0x4000400042000000 :=
  nodePacked 26 1 false
    [(0x3333bbbbb9d9bfea, .force 51 34 (.force 38 50 (.force 55 4 (.fork 63 42 59)))),
    (0xc004400040004, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8cc0040000000010, .force 16 31 (.force 18 19 (.force 50 38 (.fork 34 2 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224001_4000400050000000 : Winning 29 0x224001 0x4000400050000000 :=
  nodePacked 12 1 false
    [(0xbff7bbbb0dddaffe, .force 51 34 (.fork 25 29 38)),
    (0x8044402000000, .force 8 4 (.force 15 13 (.force 10 5 (.force 9 11 (.fork 6 2 3))))),
    (0x80000000, .force 29 25 (.force 8 4 (.force 15 13 (.force 10 5 (.force 9 11 (.fork 6 2 3))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_225001_4000400070000000,
     True.intro⟩

public theorem win_224001_4000400060000000 : Winning 29 0x224001 0x4000400060000000 :=
  nodePacked 12 1 false
    [(0xbf77bfbb0dddaeee, .force 4 8 (.force 38 55 (.fork 51 25 34))),
    (0x88004402000110, .force 15 13 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))]
    [28, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_225001_4000400070000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_225001_40004000e0000000,
     True.intro⟩

public theorem win_224001_40004000c0000000 : Winning 29 0x224001 0x40004000c0000000 :=
  nodePacked 12 1 false
    [(0xbff7bbbb0dddaffe, .force 51 34 (.fork 25 29 38)),
    (0x8044402000000, .force 8 4 (.force 15 13 (.force 10 5 (.force 9 11 (.fork 6 2 3))))),
    (0x10000000, .force 29 25 (.force 8 4 (.force 15 13 (.force 10 5 (.force 9 11 (.fork 6 2 3))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_225001_40004000e0000000,
     True.intro⟩

public theorem win_224001_4000400440000000 : Winning 29 0x224001 0x4000400440000000 :=
  nodePacked 38 1 false
    [(0xbf77bfbb9dddaeee, .force 4 55 (.force 12 8 (.fork 25 29 51))),
    (0x88000022001110, .force 63 42 (.force 26 50 (.force 31 16 (.force 15 47 (.force 5 10 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224001_4000404040000000 : Winning 29 0x224001 0x4000404040000000 :=
  nodePacked 12 1 false
    [(0x7ffbbbf9dddaeee, .force 42 63 (.force 8 4 (.fork 25 29 59))),
    (0x110, .force 15 13 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0xb800040022000000, .force 34 51 (.force 8 4 (.force 15 13 (.force 10 5 (.force 9 11 (.fork 6 2 3))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224001_4000440040000000 : Winning 29 0x224001 0x4000440040000000 :=
  nodePacked 1 2 false
    [(0xd0009000d0008, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.fork 25 13 29))))),
    (0xbff0bbf0bf90bff0, .force 34 51 (.force 33 49 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x2000200400000, .force 2 3 (.force 10 6 (.force 5 15 (.force 9 13 (.force 41 61 (.fork 25 29 57))))))]
    [2, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224003_4000440040000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224003_4000440440000000,
     True.intro⟩

public theorem win_224001_4008400040000000 : Winning 29 0x224001 0x4008400040000000 :=
  nodePacked 12 1 false
    [(0x37f7bbff0dddaeee, .force 8 4 (.force 25 29 (.fork 42 59 63))),
    (0x110, .force 15 13 (.force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))),
    (0x88000400b2000000, .force 8 4 (.force 15 13 (.force 10 5 (.force 9 11 (.fork 6 2 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224001_c000400040000000 : Winning 29 0x224001 0xc000400040000000 :=
  nodePacked 12 1 false
    [(0xff7bbbb9dddaffe, .force 51 34 (.fork 25 29 38)),
    (0x8044422000000, .force 8 4 (.force 15 13 (.force 10 5 (.force 9 11 (.fork 6 2 3)))))]
    [60, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_225001_d000400040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_225001_e000400040000000,
     True.intro⟩

public theorem win_224008_4004004000001 : Winning 29 0x224008 0x4004004000001 :=
  nodePacked 63 1 false
    [(0xefba0b7990da7f6, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.force 46 30 (.fork 29 12 25)))))),
    (0x100090800900800, .force 29 25 (.force 12 46 (.force 13 15 (.force 61 45 (.force 41 1 (.fork 60 22 62)))))),
    (0x440000001000, .force 23 43 (.force 25 29 (.force 22 20 (.force 19 28 (.force 51 35 (.force 55 59 (.force 39 7 (.fork 27 15 31)))))))),
    (0x7000120040400000, .force 43 23 (.force 29 25 (.force 12 46 (.force 15 13 (.force 11 7 (.force 47 31 (.force 27 59 (.fork 39 35 51)))))))),
    (0x2000000, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.force 42 2 (.force 30 46 (.force 15 45 (.force 47 31 (.force 37 32 (.fork 7 11 52)))))))))),
    (0x20000000, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.force 42 2 (.force 30 46 (.force 15 45 (.force 13 12 (.force 47 31 (.force 37 32 (.fork 7 11 52)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004004000002 : Winning 29 0x224008 0x4004004000002 :=
  nodePacked 12 0 false
    [(0x400040ef5, .force 29 25 (.force 46 63 (.force 30 62 (.force 28 31 (.force 60 44 (.fork 15 13 45)))))),
    (0xfffbffbbfbd90100, .force 6 9 (.force 10 2 (.force 15 13 (.force 5 0 (.fork 7 4 11))))),
    (0xa000, .force 29 25 (.force 63 46 (.force 23 43 (.force 22 20 (.force 42 0 (.force 62 2 (.fork 60 41 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004004000004 : Winning 29 0x224008 0x4004004000004 :=
  nodePacked 22 0 false
    [(0x1081d08d0980801, .force 41 60 (.force 1 61 (.force 49 33 (.force 25 29 (.force 13 37 (.fork 9 5 57)))))),
    (0xeef3e0b30901b7f2, .force 20 23 (.force 25 29 (.force 19 28 (.force 60 41 (.force 0 40 (.fork 51 34 35)))))),
    (0x2000000, .force 23 20 (.force 63 43 (.force 41 60 (.force 1 61 (.force 33 49 (.force 37 45 (.force 53 5 (.fork 48 18 58)))))))),
    (0x20000000, .force 23 20 (.force 63 43 (.force 0 42 (.force 41 60 (.force 1 61 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35))))))))),
    (0x20000000000, .force 23 20 (.force 25 29 (.force 19 28 (.force 63 43 (.force 42 0 (.force 59 8 (.fork 51 35 55))))))),
    (0x1000000000000000, .force 23 20 (.force 25 29 (.force 19 28 (.force 51 35 (.force 63 43 (.fork 0 34 42))))))]
    [18, 34] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_100020002000a,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_3000200020008,
     True.intro⟩

public theorem win_224008_4004004000010 : Winning 29 0x224008 0x4004004000010 :=
  nodePacked 41 0 false
    [(0xddf9dd9dd9dd9dc5, .force 1 61 (.force 25 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2000000000000002, .force 25 29 (.force 22 60 (.force 23 20 (.force 19 28 (.force 63 43 (.force 51 35 (.fork 0 34 42))))))),
    (0x202202222002220, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004004000020 : Winning 29 0x224008 0x4004004000020 :=
  nodePacked 63 0 false
    [(0x40000000007, .force 23 43 (.force 25 29 (.force 22 20 (.force 19 28 (.force 51 35 (.force 55 59 (.force 39 7 (.fork 27 15 31)))))))),
    (0x4ffbf0bffb0dbfd0, .force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.fork 0 2 42))))),
    (0x30000b0000d00000, .force 0 42 (.force 29 25 (.force 34 51 (.force 12 46 (.force 2 1 (.fork 6 9 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004004000040 : Winning 29 0x224008 0x4004004000040 :=
  nodePacked 22 0 false
    [(0xd0000900005, .force 41 60 (.force 25 29 (.force 9 57 (.force 1 61 (.force 49 33 (.fork 13 5 37)))))),
    (0x2000020000000002, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.force 46 30 (.fork 29 12 25)))))),
    (0x4ffbf0bffb0dbfb0, .force 41 60 (.force 23 20 (.force 1 61 (.force 63 43 (.fork 0 2 42))))),
    (0x9000000000000000, .force 25 29 (.force 19 28 (.force 18 16 (.force 51 35 (.force 0 34 (.force 1 2 (.fork 33 48 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004004000080 : Winning 29 0x224008 0x4004004000080 :=
  nodePacked 41 0 false
    [(0xddf9dd9dd9dd9d55, .force 1 61 (.force 25 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2000000000000002, .force 25 29 (.force 22 60 (.force 23 20 (.force 19 28 (.force 63 43 (.force 51 35 (.fork 0 34 42))))))),
    (0x202202222002220, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004004000100 : Winning 29 0x224008 0x4004004000100 :=
  nodePacked 41 0 false
    [(0x90000d0000d00005, .force 1 61 (.force 25 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2000000000000002, .force 25 29 (.force 22 60 (.force 23 20 (.force 19 28 (.force 63 43 (.force 51 35 (.fork 0 34 42))))))),
    (0x4ffbf0bffb0dbef0, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004004000200 : Winning 29 0x224008 0x4004004000200 :=
  nodePacked 0 1 false
    [(0x6, .force 25 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 51 34 35)))))),
    (0xfff0ffb0b998adf0, .force 1 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0xb000f42051000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x400000, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004004000400 : Winning 29 0x224008 0x4004004000400 :=
  nodePacked 22 0 false
    [(0x3000020000000003, .force 23 20 (.force 29 25 (.force 63 43 (.force 12 46 (.force 15 13 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))))),
    (0x8000090000900004, .force 41 60 (.force 25 29 (.force 9 57 (.force 12 6 (.force 13 15 (.fork 1 5 61)))))),
    (0x4bfbf0bffb0dbbf0, .force 41 60 (.force 23 20 (.force 1 61 (.force 63 43 (.fork 0 2 42)))))]
    [42, 58] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_9000200080008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_1000a00080008,
     True.intro⟩

public theorem win_224008_4004004000800 : Winning 29 0x224008 0x4004004000800 :=
  nodePacked 41 0 false
    [(0xddd9fd9dd9dd95d5, .force 25 29 (.force 9 57 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x2000000000000002, .force 25 29 (.force 22 60 (.force 23 20 (.force 19 28 (.force 63 43 (.force 51 35 (.fork 0 34 42))))))),
    (0x222002222002220, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004004001000 : Winning 29 0x224008 0x4004004001000 :=
  nodePacked 51 0 false
    [(0x3000700040007, .force 19 35 (.force 25 29 (.force 22 28 (.force 23 20 (.force 63 43 (.force 55 59 (.force 39 7 (.fork 27 15 31)))))))),
    (0xfff0a9b0fbd0aff0, .force 19 35 (.force 18 16 (.force 0 34 (.force 1 2 (.fork 33 48 49))))),
    (0x120800090000, .force 0 34 (.force 2 1 (.force 10 6 (.force 15 5 (.force 39 27 (.force 42 63 (.force 22 62 (.force 23 20 (.fork 7 11 55))))))))),
    (0x440000000000, .force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.fork 0 2 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004004002000 : Winning 29 0x224008 0x4004004002000 :=
  nodePacked 63 0 false
    [(0x40400000005, .force 23 43 (.force 25 29 (.force 22 20 (.force 19 28 (.force 51 35 (.force 55 59 (.force 39 7 (.fork 27 15 31)))))))),
    (0xffbf0bbfb099ff2, .force 23 43 (.force 42 0 (.force 22 20 (.force 62 2 (.fork 60 41 61))))),
    (0x70000b0000d40000, .force 29 25 (.force 12 46 (.force 0 42 (.force 34 51 (.force 2 1 (.fork 6 9 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004004008000 : Winning 29 0x224008 0x4004004008000 :=
  nodePacked 51 0 false
    [(0x40400000001, .force 19 35 (.force 18 16 (.force 25 29 (.force 22 28 (.force 41 60 (.force 1 61 (.fork 33 48 49))))))),
    (0x2400300040006, .force 19 35 (.force 25 29 (.force 22 28 (.force 23 20 (.force 63 43 (.fork 0 34 42)))))),
    (0xfff0a990fbd03ff0, .force 19 35 (.force 18 16 (.force 0 34 (.force 1 2 (.fork 33 48 49))))),
    (0x120800090000, .force 25 29 (.force 0 34 (.force 2 1 (.force 6 10 (.force 12 9 (.force 8 4 (.fork 42 59 63)))))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_842000200001,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_8000842000000001,
     True.intro⟩

public theorem win_224008_4004004010000 : Winning 29 0x224008 0x4004004010000 :=
  nodePacked 41 0 false
    [(0xddd9fd9dd9dc9dd5, .force 25 29 (.force 9 57 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x2000000000000002, .force 29 25 (.force 22 60 (.force 23 20 (.force 63 43 (.force 12 46 (.force 6 9 (.force 2 10 (.fork 42 0 62)))))))),
    (0x222002222002220, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004004040000 : Winning 29 0x224008 0x4004004040000 :=
  nodePacked 22 0 false
    [(0x80000d0000900001, .force 25 29 (.force 41 60 (.force 9 57 (.force 12 6 (.force 13 15 (.fork 1 5 61)))))),
    (0x20000000002, .force 23 20 (.force 29 25 (.force 63 43 (.force 12 46 (.force 42 0 (.force 2 62 (.fork 6 9 10))))))),
    (0x4ffbf0bbfb09bff0, .force 41 60 (.force 23 20 (.force 1 61 (.force 63 43 (.fork 0 2 42))))),
    (0x3000000000000000, .force 25 29 (.force 19 28 (.force 51 35 (.force 0 34 (.force 2 1 (.fork 42 62 63))))))]
    [2, 34] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_100020002000a,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_300020000000a,
     True.intro⟩

public theorem win_224008_4004004080000 : Winning 29 0x224008 0x4004004080000 :=
  nodePacked 41 0 false
    [(0xddf9dd9dd9d59dd5, .force 1 61 (.force 25 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2000000000000002, .force 25 29 (.force 9 57 (.force 6 12 (.force 10 2 (.force 8 11 (.force 42 59 (.force 43 40 (.fork 63 0 23)))))))),
    (0x202202222002220, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004004100000 : Winning 29 0x224008 0x4004004100000 :=
  nodePacked 12 0 false
    [(0x400000e45, .force 15 13 (.force 29 25 (.force 46 63 (.force 30 62 (.force 28 31 (.fork 60 44 45)))))),
    (0xeffbfebbfbc90102, .force 6 9 (.force 10 2 (.force 15 13 (.force 5 0 (.fork 7 4 11))))),
    (0x100001000004a0b0, .force 6 9 (.force 2 10 (.force 29 25 (.force 63 46 (.fork 0 1 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004004400000 : Winning 29 0x224008 0x4004004400000 :=
  nodePacked 18 0 false
    [(0x100000002, .force 25 29 (.force 19 16 (.force 51 35 (.force 33 48 (.force 0 34 (.force 42 63 (.force 8 59 (.force 12 4 (.force 6 9 (.force 10 2 (.fork 15 5 13))))))))))),
    (0x4, .force 19 16 (.force 25 29 (.force 51 35 (.force 33 48 (.force 1 49 (.force 0 34 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))))))),
    (0xffb0ed90fb903fb0, .force 19 16 (.force 51 35 (.force 33 48 (.force 1 49 (.fork 0 2 34))))),
    (0x3002000008000, .force 19 16 (.force 29 25 (.force 51 35 (.force 0 34 (.force 2 1 (.force 6 10 (.force 12 9 (.fork 63 42 46)))))))),
    (0x400000000, .force 19 16 (.force 25 29 (.force 51 35 (.force 33 48 (.force 1 49 (.force 0 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))))))),
    (0x800000000, .force 16 19 (.force 25 29 (.force 48 33 (.force 0 32 (.force 34 51 (.force 2 1 (.force 6 10 (.force 12 9 (.force 24 36 (.force 8 4 (.fork 42 59 63))))))))))),
    (0x8120000000000, .force 16 19 (.force 25 29 (.force 48 33 (.force 0 32 (.force 2 1 (.force 6 10 (.force 12 9 (.force 8 4 (.fork 42 59 63)))))))))]
    [0, 6, 16, 19, 33, 54] (by decide +kernel)
    ⟨moveForcesPacked 19 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_214311000_1000083040009)),
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243002_1000200010009,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243002_1000200000209,
     moveForcesPacked 25 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_24b002_1000200004029),
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243002_2001000200000009,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243002_1000300000009,
     True.intro⟩

public theorem win_224008_4004004800000 : Winning 29 0x224008 0x4004004800000 :=
  nodePacked 0 1 false
    [(0x400440006, .force 42 63 (.force 25 29 (.force 8 59 (.force 12 4 (.force 15 13 (.force 10 5 (.fork 9 6 11))))))),
    (0xffbf0bbfb09bff0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xf0000f0000100000, .force 1 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004005000000 : Winning 29 0x224008 0x4004005000000 :=
  nodePacked 51 0 false
    [(0x440400000007, .force 19 35 (.force 25 29 (.force 22 28 (.force 41 60 (.force 9 57 (.force 12 6 (.force 15 13 (.force 27 39 (.fork 23 20 31))))))))),
    (0xfff0a9b0e0c0bff0, .force 19 35 (.force 18 16 (.force 0 34 (.force 1 2 (.fork 33 48 49))))),
    (0x3120b181d0000, .force 25 29 (.force 0 34 (.force 2 1 (.force 6 10 (.force 42 63 (.force 12 9 (.fork 8 4 59)))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_400842004000000,
     True.intro⟩

public theorem win_224008_4004006000000 : Winning 29 0x224008 0x4004006000000 :=
  nodePacked 51 0 false
    [(0x4, .force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 0 34 42))))))))),
    (0xfff0a9b0f0d0bff0, .force 19 35 (.force 18 16 (.force 0 34 (.force 1 2 (.fork 33 48 49))))),
    (0x3100b000d0000, .force 0 34 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x400000000, .force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 0 2 42))))))))),
    (0x20000000000, .force 0 34 (.force 42 63 (.force 2 1 (.force 10 6 (.force 15 5 (.force 27 39 (.force 22 62 (.force 23 20 (.fork 19 31 35))))))))),
    (0x440000000000, .force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 0 2 34)))))))))]
    [0, 1, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_8842004000000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_842004080000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_400842004000000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_842004000400,
     True.intro⟩

public theorem win_224008_400400c000000 : Winning 29 0x224008 0x400400c000000 :=
  nodePacked 51 0 false
    [(0x440400000007, .force 25 29 (.force 19 35 (.force 22 28 (.force 20 23 (.force 41 60 (.force 9 57 (.force 12 6 (.force 13 15 (.force 37 49 (.force 18 16 (.fork 33 45 48))))))))))),
    (0xfff0a9b0f0d0bff0, .force 19 35 (.force 18 16 (.force 0 34 (.force 1 2 (.fork 33 48 49))))),
    (0x3120b010d0000, .force 25 29 (.force 0 34 (.force 2 1 (.force 6 10 (.force 42 63 (.force 12 9 (.fork 8 4 59)))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_842004000400,
     True.intro⟩

public theorem win_224008_4004014000000 : Winning 29 0x224008 0x4004014000000 :=
  nodePacked 41 0 false
    [(0xddd9fd9d09dd9dd5, .force 25 29 (.force 9 57 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x2000000000000002, .force 22 60 (.force 23 20 (.force 63 43 (.force 29 25 (.force 12 46 (.force 6 9 (.force 2 10 (.fork 42 0 62)))))))),
    (0x2220022e2002220, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004024000000 : Winning 29 0x224008 0x4004024000000 :=
  nodePacked 0 1 false
    [(0x4, .force 34 51 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 33 49 (.force 48 18 (.fork 32 16 35))))))))),
    (0xfff0bb91dbd03ff0, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0xb002e000d8000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x440000000000, .force 1 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224009_4004024000002,
     True.intro⟩

public theorem win_224008_4004044000000 : Winning 29 0x224008 0x4004044000000 :=
  nodePacked 22 0 false
    [(0xd0400940005, .force 25 29 (.force 41 60 (.force 9 57 (.force 12 6 (.force 1 61 (.fork 13 5 15)))))),
    (0xffbf0bbbb09bff2, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61))))),
    (0x20000000000, .force 23 20 (.force 29 25 (.force 63 43 (.force 12 46 (.force 42 0 (.force 2 62 (.fork 6 9 10))))))),
    (0x1000000000000000, .force 23 20 (.force 29 25 (.force 63 43 (.force 12 46 (.force 6 9 (.force 2 10 (.fork 42 0 62))))))),
    (0xe000000000000000, .force 20 23 (.force 25 29 (.force 60 41 (.force 0 40 (.force 51 34 (.fork 19 28 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004084000000 : Winning 29 0x224008 0x4004084000000 :=
  nodePacked 41 0 false
    [(0x90000d0000d00005, .force 25 29 (.force 9 57 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x2000000000000002, .force 22 60 (.force 23 20 (.force 63 43 (.force 29 25 (.force 12 46 (.force 6 9 (.force 2 10 (.fork 42 0 62)))))))),
    (0x4ffbf0bf7b0dbff0, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004104000000 : Winning 29 0x224008 0x4004104000000 :=
  nodePacked 41 0 false
    [(0xddd9fd9cd9dd9dd5, .force 25 29 (.force 9 57 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x2000000000000002, .force 25 29 (.force 22 60 (.force 23 20 (.force 19 28 (.force 63 43 (.force 51 35 (.fork 0 34 42))))))),
    (0x222002222002220, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004204000000 : Winning 29 0x224008 0x4004204000000 :=
  nodePacked 41 0 false
    [(0x90000d0000d00005, .force 25 29 (.force 9 57 (.force 1 61 (.force 13 5 (.fork 12 6 15))))),
    (0x2000000000000002, .force 25 29 (.force 22 60 (.force 23 20 (.force 19 28 (.force 63 43 (.force 51 35 (.fork 0 34 42))))))),
    (0x4ffbf0bdfb0dbff0, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004404000000 : Winning 29 0x224008 0x4004404000000 :=
  nodePacked 22 0 false
    [(0x8000090000900001, .force 41 60 (.force 25 29 (.force 9 57 (.force 12 6 (.force 13 15 (.fork 1 5 61)))))),
    (0x2000020000000002, .force 23 20 (.force 29 25 (.force 63 43 (.force 12 46 (.force 42 0 (.force 2 62 (.fork 6 9 10))))))),
    (0x4ffbb0bbfb09bff0, .force 23 20 (.force 63 43 (.force 41 60 (.force 1 61 (.fork 0 2 42))))),
    (0x1000000000000000, .force 23 20 (.force 25 29 (.force 19 28 (.force 51 35 (.force 63 43 (.force 59 55 (.fork 42 0 8)))))))]
    [2, 18, 42, 46] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_3000200020008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_300020000000a,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_b000200000008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_7000200000008,
     True.intro⟩

public theorem win_224008_4004804000000 : Winning 29 0x224008 0x4004804000000 :=
  nodePacked 41 0 false
    [(0xddd9fd95d9dd9dd5, .force 25 29 (.force 9 57 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x2000000000000002, .force 29 25 (.force 22 60 (.force 23 20 (.force 63 43 (.force 12 46 (.force 6 9 (.force 2 10 (.fork 42 0 62)))))))),
    (0x222002222002220, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4005004000000 : Winning 29 0x224008 0x4005004000000 :=
  nodePacked 51 0 false
    [(0x440400000007, .force 19 35 (.force 25 29 (.force 22 28 (.force 23 20 (.force 63 43 (.force 55 59 (.force 39 7 (.fork 27 15 31)))))))),
    (0xfff0a900fbd0bff0, .force 19 35 (.force 18 16 (.force 0 34 (.force 1 2 (.fork 33 48 49))))),
    (0x3120b000d0000, .force 25 29 (.force 0 34 (.force 2 1 (.force 6 10 (.force 42 63 (.force 12 9 (.fork 8 4 59)))))))]
    [37, 39] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_20842000200000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_20842000000020,
     True.intro⟩

public theorem win_224008_4006004000000 : Winning 29 0x224008 0x4006004000000 :=
  nodePacked 51 0 false
    [(0x440400000007, .force 19 35 (.force 25 29 (.force 22 28 (.force 23 20 (.force 63 43 (.force 55 59 (.force 39 7 (.fork 27 15 31)))))))),
    (0xfff0a900fbd03ff0, .force 19 35 (.force 18 16 (.force 0 34 (.force 1 2 (.fork 33 48 49))))),
    (0x2120b000d0000, .force 25 29 (.force 0 34 (.force 2 1 (.force 6 10 (.force 42 63 (.force 8 59 (.fork 12 4 9)))))))]
    [15, 36, 39, 48] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_842000200001,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_20842000200000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_842000200020,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_8000842000200000,
     True.intro⟩

public theorem win_224008_400c004000000 : Winning 29 0x224008 0x400c004000000 :=
  nodePacked 51 0 false
    [(0x400000005, .force 19 35 (.force 25 29 (.force 22 28 (.force 41 60 (.force 1 61 (.force 33 49 (.fork 18 16 48))))))),
    (0x20000000002, .force 35 19 (.force 25 29 (.force 0 34 (.force 42 63 (.force 8 59 (.force 12 4 (.force 15 13 (.force 11 7 (.fork 9 6 10))))))))),
    (0xfff06500fbd03ff0, .force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.fork 0 2 34))))),
    (0x3980b000d8000, .force 29 25 (.force 0 34 (.force 2 1 (.force 6 10 (.force 12 9 (.fork 63 42 46))))))]
    [36, 37] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_20842000000020,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_842000200020,
     True.intro⟩

public theorem win_224008_4014004000000 : Winning 29 0x224008 0x4014004000000 :=
  nodePacked 41 0 false
    [(0xddd9fc9dd9dd9dd5, .force 25 29 (.force 9 57 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x2000000000000002, .force 25 29 (.force 22 60 (.force 19 28 (.force 51 35 (.force 23 20 (.force 0 34 (.fork 63 42 43))))))),
    (0x222002222002220, .force 22 60 (.force 1 61 (.force 23 20 (.force 0 2 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4044004000000 : Winning 29 0x224008 0x4044004000000 :=
  nodePacked 22 0 false
    [(0x3003000300041003, .force 23 20 (.force 25 29 (.force 19 28 (.force 51 35 (.force 63 43 (.force 55 59 (.force 39 7 (.fork 27 15 31)))))))),
    (0xcae0a99808802bf4, .force 25 29 (.force 19 28 (.force 18 16 (.force 33 48 (.force 41 60 (.fork 1 49 61)))))),
    (0x1101020f1188000, .force 41 60 (.force 1 61 (.force 0 2 (.force 34 51 (.force 33 49 (.force 48 18 (.fork 32 16 35))))))),
    (0x8000002010000, .force 23 20 (.force 63 43 (.force 41 60 (.force 1 61 (.force 33 49 (.force 48 18 (.force 37 45 (.fork 53 5 58)))))))),
    (0x20000000000, .force 25 29 (.force 19 28 (.force 18 16 (.force 33 48 (.force 49 1 (.force 37 13 (.force 7 52 (.force 5 53 (.force 6 4 (.force 10 2 (.fork 15 0 11)))))))))))]
    [10, 34, 46, 58] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_9000200080008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_b000200000008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_d000200000008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_9000a00000008,
     True.intro⟩

public theorem win_224008_4084004000000 : Winning 29 0x224008 0x4084004000000 :=
  nodePacked 0 1 false
    [(0x400006, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 15 13 (.force 11 7 (.fork 9 6 10))))))),
    (0xbbbf0bffb0dbff0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf440070000900000, .force 1 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4104004000000 : Winning 29 0x224008 0x4104004000000 :=
  nodePacked 41 0 false
    [(0xddd9ed9dd9dd9dd5, .force 25 29 (.force 9 57 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x2000000000000002, .force 25 29 (.force 9 57 (.force 6 12 (.force 10 2 (.force 8 11 (.force 42 59 (.force 63 0 (.fork 43 23 40)))))))),
    (0x222002222002220, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4204004000000 : Winning 29 0x224008 0x4204004000000 :=
  nodePacked 0 1 false
    [(0x2002e00040006, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 11 10 (.fork 15 7 13))))))),
    (0xfff09b91fbd03ff0, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x9440000098000, .force 1 2 (.force 25 29 (.force 49 33 (.force 37 13 (.force 61 41 (.fork 53 5 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4404004000000 : Winning 29 0x224008 0x4404004000000 :=
  nodePacked 0 1 false
    [(0x6, .force 25 29 (.force 34 51 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 31 27 (.force 15 47 (.force 12 13 (.force 9 6 (.fork 41 57 60))))))))))),
    (0xffbb1bbfb09bff0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x400440000, .force 42 63 (.force 2 1 (.force 6 10 (.force 12 9 (.force 8 4 (.fork 25 29 59)))))),
    (0xf0000e0000900000, .force 34 51 (.force 1 2 (.force 33 49 (.force 48 18 (.fork 32 16 35)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
