module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_200800000000200 : Winning 30 0x29 0x200800000000200 :=
  nodePacked 41 1 false
    [(0xc0480d0000a00006, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 37 33 (.fork 26 48 56)))))),
    (0x2db770ffff1ffdd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_200800000000400 : Winning 30 0x29 0x200800000000400 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))))),
    (0xdff78ff7f0f7bd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000050080d08000, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_200800000001000 : Winning 30 0x29 0x200800000001000 :=
  nodePacked 48 1 false
    [(0xc000f00070006, .force 15 10 (.force 7 11 (.force 37 26 (.force 21 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0xfdf27bd0fff0efd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x42000080000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_201000000000010 : Winning 30 0x29 0x201000000000010 :=
  nodePacked 21 1 false
    [(0x2022222202022206, .force 63 42 (.force 43 23 (.force 15 10 (.force 11 7 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x59dcddddfdddddc0, .force 1 2 (.force 13 9 (.force 41 61 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x8400000000000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_208000000000002 : Winning 30 0x29 0x208000000000002 :=
  nodePacked 60 2 false
    [(0xecf4ddddbbb97354, .force 41 22 (.force 15 10 (.force 45 30 (.force 37 33 (.force 11 7 (.fork 26 48 56)))))),
    (0x100000000028c80, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))))),
    (0x3202204040000, .force 20 40 (.force 22 41 (.force 21 23 (.force 10 15 (.force 42 63 (.force 2 62 (.force 6 14 (.force 4 7 (.fork 12 8 9))))))))),
    (0x20040400000, .force 40 20 (.force 15 10 (.force 7 11 (.force 4 6 (.force 8 12 (.force 56 24 (.force 48 52 (.force 37 26 (.force 21 53 (.force 42 63 (.fork 32 16 47)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_208000000000004 : Winning 30 0x29 0x208000000000004 :=
  nodePacked 21 1 false
    [(0x49947bdefbde3b92, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8040, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x4400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x8401840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x2022002000000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 22 20 (.force 55 39 (.fork 4 6 38)))))))]
    [54, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_248000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1208000000000004,
     True.intro⟩

public theorem win_29_208000000000010 : Winning 30 0x29 0x208000000000010 :=
  nodePacked 60 1 false
    [(0xe000050002b00206, .force 15 10 (.force 45 30 (.force 11 7 (.force 41 22 (.force 37 33 (.fork 26 48 56)))))),
    (0xdf7f8fffd0ffdc0, .force 2 1 (.force 20 40 (.force 22 41 (.force 42 62 (.fork 21 23 63))))),
    (0x20000400000, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 10 11 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_208000000000040 : Winning 30 0x29 0x208000000000040 :=
  nodePacked 60 1 false
    [(0xe000050002b00202, .force 15 10 (.force 45 30 (.force 11 7 (.force 41 22 (.force 37 33 (.fork 26 48 56)))))),
    (0x4, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 45 33 (.fork 15 10 30))))))),
    (0xdf7f8fffd0ffd90, .force 2 1 (.force 20 40 (.force 22 41 (.force 42 62 (.fork 21 23 63))))),
    (0x20000400000, .force 10 15 (.force 1 2 (.force 9 13 (.force 8 11 (.force 12 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_208000000000200 : Winning 30 0x29 0x208000000000200 :=
  nodePacked 41 1 false
    [(0xa0000d0000b00006, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 37 33 (.fork 26 48 56)))))),
    (0x4df7f0ffff0ffdd0, .force 60 22 (.force 40 20 (.force 42 43 (.force 1 2 (.fork 21 61 63))))),
    (0x400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8021000000000020,
     True.intro⟩

public theorem win_29_208000000000400 : Winning 30 0x29 0x208000000000400 :=
  nodePacked 21 1 false
    [(0x20002000206, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.force 55 4 (.fork 7 11 23))))))))))),
    (0x2537f8fffd0ff9d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xc880050000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [54, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_248000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1208000000000400,
     True.intro⟩

public theorem win_29_208000000001000 : Winning 30 0x29 0x208000000001000 :=
  nodePacked 21 1 false
    [(0x60000b0000d00006, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0xdb7f0bffd0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [25, 38, 54, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_208000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_208004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_248000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1208000000001000,
     True.intro⟩

public theorem win_29_208000000008000 : Winning 30 0x29 0x208000000008000 :=
  nodePacked 60 1 false
    [(0x10003206, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))))),
    (0x8dd5d91de5954dd0, .force 1 2 (.force 13 9 (.force 41 22 (.force 21 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))),
    (0x60222662026a0000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_124000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_24800004000,
     True.intro⟩

public theorem win_29_220000000000400 : Winning 30 0x29 0x220000000000400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xddddffffffff8990, .force 1 2 (.fork 9 6 13))]
    [6, 9, 49, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_60000000000600,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_60000000000442),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_70000000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_e0000000000400,
     True.intro⟩

public theorem win_29_220000000008000 : Winning 30 0x29 0x220000000008000 :=
  nodePacked 21 1 false
    [(0x4dddf0ffff0f7fd0, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))),
    (0x90000b0000d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))))))))]
    [1, 2, 49, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_220000000008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_220000000008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_222000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2220000000008000,
     True.intro⟩

public theorem win_29_248000000000000 : Winning 30 0x29 0x248000000000000 :=
  nodePacked 60 1 false
    [(0x46, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 15 10 (.fork 7 11 52)))))),
    (0xfe90, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0xedb7ffffffff0100, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400000000200002 : Winning 30 0x29 0x400000000200002 :=
  nodePacked 12 2 false
    [(0xdbfffdffffdfec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 9 6 (.force 10 15 (.fork 8 4 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000000200012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000000200042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_400004000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_480000000200010,
     True.intro⟩

public theorem win_29_400000000200004 : Winning 30 0x29 0x400000000200004 :=
  nodePacked 12 1 false
    [(0xfbffffffffdfec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_400002000004442)),
     True.intro⟩

public theorem win_29_400000000200010 : Winning 30 0x29 0x400000000200010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xfb7fffbfffdfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [1, 9, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000000200012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_400000000200042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400004000200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_480000000200010,
     True.intro⟩

public theorem win_29_400000000200040 : Winning 30 0x29 0x400000000200040 :=
  nodePacked 48 1 false
    [(0xc000d000b0002, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 37 (.force 38 50 (.force 41 56 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))))))))))),
    (0xfbf2fff0ffd0ff90, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400000000200200 : Winning 30 0x29 0x400000000200200 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0xfbf2fff0ffd0fdd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400000000200400 : Winning 30 0x29 0x400000000200400 :=
  nodePacked 12 1 false
    [(0x88ef88ef88cfe006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000000200440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_400000000200440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000004200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400040000200400,
     True.intro⟩

public theorem win_29_400000000201000 : Winning 30 0x29 0x400000000201000 :=
  nodePacked 48 1 false
    [(0xe004d02030006, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0xfbf0ffb0fdd8efd0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x40000, .force 2 1 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 42 62 (.force 43 40 (.force 63 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))))))))),
    (0x200000000, .force 1 2 (.force 16 32 (.force 9 13 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 18 30 (.force 19 17 (.fork 25 28 57)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400000004000010 : Winning 30 0x29 0x400000004000010 :=
  nodePacked 42 1 false
    [(0x7021030000500006, .force 63 21 (.force 15 10 (.force 31 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))),
    (0xbdef0fffb8fffc0, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x80000200000, .force 2 1 (.force 22 62 (.force 41 60 (.force 15 10 (.force 7 11 (.force 37 52 (.force 33 45 (.force 48 18 (.fork 32 16 47))))))))),
    (0x8000000000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.force 22 62 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400040000000002 : Winning 30 0x29 0x400040000000002 :=
  nodePacked 6 2 false
    [(0xfbfffbfffbff7304, .force 7 4 (.fork 15 10 11)),
    (0x8800, .force 4 7 (.fork 12 8 9)),
    (0x4000000, .force 10 15 (.force 4 7 (.fork 12 8 9)))]
    [4, 7, 10] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1069_200020000000284),
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_269_200020000001014),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_200020000000204,
     True.intro⟩

public theorem win_29_400040000000004 : Winning 30 0x29 0x400040000000004 :=
  nodePacked 26 1 false
    [(0x20ced9ddbbbf3312, .force 15 10 (.force 11 7 (.force 41 56 (.force 37 48 (.force 45 33 (.fork 60 22 30)))))),
    (0x9030220040000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 48 37 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))),
    (0xb00000200000000, .force 15 10 (.force 7 11 (.force 37 48 (.force 22 52 (.force 60 41 (.fork 30 18 45))))))]
    [6, 7, 10, 11, 14, 15, 22, 37, 48, 62] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_200020000000c0,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20002000000084,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_200020000000a0,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20002000000082,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20002000000090,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20002000000081,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20002000400080,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20042000000080,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208409_80200020000000a0),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_30002000000080,
     True.intro⟩

public theorem win_29_400040000000040 : Winning 30 0x29 0x400040000000040 :=
  nodePacked 26 1 false
    [(0xe0eef9ddbbbb3312, .force 15 10 (.force 11 7 (.force 41 56 (.force 22 60 (.force 18 30 (.fork 48 33 37)))))),
    (0x1b10020040400880, .force 15 10 (.force 48 37 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))),
    (0x4000, .force 2 1 (.force 15 10 (.force 11 7 (.force 41 56 (.force 22 60 (.force 18 30 (.fork 48 33 37))))))),
    (0x1002200040000, .force 1 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 41 56 (.force 61 21 (.force 45 29 (.fork 60 22 30)))))))))]
    [2, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_200020000000c0,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208488_20002000000860),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20002000000041,
     True.intro⟩

