module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_280010000000 : Winning 30 0x200003 0x280010000000 :=
  nodePacked 15 2 false
    [(0x7fde50df6bde7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8021872084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280040000000 : Winning 30 0x200003 0x280040000000 :=
  nodePacked 15 2 false
    [(0x7bde53df3bde7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421842084010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280400000000 : Winning 30 0x200003 0x280400000000 :=
  nodePacked 12 2 false
    [(0x777793bbddddeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x800000000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000000014 : Winning 30 0x200003 0x400000000014 :=
  nodePacked 37 3 false
    [(0xdfdd9dddfdddddc8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 40 43 (.force 44 36 (.force 35 38 (.fork 33 34 45))))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000000018 : Winning 30 0x200003 0x400000000018 :=
  nodePacked 37 2 false
    [(0x7bde3bdefbde7bc4, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000000024 : Winning 30 0x200003 0x400000000024 :=
  nodePacked 38 3 false
    [(0x3777bbbbdd9def08, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x80000000400010, .force 41 61 (.force 44 35 (.force 42 63 (.force 40 43 (.force 32 36 (.force 16 48 (.force 47 37 (.force 26 31 (.force 56 11 (.force 24 8 (.fork 20 28 60))))))))))),
    (0xc8080404220200c0, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x1000, .force 41 61 (.force 55 4 (.force 35 44 (.force 63 42 (.force 51 59 (.force 3 19 (.force 23 43 (.fork 22 20 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000000028 : Winning 30 0x200003 0x400000000028 :=
  nodePacked 38 2 false
    [(0x7777bbbbddddee04, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x88000000000110, .force 41 61 (.force 35 44 (.force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.force 16 48 (.force 26 31 (.force 50 14 (.force 58 10 (.force 62 54 (.force 2 22 (.fork 34 18 33))))))))))))),
    (0x8000004220200c0, .force 41 61 (.force 44 35 (.force 4 55 (.force 12 8 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))),
    (0x1000, .force 55 4 (.force 61 41 (.force 63 42 (.force 51 59 (.force 17 34 (.force 49 33 (.force 53 57 (.fork 48 50 58)))))))),
    (0x40000000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x8000000000000000, .force 4 55 (.force 12 8 (.force 51 25 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 54 57 (.fork 22 6 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000000104 : Winning 30 0x200003 0x400000000104 :=
  nodePacked 37 3 false
    [(0xddddbdddddddded8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 40 43 (.force 44 36 (.force 35 38 (.fork 33 34 45))))))),
    (0x2202020222022000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000002004 : Winning 30 0x200003 0x400000002004 :=
  nodePacked 26 3 false
    [(0x7bde3bde7bde0fd8, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842084200000d020, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x1000180010000, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000004004 : Winning 30 0x200003 0x400000004004 :=
  nodePacked 10 3 false
    [(0x3bfebbde1bde2bd8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25))))))),
    (0x84010401a4011000, .force 5 15 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200403_400040004004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200403_4000400000004004,
     True.intro⟩

public theorem win_200003_400000004008 : Winning 30 0x200003 0x400000004008 :=
  nodePacked 25 2 false
    [(0x9dddbddd9ddd9dd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 17 29 (.force 12 4 (.fork 51 34 38))))),
    (0x20000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 5 13 (.fork 10 11 15)))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59)))))))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4044002000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4440002000000000,
     True.intro⟩

public theorem win_200003_400000010004 : Winning 30 0x200003 0x400000010004 :=
  nodePacked 25 3 false
    [(0xddddbddddddcddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 17 29 (.force 12 4 (.fork 51 34 38))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 42 59 63)))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000010008 : Winning 30 0x200003 0x400000010008 :=
  nodePacked 25 2 false
    [(0xddddbddddddcddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 5 13 (.fork 10 11 15)))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000020004 : Winning 30 0x200003 0x400000020004 :=
  nodePacked 26 3 false
    [(0x7bde3bde7bdc7fd8, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x21802180018020, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58))))))),
    (0x8400040000000000, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 22 3 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000020008 : Winning 30 0x200003 0x400000020008 :=
  nodePacked 26 2 false
    [(0x7bfe3bde7bdc7bd4, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x1802180018020, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58))))))),
    (0x8400000000000400, .force 16 31 (.force 48 32 (.force 15 37 (.force 41 61 (.force 56 11 (.force 60 52 (.force 30 45 (.force 22 18 (.fork 20 23 40))))))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000100010 : Winning 30 0x200003 0x400000100010 :=
  nodePacked 37 2 false
    [(0xdfcd9dcdfdcdddcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000000b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_800000000070000,
     True.intro⟩

public theorem win_200003_400000100020 : Winning 30 0x200003 0x400000100020 :=
  nodePacked 17 2 false
    [(0x77f7bbbbddcdeecc, .force 25 29 (.force 51 34 (.force 42 63 (.force 12 38 (.fork 8 4 59))))),
    (0x808044022001110, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.fork 41 45 61))))))),
    (0x8000000400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000104000 : Winning 30 0x200003 0x400000104000 :=
  nodePacked 37 2 false
    [(0x9fdd9dddbdcd9ddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b00000000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e00000000010000,
     True.intro⟩

public theorem win_200003_400000110000 : Winning 30 0x200003 0x400000110000 :=
  nodePacked 25 2 false
    [(0x7777bbbbccccefec, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x8888044400001010, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_40000000000b0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4000000000070000,
     True.intro⟩

public theorem win_200003_400000120000 : Winning 30 0x200003 0x400000120000 :=
  nodePacked 15 2 false
    [(0x7adc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xffffbfffffcd0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000400010 : Winning 30 0x200003 0x400000400010 :=
  nodePacked 37 2 false
    [(0x7bde3bdf7b9e7bcc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8401840084018400, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000400020 : Winning 30 0x200003 0x400000400020 :=
  nodePacked 51 2 false
    [(0x77b7bbbbdd9dee8c, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))),
    (0x800004002000050, .force 3 2 (.force 19 35 (.force 41 61 (.force 42 63 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))),
    (0x40000420021100, .force 41 61 (.force 3 2 (.force 35 19 (.force 38 44 (.force 55 4 (.fork 63 42 59)))))),
    (0x8000040000000000, .force 2 3 (.force 34 17 (.force 50 18 (.force 48 49 (.force 16 32 (.force 26 31 (.force 38 14 (.force 4 55 (.fork 12 8 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000404000 : Winning 30 0x200003 0x400000404000 :=
  nodePacked 26 2 false
    [(0x3bde3bde3b9e0fdc, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x40000000020, .force 16 31 (.force 41 61 (.force 11 56 (.force 48 32 (.force 37 15 (.force 33 45 (.fork 3 2 18))))))),
    (0x21800180013000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))),
    (0x2000008000, .force 16 31 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x8400000000000000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 37 48 (.fork 5 10 53))))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_4000000040005000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_4000400040001000,
     True.intro⟩

public theorem win_200003_400000410000 : Winning 30 0x200003 0x400000410000 :=
  nodePacked 25 2 false
    [(0x7777bbbbdd9ceeec, .force 42 63 (.force 8 59 (.force 17 29 (.force 12 4 (.fork 51 34 38))))),
    (0x8888044400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000420000 : Winning 30 0x200003 0x400000420000 :=
  nodePacked 15 2 false
    [(0x4000000000002bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x1420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xbfffbbffff9d4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x40000000000, .force 5 10 (.force 9 13 (.force 37 53 (.force 26 48 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400002000004 : Winning 30 0x200003 0x400002000004 :=
  nodePacked 26 3 false
    [(0x7bde3bde79de7fd8, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420842000008020, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x1000180010000, .force 41 61 (.force 11 56 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 15 7 (.fork 10 5 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400010000004 : Winning 30 0x200003 0x400010000004 :=
  nodePacked 37 3 false
    [(0xdfdd9ddfcdddddd8, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 40 43 (.force 44 36 (.force 35 38 (.fork 33 34 45))))))),
    (0x2002220022022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400010000008 : Winning 30 0x200003 0x400010000008 :=
  nodePacked 37 2 false
    [(0xcdddbdddcd9ddfd4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x3202020222422000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400010100000 : Winning 30 0x200003 0x400010100000 :=
  nodePacked 16 2 false
    [(0x7bfebbde0bce6bdc, .force 48 32 (.force 26 31 (.force 42 63 (.force 15 37 (.fork 10 5 58))))),
    (0x20e4009420, .force 48 32 (.force 3 2 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x1000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400010400000 : Winning 30 0x200003 0x400010400000 :=
  nodePacked 25 2 false
    [(0xddcdbdddcd9ddd5c, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x22320222000022a0, .force 42 63 (.force 8 59 (.force 17 29 (.force 12 4 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400020000004 : Winning 30 0x200003 0x400020000004 :=
  nodePacked 12 3 false
    [(0x1148d1d00008, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))),
    (0x110, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 3 22 (.force 9 6 (.force 25 57 (.force 38 51 (.fork 44 28 35))))))))),
    (0xce7f8cb70e0fcee0, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x2000, .force 8 4 (.force 42 63 (.force 25 59 (.force 61 41 (.force 51 38 (.force 17 34 (.force 49 33 (.force 53 57 (.force 37 5 (.force 32 47 (.fork 48 16 50))))))))))),
    (0x20000000000, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 32 47 (.fork 48 16 50))))))))),
    (0x1180200000000000, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 61 41 (.fork 53 5 57))))))))),
    (0x2000000000000000, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.force 17 34 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400040000004 : Winning 30 0x200003 0x400040000004 :=
  nodePacked 25 3 false
    [(0x3777bbbb9dddaee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x8888044400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 42 63 (.fork 8 11 59)))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59)))))))))]
    [14, 62] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4064000000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4424000000000000,
     True.intro⟩

public theorem win_200003_400040000008 : Winning 30 0x200003 0x400040000008 :=
  nodePacked 25 2 false
    [(0x9dddbddd9ddd9dd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 42 63 (.fork 8 11 59)))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59)))))))))]
    [14, 62] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4044002000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4404002000000000,
     True.intro⟩

