module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_222009_800800000d000 : Winning 28 0x222009 0x800800000d000 :=
  nodePacked 27 1 false
    [(0x22006200000666, .force 25 29 (.force 63 42 (.force 26 24 (.force 31 16 (.fork 23 19 43))))),
    (0xffd5ff1df5dd0990, .force 1 2 (.force 5 9 (.force 37 53 (.fork 49 25 33))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1444009_100100400b000,
     True.intro⟩

public theorem win_222009_2000200420000002 : Winning 28 0x222009 0x2000200420000002 :=
  nodePacked 48 2 false
    [(0xdffedff0dfd0dff4, .force 16 32 (.fork 18 19 33)),
    (0xb000d0000, .force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 52 7 (.fork 60 41 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009_2008200020000002 : Winning 28 0x222009 0x2008200020000002 :=
  nodePacked 48 2 false
    [(0xdff6dffcdfd0dff4, .force 16 32 (.fork 18 19 33)),
    (0x3000d0000, .force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 52 7 (.fork 60 41 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009_2008200020000004 : Winning 28 0x222009 0x2008200020000004 :=
  nodePacked 15 1 false
    [(0x5662, .force 63 42 (.force 23 43 (.force 31 47 (.force 19 27 (.fork 16 18 26))))),
    (0xdff7dfffdfdd0990, .force 5 10 (.force 9 1 (.fork 12 6 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009_2022002002000000 : Winning 28 0x222009 0x2022002002000000 :=
  nodePacked 57 1 false
    [(0x1220200000006, .force 51 34 (.force 60 54 (.force 20 40 (.force 23 22 (.fork 63 42 43))))),
    (0x9dcd8ddfd0ddff0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd400050000d00000, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009_2202002002000000 : Winning 28 0x222009 0x2202002002000000 :=
  nodePacked 53 1 false
    [(0x50dc59dcf9d0d8f6, .force 63 42 (.force 48 58 (.force 18 33 (.fork 16 19 32)))),
    (0x8d00840004000500, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x12003000d0000, .force 1 2 (.force 9 5 (.force 12 6 (.force 4 8 (.force 38 55 (.force 42 63 (.fork 34 46 51)))))))]
    [9, 41] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_101600011_1111010001000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_101600011_1001111000001000,
     True.intro⟩

public theorem win_223001_300020000000a : Winning 28 0x223001 0x300020000000a :=
  nodePacked 18 2 false
    [(0xfff0ffb9ddd9cff4, .force 25 29 (.fork 51 34 38)),
    (0x4422000000, .force 15 14 (.force 16 19 (.force 63 42 (.fork 31 26 47)))),
    (0x4000000000000, .force 51 34 (.fork 25 29 38))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_263001_b00020000000a,
     True.intro⟩

public theorem win_223001_3000200040002 : Winning 28 0x223001 0x3000200040002 :=
  nodePacked 3 2 false
    [(0xfff0ffb9ddd9cff4, .force 25 29 (.fork 51 34 38)),
    (0x4422000000, .force 4 8 (.force 6 9 (.force 5 7 (.fork 15 10 14))))]
    [50, 51] (by decide +kernel)
    ⟨moveForcesPacked 51 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_200c600088_9000d000800010),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_223009_b000200040002,
     True.intro⟩

public theorem win_223001_b000200000002 : Winning 28 0x223001 0xb000200000002 :=
  nodePacked 50 2 false
    [(0x7ff0bbfdddd9cff4, .force 29 25 (.fork 63 42 46)),
    (0x8000440022000000, .force 4 8 (.force 14 15 (.fork 38 26 55)))]
    [3, 18] (by decide +kernel)
    ⟨transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_180448008_90000000b0001,
     transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_180448008_10004000b0001,
     True.intro⟩

public theorem win_224003_4000440040000004 : Winning 28 0x224003 0x4000440040000004 :=
  nodePacked 22 3 false
    [(0x3008030000000008, .force 23 20 (.force 25 29 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0x8ff7b8fbbf0dbff0, .force 34 51 (.force 20 23 (.force 41 61 (.fork 60 3 40)))),
    (0x900000, .force 49 33 (.force 41 61 (.force 25 29 (.force 9 57 (.fork 13 5 37)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_624003_4000440440000004,
     True.intro⟩

public theorem win_224003_4000440440000000 : Winning 28 0x224003 0x4000440440000000 :=
  nodePacked 38 2 false
    [(0xbf77bbbb9d9daee8, .force 4 55 (.force 12 8 (.fork 25 29 51))),
    (0x80000002001110, .force 33 49 (.force 26 50 (.force 16 31 (.force 18 19 (.fork 3 2 48))))),
    (0x8000020400000, .force 2 3 (.force 4 55 (.force 10 6 (.force 15 5 (.fork 12 8 13)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_232001008_8000d000a0000,
     True.intro⟩

public theorem win_224009_474 : Winning 28 0x224009 0x474 :=
  nodePacked 7 1 false
    [(0xfff3ffbbddd90002, .force 15 11 (.force 25 29 (.force 51 34 (.fork 12 13 38)))),
    (0xc00442204bb00, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 33 49 (.fork 37 45 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224009_4d4 : Winning 28 0x224009 0x4d4 :=
  nodePacked 5 1 false
    [(0xddd5ff9bdddd0b02, .force 25 29 (.force 37 53 (.force 13 49 (.force 12 15 (.fork 51 34 38))))),
    (0x222200600000b000, .force 63 42 (.force 23 43 (.force 22 20 (.force 25 29 (.force 19 28 (.fork 51 34 35)))))),
    (0x8000422000000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.fork 33 45 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224009_b022 : Winning 28 0x224009 0xb022 :=
  nodePacked 9 2 false
    [(0x4dffd1ffdd0d0dd4, .force 63 42 (.force 25 29 (.force 23 43 (.force 41 57 (.fork 22 20 60))))),
    (0x3200280022d00000, .force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.force 50 38 (.fork 48 32 49)))))),
    (0x8000060000000000, .force 51 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 23 27 (.force 22 20 (.fork 25 28 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224009_b202 : Winning 28 0x224009 0xb202 :=
  nodePacked 5 2 false
    [(0xd000f840d0004, .force 25 29 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0x7ff029b07bd00dd0, .force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.force 50 38 (.fork 48 32 49)))))),
    (0x8002d64000000000, .force 51 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 23 27 (.force 22 20 (.fork 25 28 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224009_4004024000002 : Winning 28 0x224009 0x4004024000002 :=
  nodePacked 15 2 false
    [(0xfffbffbfdbdd0004, .force 11 7 (.force 10 5 (.force 9 8 (.fork 12 6 13)))),
    (0x3ff0, .force 51 34 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_225001_4000400070000000 : Winning 28 0x225001 0x4000400070000000 :=
  nodePacked 31 1 false
    [(0x1fff1bff0fdd0ffe, .force 15 13 (.fork 63 42 47)),
    (0xa000a4000000a000, .force 4 8 (.force 51 34 (.fork 38 25 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_225001_40004000e0000000 : Winning 28 0x225001 0x40004000e0000000 :=
  nodePacked 28 1 false
    [(0xbf77bfbb0dddaeee, .force 4 8 (.force 38 55 (.fork 51 25 34))),
    (0x88004400000110, .force 60 44 (.force 20 40 (.force 22 23 (.force 19 25 (.fork 16 18 24))))),
    (0x2000000, .force 4 8 (.force 60 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_225001_d000400040000000 : Winning 28 0x225001 0xd000400040000000 :=
  nodePacked 61 1 false
    [(0xff79bbb9ddd2ffe, .force 51 34 (.fork 25 29 38)),
    (0x8244422000000, .force 15 13 (.force 1 41 (.force 10 5 (.fork 2 3 6))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_110c00009_1001111000001000,
     True.intro⟩

public theorem win_225001_e000400040000000 : Winning 28 0x225001 0xe000400040000000 :=
  nodePacked 60 1 false
    [(0xff7bbbb9dddaffe, .force 51 34 (.fork 25 29 38)),
    (0x8044422000000, .force 8 4 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_225008_d004004000000 : Winning 28 0x225008 0xd004004000000 :=
  nodePacked 49 0 false
    [(0x2200000647, .force 15 13 (.force 29 25 (.force 7 11 (.force 46 63 (.force 30 62 (.force 28 31 (.fork 60 44 45))))))),
    (0xfff0ff9dfbdd29b0, .force 1 33 (.force 6 9 (.fork 2 0 10)))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_242400003_1000222004008000,
     True.intro⟩

public theorem win_225008_e004004000000 : Winning 28 0x225008 0xe004004000000 :=
  nodePacked 48 0 false
    [(0xf000d0405, .force 25 29 (.force 13 15 (.force 9 6 (.force 41 57 (.fork 1 5 61))))),
    (0x242, .force 18 33 (.force 16 19 (.force 0 32 (.force 63 42 (.fork 29 25 46))))),
    (0xfff0ffb0fbd0a9b0, .force 18 33 (.force 16 19 (.force 6 9 (.force 0 32 (.fork 2 1 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228003_8000020002010200 : Winning 28 0x228003 0x8000020002010200 :=
  nodePacked 57 2 false
    [(0x5dddddddfddc70dc, .force 5 10 (.force 49 33 (.fork 53 37 61))),
    (0x2022202200000d20, .force 51 34 (.force 27 39 (.force 60 54 (.force 20 40 (.force 23 22 (.force 19 31 (.fork 3 2 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228003_8200020002010000 : Winning 28 0x228003 0x8200020002010000 :=
  nodePacked 9 2 false
    [(0x7dfffdfffddc59dc, .fork 5 10 13),
    (0x2020, .force 3 2 (.force 11 7 (.force 8 10 (.fork 12 4 6)))),
    (0x400, .force 3 2 (.force 13 5 (.fork 12 6 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_7022 : Winning 28 0x228009 0x7022 :=
  nodePacked 9 2 false
    [(0x4dffd1ffdd0d0dd4, .force 63 42 (.force 25 29 (.force 41 57 (.force 23 43 (.fork 22 20 60))))),
    (0xb2002e0022d00000, .force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.fork 48 32 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_7404 : Winning 28 0x228009 0x7404 :=
  nodePacked 6 1 false
    [(0x8800444000000b32, .force 51 34 (.force 19 35 (.force 27 39 (.force 31 23 (.fork 16 18 26))))),
    (0x88000400000080, .force 63 42 (.force 31 47 (.force 23 43 (.force 19 27 (.fork 16 18 26))))),
    (0x7777bbbbffdd0000, .force 7 11 (.force 4 5 (.force 34 51 (.force 38 55 (.fork 42 46 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_40002000142 : Winning 28 0x228009 0x40002000142 :=
  nodePacked 59 2 false
    [(0xf7f7b33bf5dd7634, .force 51 34 (.force 27 39 (.fork 11 7 43))),
    (0x88008000880, .force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.fork 48 32 37))))),
    (0x8404400000000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 43 23 (.fork 11 7 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_1044420000000 : Winning 28 0x228009 0x1044420000000 :=
  nodePacked 46 1 false
    [(0x2000006, .force 7 11 (.force 5 10 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x800000000005ff0, .force 1 2 (.force 41 61 (.force 33 49 (.force 45 37 (.fork 60 22 30))))),
    (0xf7febbbbdddd2000, .force 11 7 (.force 10 5 (.force 9 8 (.force 2 1 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8000002011002 : Winning 28 0x228009 0x8000002011002 :=
  nodePacked 38 2 false
    [(0xff77ffbffddc6004, .force 7 11 (.force 5 10 (.fork 4 6 55))),
    (0x80000000000890, .force 5 10 (.force 37 53 (.force 39 36 (.force 63 42 (.force 47 31 (.fork 43 23 35)))))),
    (0x760, .force 7 11 (.force 55 4 (.force 23 39 (.fork 63 42 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8001002001002 : Winning 28 0x228009 0x8001002001002 :=
  nodePacked 38 2 false
    [(0xff76ffaffcdd6004, .force 7 11 (.force 5 10 (.fork 4 6 55))),
    (0x80000000000890, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x760, .force 7 11 (.force 55 4 (.force 23 39 (.fork 63 42 43))))]
    [24, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000441009_100800c008004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000441009_9008004008004,
     True.intro⟩

public theorem win_228009_8004002010002 : Winning 28 0x228009 0x8004002010002 :=
  nodePacked 12 2 false
    [(0xfff7ffbffddc6004, .force 7 11 (.force 5 10 (.fork 4 6 8))),
    (0xef0, .force 63 42 (.force 23 43 (.force 22 20 (.force 46 29 (.force 47 31 (.force 44 45 (.fork 60 28 41))))))),
    (0x100, .force 5 10 (.force 7 11 (.force 9 6 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8005002000002 : Winning 28 0x228009 0x8005002000002 :=
  nodePacked 12 2 false
    [(0xfff7ff0ffddd6004, .force 7 11 (.force 5 10 (.fork 4 6 8))),
    (0xbd0, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 63 42 (.force 23 43 (.force 31 47 (.force 19 27 (.fork 16 18 26)))))]
    [37, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229009_8007002000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229009_800d002000002,
     True.intro⟩

public theorem win_228009_b040020000000 : Winning 28 0x228009 0xb040020000000 :=
  nodePacked 50 1 false
    [(0x6046, .force 7 11 (.force 5 10 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfff0fbffdfdd0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0x620, .force 2 1 (.force 18 34 (.force 16 19 (.force 26 31 (.force 11 7 (.force 41 56 (.fork 22 30 60))))))),
    (0x1980, .force 10 5 (.force 2 1 (.force 18 34 (.force 16 19 (.force 26 31 (.fork 14 6 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_d040020000000 : Winning 28 0x228009 0xd040020000000 :=
  nodePacked 49 1 false
    [(0x200000006, .force 5 10 (.force 7 11 (.force 6 4 (.force 37 53 (.force 13 25 (.fork 12 9 14)))))),
    (0xfff0fbfddfdd7ff0, .fork 1 2 33)]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_800040002000042 : Winning 28 0x228009 0x800040002000042 :=
  nodePacked 8 2 false
    [(0xf7fffbfffddd7004, .force 11 7 (.fork 10 5 9)),
    (0xeb0, .force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.fork 48 32 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8000000120001002 : Winning 28 0x228009 0x8000000120001002 :=
  nodePacked 46 2 false
    [(0x7bd6bbd0dbd06bd4, .force 5 10 (.force 37 53 (.force 48 26 (.force 18 33 (.force 19 16 (.fork 51 34 35)))))),
    (0x421002000000420, .force 11 7 (.force 51 34 (.force 39 27 (.force 35 19 (.force 47 43 (.force 45 44 (.force 60 30 (.force 22 41 (.fork 20 23 40))))))))),
    (0x8040e040d0000, .force 7 11 (.force 5 10 (.force 6 4 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8000002020005000 : Winning 28 0x228009 0x8000002020005000 :=
  nodePacked 46 1 false
    [(0x7000000000446, .force 51 34 (.force 27 39 (.force 19 35 (.force 31 23 (.fork 16 18 26))))),
    (0x7ff0bfd0dfd02bb0, .force 51 34 (.force 1 2 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x8000f000d0000, .force 11 7 (.force 10 5 (.force 8 9 (.force 1 2 (.force 41 61 (.force 56 26 (.force 40 24 (.fork 60 20 22))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8000400120000002 : Winning 28 0x228009 0x8000400120000002 :=
  nodePacked 12 2 false
    [(0x7fffbffedfdd6004, .force 4 8 (.force 5 10 (.fork 6 7 9))),
    (0xff0, .force 51 34 (.force 38 25 (.force 39 27 (.force 37 36 (.force 26 48 (.force 16 31 (.fork 19 18 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8000800080880000 : Winning 28 0x228009 0x8000800080880000 :=
  nodePacked 27 1 false
    [(0x7ff77f7b77557ff6, .fork 51 34 39),
    (0x8008400000000, .force 5 10 (.force 25 29 (.force 26 24 (.fork 37 48 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8000800088800000 : Winning 28 0x228009 0x8000800088800000 :=
  nodePacked 19 1 false
    [(0x7ff77ff377557ff6, .fork 51 34 35),
    (0x8000c00000000, .force 1 2 (.force 18 16 (.fork 33 48 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8021800080000000 : Winning 28 0x228009 0x8021800080000000 :=
  nodePacked 58 1 false
    [(0x6, .force 25 29 (.force 10 5 (.force 11 7 (.force 42 26 (.fork 8 9 59))))),
    (0x3ff0, .force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 33 37 49))))),
    (0x7bde7fff7fdd4000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8088002080000000 : Winning 28 0x228009 0x8088002080000000 :=
  nodePacked 59 1 false
    [(0x77773bde0ddd6056, .force 25 29 (.force 10 5 (.force 8 42 (.fork 11 7 9)))),
    (0x22001620, .force 11 7 (.force 1 2 (.force 49 33 (.force 43 27 (.force 41 61 (.force 40 42 (.fork 60 20 22))))))),
    (0xc40150000980, .force 29 25 (.force 1 2 (.force 5 10 (.force 61 41 (.fork 13 9 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8401800080000000 : Winning 28 0x228009 0x8401800080000000 :=
  nodePacked 53 1 false
    [(0x7bde7fdf7fdd7bd6, .fork 5 10 37),
    (0x2000000420, .force 1 2 (.force 49 33 (.fork 61 41 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8808002080000000 : Winning 28 0x228009 0x8808002080000000 :=
  nodePacked 55 1 false
    [(0x7777ff0f7ddd6306, .force 4 38 (.force 5 10 (.fork 7 6 11))),
    (0xd0000008d0, .force 25 29 (.force 1 2 (.force 41 61 (.force 9 57 (.fork 5 10 13))))),
    (0x2001420, .force 7 11 (.force 23 39 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228021_8009000080000400 : Winning 28 0x228021 0x8009000080000400 :=
  nodePacked 49 1 false
    [(0x7354bfdf0ddd4bde, .force 25 29 (.fork 37 13 53)),
    (0x400400072003000, .force 53 37 (.force 61 57 (.fork 1 33 41))),
    (0x2000000000, .force 1 33 (.force 41 61 (.force 9 13 (.fork 25 29 57))))]
    [53, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_204210003_62180000400,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_204210003_72080000400,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_204210003_e2080000400,
     True.intro⟩

public theorem win_228081_278 : Winning 28 0x228081 0x278 :=
  nodePacked 12 1 false
    [(0x8004422000002, .force 13 14 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.force 20 23 (.force 60 40 (.fork 30 18 45))))))))),
    (0xfff7ffbbdddd4d04, .force 25 29 (.fork 51 34 38))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229081_2278,
     True.intro⟩

public theorem win_228081_1078 : Winning 28 0x228081 0x1078 :=
  nodePacked 9 1 false
    [(0x7777bb3bf75d6d06, .force 51 34 (.force 39 27 (.force 63 42 (.fork 55 23 59)))),
    (0x88004c008800000, .force 25 29 (.force 41 57 (.force 1 61 (.force 49 33 (.force 51 34 (.force 48 50 (.fork 37 13 26))))))),
    (0x8400400000000, .force 25 29 (.force 63 42 (.force 31 47 (.force 16 26 (.force 19 18 (.force 23 27 (.fork 22 20 28))))))),
    (0x8000000000000000, .force 51 34 (.force 39 27 (.force 23 55 (.force 22 20 (.force 37 52 (.force 36 38 (.force 26 48 (.force 16 31 (.fork 18 19 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22a001_b000200000002 : Winning 28 0x22a001 0xb000200000002 :=
  nodePacked 50 2 false
    [(0x7ff0bbfdddd90ff4, .force 29 25 (.force 12 14 (.fork 63 42 46))),
    (0x5000, .force 10 5 (.force 42 63 (.force 58 26 (.force 62 54 (.force 22 2 (.force 20 23 (.force 60 40 (.force 45 30 (.fork 29 25 61))))))))),
    (0x400022000000, .force 63 42 (.force 31 47 (.force 26 16 (.fork 14 12 38)))),
    (0x8000040000000000, .force 14 12 (.force 10 5 (.force 2 6 (.force 18 34 (.force 16 19 (.fork 26 31 38))))))]
    [3, 18] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_242403000_2000222020200000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_242403000_2000222020000002,
     True.intro⟩

public theorem win_22a001_e000200000002 : Winning 28 0x22a001 0xe000200000002 :=
  nodePacked 48 2 false
    [(0xffd0ffddfbdd5bdc, .force 5 10 (.fork 37 26 53)),
    (0x20002004000420, .force 63 42 (.force 29 25 (.fork 12 14 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22a001_2000200070000000 : Winning 28 0x22a001 0x2000200070000000 :=
  nodePacked 31 1 false
    [(0x5fff5bff0fdd5ffe, .fork 63 42 47),
    (0x8000840000000000, .force 5 10 (.force 37 53 (.fork 26 16 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22a001_20002000e0000000 : Winning 28 0x22a001 0x20002000e0000000 :=
  nodePacked 28 1 false
    [(0x22002202000622, .force 12 14 (.force 4 8 (.force 34 51 (.force 38 55 (.fork 42 46 63))))),
    (0xdfdddfdd0ddd59dc, .force 5 10 (.force 37 53 (.force 49 25 (.fork 1 9 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22c001_d000400040000000 : Winning 28 0x22c001 0xd000400040000000 :=
  nodePacked 61 1 false
    [(0x2002040046e, .force 12 13 (.force 4 8 (.force 51 34 (.fork 38 25 55)))),
    (0xfffbdff9f9d2b90, .force 1 41 (.force 10 5 (.fork 2 3 6))),
    (0x1000, .force 29 25 (.force 1 41 (.force 5 10 (.fork 13 9 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22c001_e000400040000000 : Winning 28 0x22c001 0xe000400040000000 :=
  nodePacked 60 1 false
    [(0xff79bbb9ddd0ffe, .force 12 13 (.force 51 34 (.fork 25 29 38))),
    (0x1000, .force 29 25 (.force 20 40 (.force 22 23 (.force 10 5 (.force 2 6 (.fork 3 1 41)))))),
    (0x8244402002000, .force 10 5 (.force 20 40 (.force 2 6 (.force 22 23 (.fork 3 1 41)))))]
    [29] (by decide +kernel)
    ⟨moveForcesPacked 12 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2002e01100_8000d000100090),
     True.intro⟩

public theorem win_238001_80000000a0001002 : Winning 28 0x238001 0x80000000a0001002 :=
  nodePacked 46 2 false
    [(0x7fdebfde0bdc6bdc, .force 5 10 (.force 37 53 (.fork 48 26 32))),
    (0x20000000000420, .force 34 51 (.force 48 32 (.force 26 37 (.force 18 19 (.force 50 2 (.fork 38 14 42)))))),
    (0x1002004000000, .force 19 18 (.force 51 34 (.force 39 27 (.force 3 35 (.force 7 11 (.force 55 23 (.force 4 38 (.fork 5 6 10)))))))),
    (0x100000000, .force 5 10 (.force 18 19 (.force 37 53 (.force 34 51 (.force 38 42 (.force 50 2 (.fork 26 14 48)))))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2c4008001_10000000d4008,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2c4008001_1000000074008,
     True.intro⟩

public theorem win_238001_8000002082002000 : Winning 28 0x238001 0x8000002082002000 :=
  nodePacked 49 1 false
    [(0x7ff0ffda7ddc5ffe, .force 51 34 (.fork 48 32 50)),
    (0xd000500000000, .force 18 19 (.force 1 33 (.force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 22 30 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_238001_8000b00080000000 : Winning 28 0x238001 0x8000b00080000000 :=
  nodePacked 46 1 false
    [(0x7fde0fde7bdc7bde, .force 5 10 (.force 37 53 (.fork 48 26 32))),
    (0x20002004000420, .force 18 19 (.force 34 51 (.force 2 50 (.force 3 1 (.fork 48 32 33))))),
    (0x1000100000000, .force 10 5 (.force 25 29 (.force 19 18 (.force 28 22 (.force 24 20 (.force 51 34 (.fork 27 26 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_238001_8000d00080000000 : Winning 28 0x238001 0x8000d00080000000 :=
  nodePacked 45 1 false
    [(0x7fde0fde5bdc6bde, .force 5 10 (.force 37 53 (.fork 48 26 32))),
    (0x21002000000420, .force 19 18 (.force 60 30 (.force 20 40 (.force 28 24 (.fork 25 22 29))))),
    (0x104001000, .force 29 25 (.force 5 10 (.force 61 13 (.force 41 1 (.fork 37 33 53)))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_232001008_8000d000a0000,
     True.intro⟩

public theorem win_238001_8021200080000000 : Winning 28 0x238001 0x8021200080000000 :=
  nodePacked 58 1 false
    [(0x7bd69b3b50dc7bde, .force 10 5 (.force 26 42 (.force 51 34 (.force 27 39 (.fork 25 24 29))))),
    (0x40008000420, .force 25 29 (.force 19 18 (.force 28 22 (.force 20 24 (.force 60 40 (.force 12 44 (.fork 51 34 38))))))),
    (0x400027000000, .force 19 18 (.force 10 5 (.force 51 34 (.force 27 39 (.force 3 35 (.force 11 7 (.force 9 8 (.force 2 1 (.fork 6 12 14))))))))),
    (0x800c400000000, .force 25 29 (.force 19 18 (.force 28 22 (.force 24 20 (.force 26 27 (.fork 10 5 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_238001_8401200080000000 : Winning 28 0x238001 0x8401200080000000 :=
  nodePacked 53 1 false
    [(0x7bdedfdf7fdc7bde, .fork 5 10 37),
    (0x2000000420, .force 25 29 (.force 19 18 (.force 28 22 (.force 24 20 (.force 51 34 (.fork 27 26 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_241009_2580002 : Winning 28 0x241009 0x2580002 :=
  nodePacked 28 2 false
    [(0xeffceeecec80eff4, .force 44 60 (.force 48 33 (.force 32 16 (.fork 36 24 40)))),
    (0x3000301030000, .force 8 4 (.force 9 6 (.force 10 11 (.force 63 42 (.force 29 46 (.force 31 30 (.fork 15 5 47))))))),
    (0x1000111000000000, .force 48 33 (.force 16 32 (.force 31 26 (.force 29 30 (.fork 63 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_241009_10580002 : Winning 28 0x241009 0x10580002 :=
  nodePacked 25 2 false
    [(0x77fffbffec82eee4, .force 42 63 (.fork 8 4 59)),
    (0x8800040000000110, .force 51 38 (.fork 17 29 34))]
    [16, 24] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1601009_120b0010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1601009_120e0010,
     True.intro⟩

public theorem win_241009_224a0000 : Winning 28 0x241009 0x224a0000 :=
  nodePacked 28 1 false
    [(0xeffeeeeccc80eff6, .force 60 44 (.force 20 40 (.force 24 16 (.fork 48 33 36)))),
    (0x1001111301110000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_241009_32420000 : Winning 28 0x241009 0x32420000 :=
  nodePacked 19 1 false
    [(0x7000700000006, .force 4 8 (.force 51 35 (.force 55 38 (.fork 63 42 59)))),
    (0xfff0fff00d91eff0, .force 2 1 (.force 33 48 (.force 34 50 (.fork 35 32 51)))),
    (0x8000800000000, .force 2 1 (.force 34 50 (.force 42 63 (.force 38 46 (.fork 4 8 55)))))]
    [30, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c1009_72420000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c1009_b2420000,
     True.intro⟩

public theorem win_241009_60000010012 : Winning 28 0x241009 0x60000010012 :=
  nodePacked 51 2 false
    [(0xfff7b0bbddd8efe4, .force 17 34 (.fork 25 29 38)),
    (0x400020000, .force 9 6 (.force 48 33 (.force 49 50 (.force 38 25 (.force 36 24 (.force 37 39 (.force 5 53 (.fork 15 10 26)))))))),
    (0x404022000000, .force 34 17 (.force 33 48 (.fork 35 19 32)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600018_d000000000840040,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600018_b000000000840040,
     True.intro⟩

end TicTacToe.Qubic