public theorem win_29_400040000000400 : Winning 30 0x29 0x400040000000400 :=
  nodePacked 26 1 false
    [(0x2bced0cfbaab0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 48 (.force 22 52 (.force 60 41 (.fork 30 18 45))))))))),
    (0x40000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 48 (.force 22 52 (.force 54 38 (.force 60 41 (.force 51 57 (.force 39 27 (.force 23 55 (.fork 21 20 53))))))))))))),
    (0x90302b1041100000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 48 37 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))))]
    [1, 2, 4, 6, 7, 9, 11, 12, 13, 14, 15, 22, 37, 48, 62] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20002000000820,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_200020000000a0,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20002000004020,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208488_20002000000860),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20002000000024,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20002000000220,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20002000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20002000001020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20002000000120,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208488_20002000000830),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20002000000021,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208488_20002000400820),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20042000000020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_8020002000000020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_30002000000020,
     True.intro⟩

public theorem win_29_400040000008000 : Winning 30 0x29 0x400040000008000 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0xfbf4fb70f3f07bd0, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x10000, .force 33 18 (.force 1 2 (.force 17 49 (.force 34 51 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44))))))))))),
    (0x20006000e0000, .force 16 32 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x8008908000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 21 53 (.fork 41 45 61)))))))]
    [1, 10, 26] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8440000000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8440400000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8444000000000,
     True.intro⟩