public theorem win_200003_400040004000 : Winning 30 0x200003 0x400040004000 :=
  nodePacked 62 2 false
    [(0xfffb9ffbfdfbffc, .force 61 41 (.fork 63 42 60)),
    (0x3000020000000000, .force 2 3 (.fork 42 22 63))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym163 (by decide +kernel) (by decide +kernel) win_184008000_2e00000000,
     transportedSparse sym163 (by decide +kernel) (by decide +kernel) win_184008000_1000e00000000,
     True.intro⟩

public theorem win_200003_400040100000 : Winning 30 0x200003 0x400040100000 :=
  nodePacked 37 2 false
    [(0x9fdd9dddbdcd9ddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [14, 62] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b00000000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d00000000010000,
     True.intro⟩

public theorem win_200003_400040400000 : Winning 30 0x200003 0x400040400000 :=
  nodePacked 26 2 false
    [(0x3bdebbde0b9e2bdc, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x421000130001420, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x2000008000, .force 16 31 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x8000000080010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))),
    (0x40000000000, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))))))]
    [14, 62] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_4000000040005000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_4000400000005000,
     True.intro⟩

public theorem win_200003_400100000004 : Winning 30 0x200003 0x400100000004 :=
  nodePacked 37 3 false
    [(0xddddbddcdddddfd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 3 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))))),
    (0x2202020222022000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400400000004 : Winning 30 0x200003 0x400400000004 :=
  nodePacked 38 3 false
    [(0x3000000000000008, .force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))))),
    (0x80000000000010, .force 41 61 (.force 35 44 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 51 19 (.force 57 54 (.fork 25 9 12))))))))),
    (0xce7bacb0ee0beee0, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x20000000100, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 48 50 58))))))))),
    (0x1000, .force 55 4 (.force 63 42 (.force 51 59 (.force 41 61 (.force 35 44 (.force 3 19 (.force 23 43 (.fork 22 20 60)))))))),
    (0x100110b11d00000, .force 4 55 (.force 12 8 (.force 25 51 (.force 41 61 (.force 9 57 (.force 5 13 (.fork 6 3 7)))))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_8000b0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_8000e0000000,
     True.intro⟩

public theorem win_200003_400400000008 : Winning 30 0x200003 0x400400000008 :=
  nodePacked 38 2 false
    [(0x4f77a0b0eec6eee4, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))),
    (0x80000000000010, .force 41 61 (.force 35 44 (.force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.force 16 48 (.force 26 31 (.force 50 14 (.force 11 56 (.force 59 27 (.force 8 25 (.fork 10 9 58))))))))))))),
    (0x20000080100, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 48 50 58))))))))),
    (0x800001000, .force 55 4 (.force 61 41 (.force 63 42 (.force 51 59 (.force 60 62 (.force 54 57 (.force 53 52 (.force 5 37 (.force 22 6 (.force 9 13 (.fork 20 23 40))))))))))),
    (0xd0311110000, .force 61 41 (.force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.force 13 45 (.force 37 49 (.fork 5 9 53)))))))),
    (0x3000100000000000, .force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))))),
    (0x8000000000000, .force 4 55 (.force 61 41 (.force 12 8 (.force 63 42 (.force 60 62 (.force 44 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 53 5 (.fork 48 24 58))))))))))),
    (0x8000000000000000, .force 4 55 (.force 12 8 (.force 51 25 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 54 57 (.fork 22 6 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400400100000 : Winning 30 0x200003 0x400400100000 :=
  nodePacked 38 2 false
    [(0x200400000040000c, .force 4 55 (.force 12 8 (.force 63 42 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))))),
    (0xc080000000000010, .force 41 61 (.force 35 44 (.force 3 2 (.force 51 19 (.force 12 25 (.force 6 9 (.fork 22 54 60))))))),
    (0xf3bbdbbff8beca0, .force 41 61 (.force 4 55 (.force 3 2 (.force 22 60 (.force 12 8 (.fork 6 9 54)))))),
    (0x1040000000001340, .force 3 2 (.force 63 42 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 55 4 59)))))),
    (0x20000040000, .force 4 55 (.force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 5 7 (.fork 10 14 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400400400000 : Winning 30 0x200003 0x400400400000 :=
  nodePacked 38 2 false
    [(0x400094000008000c, .force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))))),
    (0x80000000000110, .force 42 63 (.force 3 2 (.force 41 61 (.force 35 44 (.force 40 43 (.force 60 20 (.force 51 19 (.force 57 54 (.fork 25 9 12))))))))),
    (0x177709b3fd97fee0, .force 63 42 (.force 55 4 (.force 51 59 (.force 41 61 (.force 35 44 (.fork 3 2 19)))))),
    (0xa808220802000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 9 6 (.force 5 13 (.force 37 53 (.force 36 39 (.force 48 24 (.fork 15 10 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420000000010 : Winning 30 0x200003 0x420000000010 :=
  nodePacked 15 2 false
    [(0x7bde39df7bde7bcc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421002004010420, .force 3 2 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x8000840080000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420000000020 : Winning 30 0x200003 0x420000000020 :=
  nodePacked 17 2 false
    [(0x3000b0005000c, .force 51 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xfff4bdf0ffd8ffd0, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))))),
    (0x8000000000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 25 29 (.force 26 31 (.force 24 27 (.force 42 63 (.force 12 36 (.fork 8 4 59))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420000000400 : Winning 30 0x200003 0x420000000400 :=
  nodePacked 48 2 false
    [(0x7bde39de7bde7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x10000, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 35 32 (.force 25 29 (.force 63 42 (.force 43 23 (.force 47 39 (.force 15 31 (.force 26 37 (.force 27 24 (.fork 11 7 59))))))))))))),
    (0x100000000, .force 3 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 63 42 (.force 58 53 (.force 43 23 (.force 62 54 (.force 60 61 (.force 20 40 (.force 52 56 (.force 36 4 (.force 24 12 (.force 16 28 (.force 26 31 (.force 37 15 (.fork 38 14 39)))))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420000004000 : Winning 30 0x200003 0x420000004000 :=
  nodePacked 37 2 false
    [(0x3bdeb09a3bde3bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8400, .force 63 42 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59)))))))),
    (0x84010d4584010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b00000000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e00000000008000,
     True.intro⟩

public theorem win_200003_420000010000 : Winning 30 0x200003 0x420000010000 :=
  nodePacked 12 2 false
    [(0x7777b9bbdddceeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 53 37 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 25 29 (.fork 51 34 38)))))))))),
    (0x8888044422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420000020000 : Winning 30 0x200003 0x420000020000 :=
  nodePacked 15 2 false
    [(0x7bde39df7bd07bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x84218420800d0000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420010000000 : Winning 30 0x200003 0x420010000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 42 63 (.force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xffffbdffefdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420040000000 : Winning 30 0x200003 0x420040000000 :=
  nodePacked 37 2 false
    [(0x3bde39df3bde3bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59)))))))),
    (0x8401840084010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [14, 62] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b00000000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d00000000008000,
     True.intro⟩

public theorem win_200003_440000000010 : Winning 30 0x200003 0x440000000010 :=
  nodePacked 17 2 false
    [(0x400900090045000c, .force 49 33 (.force 25 29 (.force 41 61 (.force 9 57 (.fork 13 5 37))))),
    (0xbff4bbf0ff98ffe0, .force 34 51 (.force 3 2 (.force 33 49 (.force 48 18 (.fork 32 16 35))))),
    (0x2000200000000, .force 3 2 (.force 25 29 (.force 41 61 (.force 22 60 (.force 19 28 (.fork 51 34 35))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_400040000010400,
     True.intro⟩

public theorem win_200003_440000000020 : Winning 30 0x200003 0x440000000020 :=
  nodePacked 38 2 false
    [(0x400002000040000c, .force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 36 39 (.force 20 52 (.force 48 24 (.force 16 32 (.fork 26 15 31))))))))))),
    (0x9ff309b3dd91efd0, .force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))),
    (0x2001000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 54 6 (.force 55 4 (.force 7 39 (.fork 52 37 53)))))))),
    (0x200cb00c200e0000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_440000004000 : Winning 30 0x200003 0x440000004000 :=
  nodePacked 26 2 false
    [(0x3110000000400ccc, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.force 51 50 (.fork 17 33 34)))))))),
    (0x8eceb99bbb9f3310, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.fork 5 10 53)))))),
    (0x21002000008020, .force 16 31 (.force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30)))))))),
    (0x20000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 33 18 (.fork 49 17 25))))))))]
    [30, 34, 38, 62] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_c000000040004000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_e000000040000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_d000000040000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_c000400040000000,
     True.intro⟩

