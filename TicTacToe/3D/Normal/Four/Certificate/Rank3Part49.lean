module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_80000012000 : Winning 30 0x200003 0x80000012000 :=
  nodePacked 12 2 false
    [(0x7775b39bfdd0ceec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888006400000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x80024400020e0000, .force 4 8 (.force 3 2 (.force 9 6 (.force 41 61 (.force 38 55 (.force 44 35 (.fork 60 22 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000014000 : Winning 30 0x200003 0x80000014000 :=
  nodePacked 25 2 false
    [(0xddfdf5dddddc9ddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000018000 : Winning 30 0x200003 0x80000018000 :=
  nodePacked 25 2 false
    [(0xddfdd5dddddc5ddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000020020 : Winning 30 0x200003 0x80000020020 :=
  nodePacked 12 2 false
    [(0x4, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 51 25 (.fork 35 19 44))))))),
    (0xdf77e5b7fdd5eec0, .force 3 2 (.force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0x88104800080000, .force 42 63 (.force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.fork 8 4 59)))))),
    (0x2000000, .force 41 61 (.force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.fork 22 54 60)))))),
    (0x20000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 25 51 (.force 22 54 (.force 20 23 (.force 28 19 (.fork 60 40 44))))))))),
    (0x2000000000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 25 51 (.force 22 54 (.force 20 23 (.force 28 19 (.fork 60 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000020040 : Winning 30 0x200003 0x80000020040 :=
  nodePacked 37 2 false
    [(0x7bdef0de7bdc7f0c, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x4200100840080b0, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 42 63 (.fork 32 16 47)))))),
    (0x8001000100010000, .force 5 53 (.force 13 9 (.force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.fork 15 10 30))))))),
    (0x60000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 2 3 (.force 38 51 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000020080 : Winning 30 0x200003 0x80000020080 :=
  nodePacked 37 2 false
    [(0x7fde73defb5c7b54, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x1000100010008, .force 5 53 (.force 13 9 (.force 61 41 (.force 29 45 (.force 15 10 (.force 12 14 (.fork 63 42 46))))))),
    (0x8020840000800420, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x4008000, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 42 63 (.fork 32 16 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000020100 : Winning 30 0x200003 0x80000020100 :=
  nodePacked 15 2 false
    [(0x3adc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xfffff7ffffdd4000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000020200 : Winning 30 0x200003 0x80000020200 :=
  nodePacked 26 2 false
    [(0x7bfe73de7bdc79dc, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8400842000008420, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 41 61 (.fork 22 30 60)))))),
    (0x1000180010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 42 63 (.fork 10 5 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000020400 : Winning 30 0x200003 0x80000020400 :=
  nodePacked 48 2 false
    [(0x7bde73de7bdc7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x420840180010020, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 15 37 (.fork 11 7 56))))))),
    (0x8000002004008000, .force 3 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 56 (.force 4 36 (.force 38 55 (.force 44 35 (.fork 12 8 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000020800 : Winning 30 0x200003 0x80000020800 :=
  nodePacked 15 2 false
    [(0x77de70df73dc70dc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x20000000000720, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))),
    (0x8001850084010000, .force 3 2 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x22000000000, .force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 38 55 (.force 26 50 (.fork 42 58 63))))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_80008020800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_800080000020800,
     True.intro⟩

public theorem win_200003_80000021000 : Winning 30 0x200003 0x80000021000 :=
  nodePacked 37 2 false
    [(0x7bdef0de7bdc6bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x420010084008420, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 42 63 (.fork 32 16 47)))))),
    (0x8001060100010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000022000 : Winning 30 0x200003 0x80000022000 :=
  nodePacked 26 2 false
    [(0x7bfc73de79dc5bdc, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8402842002008420, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 41 61 (.fork 22 30 60)))))),
    (0x1000180010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000024000 : Winning 30 0x200003 0x80000024000 :=
  nodePacked 15 2 false
    [(0x3adc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0xfffff7ffffdd0100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000028000 : Winning 30 0x200003 0x80000028000 :=
  nodePacked 12 2 false
    [(0x204, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x510, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 51 25 (.fork 35 19 44))))))),
    (0xcf3ff5bfff9d60a0, .force 41 61 (.force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.fork 22 54 60)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x10c0004000400800, .force 8 4 (.force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.fork 42 59 63)))))),
    (0x2000020000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 25 51 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000040400 : Winning 30 0x200003 0x80000040400 :=
  nodePacked 25 2 false
    [(0xddddf5ddddd9d9dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000044000 : Winning 30 0x200003 0x80000044000 :=
  nodePacked 25 2 false
    [(0xddddf5ddddd99ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000080400 : Winning 30 0x200003 0x80000080400 :=
  nodePacked 25 2 false
    [(0xddfdf5ddddd5d9dc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000084000 : Winning 30 0x200003 0x80000084000 :=
  nodePacked 25 2 false
    [(0xddfdf5ddddd59ddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000100010 : Winning 30 0x200003 0x80000100010 :=
  nodePacked 37 2 false
    [(0xdfcdd5cdfdcdddcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_800000070000,
     True.intro⟩

public theorem win_200003_80000100020 : Winning 30 0x200003 0x80000100020 :=
  nodePacked 51 2 false
    [(0x3000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xfff4f7f1ffc0ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000400010 : Winning 30 0x200003 0x80000400010 :=
  nodePacked 37 2 false
    [(0xdfddd5dddd9dddcc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000400020 : Winning 30 0x200003 0x80000400020 :=
  nodePacked 51 2 false
    [(0x4003000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xbff4f3f1ff90ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25)))))),
    (0x40000000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.fork 3 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000800010 : Winning 30 0x200003 0x80000800010 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0xfff0f7f0ff58ffe0, .force 3 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000800020 : Winning 30 0x200003 0x80000800020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 63 42 (.force 17 34 (.force 25 29 (.force 38 12 (.fork 55 4 59))))),
    (0xfff0f7f1ff50ffd0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000804000 : Winning 30 0x200003 0x80000804000 :=
  nodePacked 12 2 false
    [(0x80000000800aeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xf7fff7fff75f0000, .force 3 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80001000010 : Winning 30 0x200003 0x80001000010 :=
  nodePacked 37 2 false
    [(0xdfddd5dddcddddcc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80001000020 : Winning 30 0x200003 0x80001000020 :=
  nodePacked 51 2 false
    [(0x3001a000d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xfff4f7e1fed0efd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400021000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80001004000 : Winning 30 0x200003 0x80001004000 :=
  nodePacked 37 2 false
    [(0xdfddd5dddcdd9ddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80001010000 : Winning 30 0x200003 0x80001010000 :=
  nodePacked 25 2 false
    [(0xddfdf5ddccccdddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000b0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000e0000,
     True.intro⟩

public theorem win_200003_80001020000 : Winning 30 0x200003 0x80001020000 :=
  nodePacked 15 2 false
    [(0x1000003adc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x1000000000420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 63 42 (.fork 31 16 47)))))),
    (0xfffef7effedd4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80002000004 : Winning 30 0x200003 0x80002000004 :=
  nodePacked 37 3 false
    [(0x7bde73df79de3b98, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x40000008401c460, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 42 47 63)))))),
    (0x8001840000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x20000000000000, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80002000010 : Winning 30 0x200003 0x80002000010 :=
  nodePacked 48 2 false
    [(0xa008e000e000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xfff47770fdd0ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80002000020 : Winning 30 0x200003 0x80002000020 :=
  nodePacked 48 2 false
    [(0x200000004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0xfff47770fdd0ffd0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa808d000b0000, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 33 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80002000400 : Winning 30 0x200003 0x80002000400 :=
  nodePacked 48 2 false
    [(0x7bde73de79de7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420042084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80002004000 : Winning 30 0x200003 0x80002004000 :=
  nodePacked 48 2 false
    [(0x7bde73de79de0fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842004208400b020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80002010000 : Winning 30 0x200003 0x80002010000 :=
  nodePacked 5 2 false
    [(0x80000dc, .force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63)))))),
    (0x80000000000cd00, .force 3 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 6 4 12))))))),
    (0x200, .force 2 3 (.force 10 15 (.force 6 14 (.force 7 4 (.force 37 53 (.force 22 52 (.fork 42 62 63))))))),
    (0x3000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.force 37 53 (.force 22 52 (.fork 41 60 61))))))),
    (0xf7fff7fff5de0000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80002020000 : Winning 30 0x200003 0x80002020000 :=
  nodePacked 15 2 false
    [(0x800000008003bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xf7fff7fff5dd4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80004000010 : Winning 30 0x200003 0x80004000010 :=
  nodePacked 25 2 false
    [(0xddfdd5ddd9ddddcc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222200002220, .force 17 29 (.force 2 3 (.force 34 51 (.force 18 50 (.force 19 16 (.force 22 28 (.fork 42 62 63))))))),
    (0x2000020020000, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.force 38 12 (.fork 35 19 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80004000020 : Winning 30 0x200003 0x80004000020 :=
  nodePacked 51 2 false
    [(0x3002a000d800c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xfff4f7d1fbd07fd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80004010000 : Winning 30 0x200003 0x80004010000 :=
  nodePacked 25 2 false
    [(0x7777b3bbd9dcefec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8888444400001010, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80004020000 : Winning 30 0x200003 0x80004020000 :=
  nodePacked 5 2 false
    [(0x54, .force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63)))))),
    (0x8, .force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 37 53 (.force 25 49 (.fork 42 59 63))))))),
    (0xfffef7dffbdd4080, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x1002000000d00, .force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0x200, .force 2 3 (.force 10 15 (.force 6 14 (.force 7 4 (.force 37 53 (.force 22 52 (.fork 42 62 63))))))),
    (0x3000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.force 37 53 (.force 22 52 (.fork 41 60 61))))))),
    (0x8000, .force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80008000010 : Winning 30 0x200003 0x80008000010 :=
  nodePacked 11 2 false
    [(0x5ede715673de73cc, .force 41 61 (.force 63 42 (.force 26 56 (.force 31 16 (.force 15 47 (.force 5 10 (.fork 37 48 53))))))),
    (0x20002000008420, .force 3 2 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8101848984010000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x2000020000000000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80008000020 : Winning 30 0x200003 0x80008000020 :=
  nodePacked 25 2 false
    [(0x7777f0bbd5dde7cc, .force 17 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0x8080074000001010, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x8000420020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 42 63 (.fork 8 4 59))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_808800000010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_880800000010,
     True.intro⟩

public theorem win_200003_80008004000 : Winning 30 0x200003 0x80008004000 :=
  nodePacked 11 2 false
    [(0x50de71de735637dc, .force 63 42 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 53 58 (.fork 37 5 15))))))),
    (0x20042000008020, .force 3 2 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8f01800180890000, .force 3 2 (.force 15 7 (.force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53))))))),
    (0x4000000, .force 3 2 (.force 7 15 (.force 41 61 (.force 22 60 (.force 37 52 (.force 5 53 (.force 6 4 (.fork 9 12 13)))))))),
    (0x2000020000000000, .force 3 2 (.force 15 7 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80008010000 : Winning 30 0x200003 0x80008010000 :=
  nodePacked 25 2 false
    [(0xd5fdf5ddd5dcd5dc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_808800020000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_880800020000,
     True.intro⟩

public theorem win_200003_80008020000 : Winning 30 0x200003 0x80008020000 :=
  nodePacked 11 2 false
    [(0x5afe71de735473dc, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))))),
    (0x2000008420, .force 3 2 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8501840184890000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x2000020000000000, .force 42 63 (.force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010000004 : Winning 30 0x200003 0x80010000004 :=
  nodePacked 25 3 false
    [(0xddddf5ddcdddddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010000008 : Winning 30 0x200003 0x80010000008 :=
  nodePacked 25 2 false
    [(0x5dddf5ddcd5dddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x820000, .force 63 42 (.force 41 61 (.force 9 57 (.force 5 13 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_842000040000,
     True.intro⟩

public theorem win_200003_80010000010 : Winning 30 0x200003 0x80010000010 :=
  nodePacked 37 2 false
    [(0xddddd5ddedddddcc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010000020 : Winning 30 0x200003 0x80010000020 :=
  nodePacked 51 2 false
    [(0x3000a000d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xfff4f7f1efd0ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010000040 : Winning 30 0x200003 0x80010000040 :=
  nodePacked 37 2 false
    [(0xdfddd5ddcddddd9c, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010000080 : Winning 30 0x200003 0x80010000080 :=
  nodePacked 25 2 false
    [(0xdfddd0dfcddddd5c, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022232000002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x40020020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010000100 : Winning 30 0x200003 0x80010000100 :=
  nodePacked 37 2 false
    [(0xdfddd5ddcddddcdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010000200 : Winning 30 0x200003 0x80010000200 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0xfff0f7f0efd8fdf0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 33 45 (.fork 3 2 18))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010000400 : Winning 30 0x200003 0x80010000400 :=
  nodePacked 25 2 false
    [(0xddddf5ddcdddd9dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010000800 : Winning 30 0x200003 0x80010000800 :=
  nodePacked 25 2 false
    [(0xd5ddf5ddc5ddd5dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_808800040000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_888000040000,
     True.intro⟩

public theorem win_200003_80010001000 : Winning 30 0x200003 0x80010001000 :=
  nodePacked 60 2 false
    [(0x40000c, .force 61 41 (.fork 63 42 62)),
    (0xcffff5ffef9feff0, .force 41 61 (.fork 3 2 22)),
    (0x2000000000000000, .force 20 40 (.force 22 23 (.fork 3 2 41)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_400000004000088,
     True.intro⟩

public theorem win_200003_80010002000 : Winning 30 0x200003 0x80010002000 :=
  nodePacked 48 2 false
    [(0x7bdef0de6bde5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420072084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010004000 : Winning 30 0x200003 0x80010004000 :=
  nodePacked 25 2 false
    [(0xddddf5ddcddd9ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010008000 : Winning 30 0x200003 0x80010008000 :=
  nodePacked 25 2 false
    [(0xdddcf5ddc9dd5ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2223022204002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010010000 : Winning 30 0x200003 0x80010010000 :=
  nodePacked 25 2 false
    [(0xddddf5ddccccdddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_800000070000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000e0000,
     True.intro⟩

public theorem win_200003_80010020000 : Winning 30 0x200003 0x80010020000 :=
  nodePacked 15 2 false
    [(0x7fde70df6bdc7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8021872084010000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010040000 : Winning 30 0x200003 0x80010040000 :=
  nodePacked 25 2 false
    [(0xddddf5ddcdd9dddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010080000 : Winning 30 0x200003 0x80010080000 :=
  nodePacked 25 2 false
    [(0xddddf5ddcdd5dddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