public theorem win_29_408000000000004 : Winning 30 0x29 0x408000000000004 :=
  nodePacked 22 1 false
    [(0x6b06f0dfff0f7352, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0x10000000000880, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 30 45 (.force 37 53 (.fork 26 18 48))))))),
    (0x8400, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 42 63 (.force 48 56 (.fork 32 16 47)))))))),
    (0x80e0090000b00000, .force 15 10 (.force 7 11 (.force 37 52 (.force 60 41 (.force 30 45 (.fork 26 18 48)))))),
    (0x1002000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43))))))))),
    (0x1000020000000000, .force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 23 20 (.fork 63 42 43))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_201020000000002,
     True.intro⟩

public theorem win_29_408000000000010 : Winning 30 0x29 0x408000000000010 :=
  nodePacked 21 1 false
    [(0x7bd07bdf7bde7bc6, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x27802084018400, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_408000000000040 : Winning 30 0x29 0x408000000000040 :=
  nodePacked 21 1 false
    [(0x7bd07bdf7bde3b92, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x4000400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x2780208001c000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8000040000000000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_408000000000200 : Winning 30 0x29 0x408000000000200 :=
  nodePacked 60 1 false
    [(0xa000090000b00006, .force 15 10 (.force 45 30 (.force 11 7 (.force 41 22 (.force 37 33 (.fork 26 48 56)))))),
    (0x4bf7f0ffff0ffdd0, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x60000400000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_408000000000400 : Winning 30 0x29 0x408000000000400 :=
  nodePacked 22 1 false
    [(0x200000000000006, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.force 15 11 (.force 30 45 (.fork 26 18 48)))))))),
    (0x29b3f0fffb1ffbd0, .force 2 1 (.force 42 62 (.force 41 60 (.force 63 21 (.fork 43 23 40))))),
    (0x40000000200000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45))))))))),
    (0xc004090000800000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 52 (.force 41 60 (.fork 21 53 61))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 54 (.force 21 55 (.force 23 20 (.fork 63 42 43)))))))),
    (0x1000000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 52 (.force 21 53 (.force 20 23 (.force 42 63 (.force 48 26 (.fork 32 16 47)))))))))))]
    [26, 42] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_201000002000200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_201020000000200,
     True.intro⟩

public theorem win_29_408000000001000 : Winning 30 0x29 0x408000000001000 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0xbf7f0bffd8fefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_408000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_408004000001000,
     True.intro⟩

public theorem win_29_408000000008000 : Winning 30 0x29 0x408000000008000 :=
  nodePacked 21 1 false
    [(0x3000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xbf7f07ff78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xc0000d0000500000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.force 7 6 (.force 22 52 (.fork 23 20 43)))))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_408000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_408008000008000,
     True.intro⟩