public theorem win_200003_440000010000 : Winning 30 0x200003 0x440000010000 :=
  nodePacked 38 2 false
    [(0x400000000040000c, .force 41 61 (.force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.fork 9 5 57)))))))),
    (0x9ff309b3dd90eff0, .force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))),
    (0x2001000, .force 4 55 (.force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 7 37 (.fork 6 5 54)))))))),
    (0x200cb20c200e0000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_440000020000 : Winning 30 0x200003 0x440000020000 :=
  nodePacked 38 2 false
    [(0x100800400004, .force 4 55 (.force 12 8 (.force 25 51 (.force 41 61 (.force 9 57 (.force 5 13 (.fork 6 3 7))))))),
    (0x8, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x880000010000110, .force 3 2 (.force 41 61 (.force 22 60 (.force 6 54 (.force 12 9 (.force 35 44 (.fork 51 19 25))))))),
    (0xc77fa9b7ed9deee0, .force 4 55 (.force 41 61 (.force 44 35 (.force 12 8 (.force 60 28 (.fork 3 2 22)))))),
    (0x2001000, .force 55 4 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 39 (.force 52 37 (.fork 54 6 53)))))))),
    (0x1000020000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 25 51 (.force 13 49 (.fork 15 10 14))))))))),
    (0x2000000000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_440010000000 : Winning 30 0x200003 0x440010000000 :=
  nodePacked 38 2 false
    [(0x400000000040000c, .force 41 61 (.force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.fork 9 5 57)))))))),
    (0x8ff309b3cd91eff0, .force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))),
    (0x2001000, .force 4 55 (.force 3 2 (.force 41 61 (.force 22 60 (.force 44 35 (.force 20 23 (.force 52 36 (.force 7 37 (.fork 6 5 54))))))))),
    (0x300cb20c200e0000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_440040000000 : Winning 30 0x200003 0x440040000000 :=
  nodePacked 17 2 false
    [(0xd00090045000c, .force 61 41 (.force 49 33 (.force 53 57 (.force 37 5 (.fork 25 13 29))))),
    (0xbff0bbf0bf98bff0, .force 34 51 (.force 3 2 (.force 33 49 (.force 32 35 (.fork 48 16 18))))),
    (0x2000200000000, .force 34 51 (.force 3 2 (.force 25 29 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))))))]
    [14, 34, 62] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_444040000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_440040000000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_4440040000000000,
     True.intro⟩