public theorem win_29_420000000000002 : Winning 30 0x29 0x420000000000002 :=
  nodePacked 48 2 false
    [(0xe0cefdddbbbb7354, .force 15 10 (.force 26 37 (.force 11 7 (.force 41 56 (.force 22 60 (.fork 18 30 33)))))),
    (0x1b10000000000880, .force 16 32 (.force 18 33 (.force 15 10 (.force 26 37 (.force 21 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))))),
    (0x200040000, .force 16 32 (.force 15 10 (.force 26 37 (.force 21 31 (.force 42 63 (.force 11 7 (.force 41 56 (.force 40 43 (.fork 60 20 22))))))))),
    (0x22040400000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 2 50 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))))))]
    [10, 15, 26] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_400420000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8400020000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_404020000002,
     True.intro⟩

public theorem win_29_420000000000004 : Winning 30 0x29 0x420000000000004 :=
  nodePacked 48 1 false
    [(0xeadeddddbbbb3312, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0x40, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 42 47 (.force 21 63 (.fork 41 45 61)))))))))))),
    (0x4008880, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 63 (.fork 41 45 61))))))))))))),
    (0x4000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x200240040000, .force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.force 41 56 (.force 22 60 (.force 23 20 (.fork 63 42 43))))))))),
    (0x1100022000400000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_420000000000010 : Winning 30 0x29 0x420000000000010 :=
  nodePacked 48 1 false
    [(0xa000d000b0006, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0xfbd4fff0fff0ffc0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x200040000, .force 15 10 (.force 7 11 (.force 2 1 (.force 32 16 (.force 37 26 (.force 42 47 (.fork 22 52 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_420000000000040 : Winning 30 0x29 0x420000000000040 :=
  nodePacked 48 1 false
    [(0xa000d000b0002, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 42 47 (.force 21 63 (.fork 41 45 61)))))))))))),
    (0xfbd4fff0fff0ff90, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 15 10 (.force 7 11 (.force 37 26 (.force 42 47 (.fork 22 52 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_420000000000200 : Winning 30 0x29 0x420000000000200 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xfbd2fff0fff0fdd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_420000000000400 : Winning 30 0x29 0x420000000000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 63 (.fork 41 45 61))))))))))))),
    (0xfbd4fbf0fbf0fbd0, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x100010000, .force 1 2 (.force 18 33 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 26 37 (.force 22 30 (.force 38 54 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43))))))))))))),
    (0xa000e000e0000, .force 1 2 (.force 32 16 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 63 (.force 22 52 (.fork 41 60 61)))))))))))]
    [1, 26, 42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_400420000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_404420000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_440420000000,
     True.intro⟩

public theorem win_29_420000000001000 : Winning 30 0x29 0x420000000001000 :=
  nodePacked 48 1 false
    [(0xa000d000b0006, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0xfbd4fff0fff0efd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.fork 41 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_420000000008000 : Winning 30 0x29 0x420000000008000 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0xfbd2fff0fff07fd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 33 18 (.force 1 2 (.force 17 49 (.force 34 51 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44))))))))))),
    (0xc000e000e0000, .force 16 32 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 13 9 (.force 37 25 (.force 41 45 (.force 21 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8400020000002,
     True.intro⟩

public theorem win_29_421000000000000 : Winning 30 0x29 0x421000000000000 :=
  nodePacked 63 1 false
    [(0x6, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0xff50, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x7bdeffffffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_480000000000004 : Winning 30 0x29 0x480000000000004 :=
  nodePacked 48 1 false
    [(0x7b5e7bde7bde3b92, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0x40, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 42 47 (.fork 21 53 63))))))))))),
    (0x400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.fork 21 53 63)))))))))))),
    (0x4000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x4008000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x8020840180210000, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 41 60 (.fork 11 7 56)))))),
    (0x2000000000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_480000000000010 : Winning 30 0x29 0x480000000000010 :=
  nodePacked 21 1 false
    [(0x7b0e7bdf7bde7bc6, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x61802084018400, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8010040000000000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_480000000000040 : Winning 30 0x29 0x480000000000040 :=
  nodePacked 21 1 false
    [(0x70000a0000d00002, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 33 45 (.force 48 18 (.fork 15 10 26)))))))),
    (0xb7ff1ffff0fbb90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_480000000000200 : Winning 30 0x29 0x480000000000200 :=
  nodePacked 48 1 false
    [(0xe000e00060006, .force 15 10 (.force 32 16 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0xfb70fff0fff8fdd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 41 60 (.fork 11 7 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_480000000000400 : Winning 30 0x29 0x480000000000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.fork 21 53 63)))))))))))),
    (0xfb72fbf0fbf0fbd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x100010000, .force 1 2 (.force 18 33 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 26 37 (.force 22 30 (.force 38 54 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43))))))))))))),
    (0xc000e000e0000, .force 1 2 (.force 32 16 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.fork 21 53 63)))))))))]
    [1, 26, 42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_400480000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_404480000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_440480000000,
     True.intro⟩

public theorem win_29_480000000001000 : Winning 30 0x29 0x480000000001000 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0xb7ff0ffff8fefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800000000200002 : Winning 30 0x29 0x800000000200002 :=
  nodePacked 6 2 false
    [(0xd7fffdffffdfec04, .force 4 7 (.fork 12 8 9)),
    (0x1300, .force 15 10 (.fork 7 4 11))]
    [4, 7, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_100000000400084,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_100000000400014,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_100040000400004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_2800000000200002,
     True.intro⟩

public theorem win_29_800000000200004 : Winning 30 0x29 0x800000000200004 :=
  nodePacked 12 1 false
    [(0xf7ffffffffdfec02, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800000000200044,
     True.intro⟩

public theorem win_29_800000000200010 : Winning 30 0x29 0x800000000200010 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 15 10 (.force 39 27 (.force 35 19 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))),
    (0xf770ffb1ffd0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.force 38 25 (.force 22 54 (.force 41 60 (.force 42 62 (.fork 34 17 46)))))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_800004210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_800080210000,
     True.intro⟩

public theorem win_29_800000000200040 : Winning 30 0x29 0x800000000200040 :=
  nodePacked 48 1 false
    [(0x808c000d000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 37 (.force 38 50 (.force 41 56 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))))))))))),
    (0x7772fff0ffd0ff90, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800000000200200 : Winning 30 0x29 0x800000000200200 :=
  nodePacked 48 1 false
    [(0x808c000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x7772fff0ffd0fdd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800000000201000 : Winning 30 0x29 0x800000000201000 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 15 10 (.force 39 27 (.force 35 19 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))),
    (0xf7f0fff1ffd0efd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 2 1 (.force 34 17 (.force 50 18 (.force 10 15 (.force 14 6 (.force 26 38 (.force 58 42 (.force 54 62 (.force 60 57 (.force 20 40 (.force 41 22 (.force 56 11 (.fork 48 49 52)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800000004000002 : Winning 30 0x29 0x800000004000002 :=
  nodePacked 12 2 false
    [(0xf7fffffffbffec04, .force 6 9 (.fork 4 7 8)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800000004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800000004000042,
     True.intro⟩

public theorem win_29_800000004000004 : Winning 30 0x29 0x800000004000004 :=
  nodePacked 6 1 false
    [(0xf7fffffffbffec02, .force 4 7 (.fork 12 8 9)),
    (0x1300, .force 7 4 (.fork 15 10 11))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_100000002000082,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_100000002000012,
     True.intro⟩

public theorem win_29_800000004000010 : Winning 30 0x29 0x800000004000010 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 15 10 (.force 39 27 (.force 35 19 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))),
    (0xf7f0fff1fbf0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 21 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800000004000040 : Winning 30 0x29 0x800000004000040 :=
  nodePacked 21 1 false
    [(0x7008000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x777f8fffb0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x8080040000400000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800000004000200 : Winning 30 0x29 0x800000004000200 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x7fff1fffb0ffdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xa0000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 42 63 (.force 1 2 (.force 37 53 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45))))))),
    (0x8000040000000000, .force 1 2 (.force 10 15 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800000004000400 : Winning 30 0x29 0x800000004000400 :=
  nodePacked 42 1 false
    [(0x2000000000000006, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x7fff0fffb1ffbd0, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x5000090000c00000, .force 1 2 (.force 13 9 (.force 21 63 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 2 1 (.force 22 62 (.force 21 63 (.force 37 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_80042000000020,
     True.intro⟩

public theorem win_29_800000004001000 : Winning 30 0x29 0x800000004001000 :=
  nodePacked 21 1 false
    [(0xe000100010000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x7ffe1ffeb0fefd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x10000c0000d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.fork 6 4 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_801000000000010 : Winning 30 0x29 0x801000000000010 :=
  nodePacked 42 1 false
    [(0x7000030000500006, .force 15 10 (.force 7 11 (.force 63 21 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))),
    (0x7fef8ffff0fffc0, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.fork 21 23 63))))),
    (0x8000000000a00000, .force 2 1 (.force 10 15 (.force 14 6 (.force 62 22 (.force 46 30 (.force 38 34 (.fork 26 50 58)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