public theorem win_200003_440400000000 : Winning 30 0x200003 0x440400000000 :=
  nodePacked 38 2 false
    [(0x50441000104c004c, .force 41 61 (.force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.fork 9 5 57)))))))),
    (0x87b309b3ed93ecb0, .force 41 61 (.force 35 44 (.force 3 2 (.force 51 19 (.force 12 25 (.force 6 9 (.fork 22 54 60))))))),
    (0x808200802001300, .force 4 55 (.force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 7 37 (.fork 6 5 54)))))))),
    (0x2000820000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 25 51 (.force 17 29 (.fork 49 13 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_480000000010 : Winning 30 0x200003 0x480000000010 :=
  nodePacked 37 2 false
    [(0xdfdd95ddfdddddcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_480000000020 : Winning 30 0x200003 0x480000000020 :=
  nodePacked 51 2 false
    [(0x3000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xfff4b3b1ffd0ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x44400020000, .force 3 2 (.force 19 35 (.force 41 61 (.force 22 60 (.force 23 20 (.force 28 25 (.force 31 27 (.force 26 16 (.fork 30 18 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_480000004000 : Winning 30 0x200003 0x480000004000 :=
  nodePacked 25 2 false
    [(0x9dddb5dd9ddd9ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4044800000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4440800000000000,
     True.intro⟩

public theorem win_200003_480000010000 : Winning 30 0x200003 0x480000010000 :=
  nodePacked 25 2 false
    [(0xddddb5dddddcdddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_480000020000 : Winning 30 0x200003 0x480000020000 :=
  nodePacked 15 2 false
    [(0x20003adc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8000000000000420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fffb7ffdfdd4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_480010000000 : Winning 30 0x200003 0x480010000000 :=
  nodePacked 25 2 false
    [(0xddddb5ddcddddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_480040000000 : Winning 30 0x200003 0x480040000000 :=
  nodePacked 25 2 false
    [(0x9dddb5dd9ddd9ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [14, 62] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4044800000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4404800000000000,
     True.intro⟩

end TicTacToe.Qubic
