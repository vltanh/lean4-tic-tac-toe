module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_22008 : Winning 30 0x200003 0x22008 :=
  nodePacked 37 2 false
    [(0x7bde7bdf7bdc5bd4, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x421000084018420, .force 41 61 (.force 42 63 (.force 47 32 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x8000800000000000, .force 5 53 (.force 15 10 (.force 48 26 (.force 41 61 (.force 45 33 (.force 60 30 (.force 52 56 (.force 22 7 (.fork 20 23 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_24008 : Winning 30 0x200003 0x24008 :=
  nodePacked 26 2 false
    [(0x7bfe7bde7bdc3bd4, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x1802180018020, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58))))))),
    (0x8400000000000400, .force 16 31 (.force 48 32 (.force 15 37 (.force 41 61 (.force 56 11 (.force 60 52 (.force 30 45 (.force 22 18 (.fork 20 23 40))))))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40104 : Winning 30 0x200003 0x40104 :=
  nodePacked 34 3 false
    [(0x22b000002022028, .force 42 63 (.force 38 46 (.force 41 61 (.force 43 40 (.force 35 44 (.force 47 39 (.fork 32 33 37))))))),
    (0xddd4fdd9ddd9ded0, .force 17 51 (.force 25 29 (.force 49 33 (.force 37 13 (.force 61 41 (.fork 53 5 57)))))),
    (0x2000020020000000, .force 17 51 (.force 33 49 (.force 32 35 (.force 48 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53)))))))),
    (0x2200000000, .force 41 61 (.force 42 63 (.force 40 43 (.force 38 46 (.force 4 55 (.force 44 35 (.force 36 32 (.fork 20 52 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40404 : Winning 30 0x200003 0x40404 :=
  nodePacked 34 3 false
    [(0x7f77bbbbfdd0aaa8, .force 51 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8080444000091110, .force 17 51 (.force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))),
    (0x8000002020000, .force 41 61 (.force 42 63 (.force 43 40 (.force 38 46 (.force 35 44 (.force 47 39 (.fork 32 33 37)))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200403_400040044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200403_4000400000044,
     True.intro⟩

public theorem win_200003_40408 : Winning 30 0x200003 0x40408 :=
  nodePacked 48 2 false
    [(0x7bde7bde7bda7bd4, .force 16 32 (.force 26 31 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x420002000000020, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 42 63 (.force 60 52 (.fork 40 20 43))))))),
    (0x800184018000, .force 61 41 (.force 63 42 (.force 58 53 (.force 60 62 (.force 40 20 (.force 56 52 (.force 59 57 (.force 55 51 (.force 4 38 (.fork 8 12 24)))))))))),
    (0x8000040000000000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 24 28 (.force 25 27 (.force 9 57 (.force 13 5 (.fork 37 15 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_42004 : Winning 30 0x200003 0x42004 :=
  nodePacked 34 3 false
    [(0x7777bbbbddd9cee8, .force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25))))),
    (0x404020001110, .force 17 51 (.force 33 49 (.force 32 35 (.force 42 63 (.force 37 47 (.fork 41 45 61)))))),
    (0x888000002020000, .force 41 61 (.force 42 63 (.force 43 40 (.force 38 46 (.force 35 44 (.force 47 39 (.fork 32 33 37))))))),
    (0x8000040000000000, .force 17 51 (.force 33 49 (.force 32 35 (.force 48 16 (.force 41 61 (.force 37 45 (.force 29 25 (.force 15 26 (.fork 5 10 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_44004 : Winning 30 0x200003 0x44004 :=
  nodePacked 34 3 false
    [(0x3f77bbbbbdd0aaa8, .force 51 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xc080444040091110, .force 61 41 (.force 17 51 (.force 49 33 (.force 53 57 (.force 25 29 (.fork 37 5 13)))))),
    (0x8000002020000, .force 41 61 (.force 42 63 (.force 43 40 (.force 38 46 (.force 35 44 (.force 47 39 (.fork 32 33 37)))))))]
    [6, 10] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200403_4000000040044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200403_4000400000044,
     True.intro⟩

public theorem win_200003_44008 : Winning 30 0x200003 0x44008 :=
  nodePacked 48 2 false
    [(0x7bdefbde7bda3bd4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x2180018020, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0x420000004000400, .force 32 16 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 34 35 (.fork 17 49 51))))))),
    (0x8000040000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 24 28 (.force 25 27 (.force 9 57 (.force 5 13 (.fork 37 15 53)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80104 : Winning 30 0x200003 0x80104 :=
  nodePacked 37 3 false
    [(0xddddfdddddd5ded8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2202020222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80404 : Winning 30 0x200003 0x80404 :=
  nodePacked 25 3 false
    [(0xddfdfdddddd59998, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58)))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0000200000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0000200000000,
     True.intro⟩

public theorem win_200003_80408 : Winning 30 0x200003 0x80408 :=
  nodePacked 51 2 false
    [(0x77f7bbbbddd5eae4, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8800444000001110, .force 41 61 (.force 17 34 (.force 49 33 (.force 25 29 (.force 13 37 (.fork 9 5 57)))))),
    (0x422020000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_82004 : Winning 30 0x200003 0x82004 :=
  nodePacked 37 3 false
    [(0x7fde7bdefbd61b98, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x2100000401c460, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000840100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_84004 : Winning 30 0x200003 0x84004 :=
  nodePacked 10 3 false
    [(0x7bfefbde7bd63bd8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 8 9 (.force 43 40 (.fork 59 25 27))))))),
    (0x8401040184010000, .force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_84008 : Winning 30 0x200003 0x84008 :=
  nodePacked 51 2 false
    [(0x7777fbbbddd5aee4, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044000001110, .force 41 61 (.force 17 34 (.force 49 33 (.force 25 29 (.force 13 37 (.fork 9 5 57)))))),
    (0x422020000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100018 : Winning 30 0x200003 0x100018 :=
  nodePacked 37 2 false
    [(0x7bce7bcf7bce7bc4, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x8401840084018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20000b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2000070000,
     True.intro⟩

public theorem win_200003_100024 : Winning 30 0x200003 0x100024 :=
  nodePacked 17 3 false
    [(0x77f3fbbbddc9eec8, .force 51 34 (.force 25 29 (.force 42 63 (.force 12 38 (.fork 8 4 59))))),
    (0x4022041110, .force 33 49 (.force 34 51 (.force 32 35 (.force 41 61 (.force 42 63 (.fork 37 45 47)))))),
    (0xc000400000000, .force 33 49 (.force 25 29 (.force 41 61 (.force 42 63 (.force 43 40 (.force 57 9 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))))),
    (0x8800040000000000, .force 34 51 (.force 41 61 (.force 33 49 (.force 32 35 (.force 48 16 (.force 37 45 (.force 3 18 (.force 26 15 (.force 56 11 (.fork 60 22 52))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100028 : Winning 30 0x200003 0x100028 :=
  nodePacked 51 2 false
    [(0x7777bbbbddcdefc4, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x404422021010, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x8880040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100030 : Winning 30 0x200003 0x100030 :=
  nodePacked 37 2 false
    [(0x50004a405a00c, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0xdfeaddc85bca5f00, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x100000000, .force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 15 30 (.force 26 48 (.fork 11 7 56))))))),
    (0x200000000, .force 41 61 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 7 11 (.fork 22 52 60)))))))),
    (0x2000220000000000, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))]
    [6, 7, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2000000030002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_200030002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b0002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_70002,
     True.intro⟩

public theorem win_200003_100050 : Winning 30 0x200003 0x100050 :=
  nodePacked 37 2 false
    [(0x800184008401c404, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x7fce7bcf7bce3b88, .force 5 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x20000000000000, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))]
    [5, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2000000030002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20000000b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2000000070000,
     True.intro⟩

public theorem win_200003_100060 : Winning 30 0x200003 0x100060 :=
  nodePacked 4 2 false
    [(0x7f77bbbfddcdee8c, .force 12 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x1100, .force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))),
    (0x8008440022020000, .force 12 8 (.force 3 2 (.force 41 61 (.force 38 55 (.force 44 35 (.fork 60 22 28)))))),
    (0x4000000000, .force 3 2 (.force 8 12 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 40 43 (.force 56 24 (.fork 11 10 26))))))))),
    (0x80000000000000, .force 2 3 (.force 12 8 (.force 61 41 (.force 63 42 (.force 29 46 (.force 45 13 (.force 60 62 (.force 28 44 (.fork 30 15 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100090 : Winning 30 0x200003 0x100090 :=
  nodePacked 37 2 false
    [(0xdfcdddcdfdcddd4c, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x20000000000000, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))]
    [5, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_200030002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2000b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_200070000,
     True.intro⟩

public theorem win_200003_1000a0 : Winning 30 0x200003 0x1000a0 :=
  nodePacked 4 2 false
    [(0x7777bbbbddcdee4c, .force 63 42 (.force 12 8 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0x2001100, .force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))),
    (0x8800440420020000, .force 12 8 (.force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.fork 38 51 55)))))),
    (0x88004000000000, .force 3 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100104 : Winning 30 0x200003 0x100104 :=
  nodePacked 37 3 false
    [(0xddddfdddddcdded8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2202020222022000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100110 : Winning 30 0x200003 0x100110 :=
  nodePacked 37 2 false
    [(0xdfcdddcdddcddccc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_200b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20070000,
     True.intro⟩

public theorem win_200003_100120 : Winning 30 0x200003 0x100120 :=
  nodePacked 51 2 false
    [(0x7777fbbbddcdeecc, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0x8880044022001010, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 63 42 (.fork 55 4 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100210 : Winning 30 0x200003 0x100210 :=
  nodePacked 37 2 false
    [(0xddcdfdcdddcddd0c, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x22020202220220c0, .force 5 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b2000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_72000,
     True.intro⟩

public theorem win_200003_100220 : Winning 30 0x200003 0x100220 :=
  nodePacked 51 2 false
    [(0x77f7fbbbddcdeccc, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))),
    (0x8800044022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100410 : Winning 30 0x200003 0x100410 :=
  nodePacked 5 2 false
    [(0xdfcdddcdfdcdd0cc, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x2022b00, .force 3 2 (.force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45))))))),
    (0x2200000000, .force 3 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 42 (.fork 12 6 46))))))),
    (0x220000000000, .force 3 2 (.force 9 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))),
    (0x2000000000000, .force 2 3 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.force 37 53 (.force 63 42 (.force 12 46 (.force 15 14 (.force 26 48 (.fork 31 16 47))))))))))),
    (0x20000000000000, .force 2 3 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.force 37 49 (.force 63 42 (.force 12 46 (.force 15 14 (.force 26 48 (.fork 31 16 47))))))))))),
    (0x2000000000000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 3 2 (.force 51 34 (.force 42 63 (.force 32 47 (.fork 48 16 50)))))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_1000100410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_10000000100410,
     True.intro⟩

public theorem win_200003_100420 : Winning 30 0x200003 0x100420 :=
  nodePacked 51 2 false
    [(0x77f7fbbbddcdeacc, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))),
    (0x8800044022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100480 : Winning 30 0x200003 0x100480 :=
  nodePacked 37 2 false
    [(0xdfddddddddcdd95c, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100500 : Winning 30 0x200003 0x100500 :=
  nodePacked 9 2 false
    [(0xddfdfdddddcdd8dc, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2200002020, .force 63 42 (.force 41 61 (.force 25 57 (.force 29 17 (.force 12 46 (.fork 3 2 6)))))),
    (0x2202020022020000, .force 5 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100600 : Winning 30 0x200003 0x100600 :=
  nodePacked 8 2 false
    [(0x77e7fbabddcde8ec, .force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x8005422021010, .force 3 2 (.force 41 61 (.force 60 22 (.force 42 63 (.force 40 43 (.force 56 24 (.force 26 11 (.force 16 31 (.fork 48 32 52))))))))),
    (0x40000000000, .force 4 12 (.force 3 2 (.force 41 61 (.force 22 60 (.force 38 55 (.force 6 54 (.force 7 5 (.force 11 15 (.force 26 56 (.force 14 50 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))))))))),
    (0x8810000000000000, .force 4 12 (.force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.force 60 22 (.force 51 19 (.force 17 34 (.force 33 49 (.force 37 45 (.force 39 36 (.force 15 27 (.fork 48 18 26)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100810 : Winning 30 0x200003 0x100810 :=
  nodePacked 37 2 false
    [(0xdfcdddcdddcdd5cc, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2000000b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_200000070000,
     True.intro⟩

public theorem win_200003_100820 : Winning 30 0x200003 0x100820 :=
  nodePacked 51 2 false
    [(0x7f77bbbbfdcde6cc, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8080444002001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100c00 : Winning 30 0x200003 0x100c00 :=
  nodePacked 9 2 false
    [(0xddfdfdddddcdd1dc, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2220022020, .force 3 2 (.force 42 63 (.force 41 61 (.force 25 57 (.force 8 59 (.fork 12 4 6)))))),
    (0x202000002000000, .force 13 5 (.force 3 2 (.force 63 42 (.force 61 41 (.force 29 45 (.fork 12 6 46)))))),
    (0x2000020000000000, .force 5 13 (.force 3 2 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_101010 : Winning 30 0x200003 0x101010 :=
  nodePacked 48 2 false
    [(0x7bce7bce7bce6fcc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 63 42 (.fork 53 5 58))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_1000000070000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_10000000b0000,
     True.intro⟩

public theorem win_200003_101020 : Winning 30 0x200003 0x101020 :=
  nodePacked 17 2 false
    [(0xc, .force 29 25 (.force 49 33 (.force 61 41 (.force 57 53 (.force 51 34 (.force 60 54 (.fork 63 42 62))))))),
    (0xfff0fff1ffc0efd0, .force 51 34 (.force 33 49 (.force 3 2 (.force 19 35 (.fork 18 16 48))))),
    (0x7000a000d0000, .force 25 29 (.force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.fork 51 34 54)))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.fork 41 60 61))))))),
    (0x8000000000000, .force 33 49 (.force 41 61 (.force 37 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_102004 : Winning 30 0x200003 0x102004 :=
  nodePacked 37 3 false
    [(0x7fde7bdefbce1b98, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x2100000401c460, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000840100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 22 3 (.force 52 7 (.fork 48 26 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_102010 : Winning 30 0x200003 0x102010 :=
  nodePacked 37 2 false
    [(0x7fce7bcf7bce5bcc, .force 5 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x20000000008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8001840084010000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.fork 3 2 22))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b0200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_70200,
     True.intro⟩

public theorem win_200003_102020 : Winning 30 0x200003 0x102020 :=
  nodePacked 51 2 false
    [(0x7f77bbbbddcdcecc, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080444022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_102400 : Winning 30 0x200003 0x102400 :=
  nodePacked 48 2 false
    [(0x7bde7bde7bce5bdc, .force 16 32 (.force 26 31 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 33 (.force 26 30 (.force 11 56 (.fork 15 7 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_104010 : Winning 30 0x200003 0x104010 :=
  nodePacked 37 2 false
    [(0xdfcdddcdfdcd9dcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2000000000b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_200000000070000,
     True.intro⟩

public theorem win_200003_104020 : Winning 30 0x200003 0x104020 :=
  nodePacked 51 2 false
    [(0x77f7bbbbddcdaecc, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800444022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_104080 : Winning 30 0x200003 0x104080 :=
  nodePacked 37 2 false
    [(0xdfdddddfddcd9d5c, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220022022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_104100 : Winning 30 0x200003 0x104100 :=
  nodePacked 37 2 false
    [(0xdfddddddddcd9cdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_104200 : Winning 30 0x200003 0x104200 :=
  nodePacked 48 2 false
    [(0x7bde7bde7bce3ddc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 3 2 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_104800 : Winning 30 0x200003 0x104800 :=
  nodePacked 25 2 false
    [(0xddfdfdddddcd95dc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_106000 : Winning 30 0x200003 0x106000 :=
  nodePacked 12 2 false
    [(0x7f77bbbfddcd8eec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x80440000020110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0x8008004022000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_108010 : Winning 30 0x200003 0x108010 :=
  nodePacked 5 2 false
    [(0xdfcdddcfddcd5dcc, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x2020200, .force 3 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 48 18 (.fork 32 16 47))))))),
    (0x20002000, .force 3 2 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.fork 63 42 58))))))),
    (0x22002000000000, .force 9 13 (.force 41 61 (.force 3 2 (.force 12 6 (.force 63 42 (.force 29 46 (.fork 25 17 57))))))),
    (0x2000220000000000, .force 53 37 (.force 13 9 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_1000108010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_20000070000,
     True.intro⟩

public theorem win_200003_108400 : Winning 30 0x200003 0x108400 :=
  nodePacked 25 2 false
    [(0xddfdddddddcd59dc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10c000 : Winning 30 0x200003 0x10c000 :=
  nodePacked 12 2 false
    [(0x7777bbbbfdcd2eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888000000000110, .force 3 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x404400020000, .force 8 4 (.force 3 2 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x8000040002000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 41 61 (.force 38 55 (.fork 22 54 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_110010 : Winning 30 0x200003 0x110010 :=
  nodePacked 12 2 false
    [(0x2220000020e00cc, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 15 14 (.fork 5 9 10)))))),
    (0x4620, .force 63 42 (.force 29 46 (.force 61 41 (.force 45 13 (.force 60 62 (.force 30 15 (.fork 28 31 44))))))),
    (0x5dcdb9efccc0a900, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8000440020000000, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28))))))),
    (0x2000020000000000, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))))))]
    [24, 28, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_70002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b0002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_200030002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_2000000030002,
     True.intro⟩

public theorem win_200003_110020 : Winning 30 0x200003 0x110020 :=
  nodePacked 25 2 false
    [(0x7777fbbbccccefcc, .force 17 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0x88004000001010, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0x8800040420020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_70010,
     True.intro⟩

public theorem win_200003_110040 : Winning 30 0x200003 0x110040 :=
  nodePacked 25 2 false
    [(0xddddfdddccccdf9c, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_100000000b0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10000000070000,
     True.intro⟩

public theorem win_200003_110080 : Winning 30 0x200003 0x110080 :=
  nodePacked 37 2 false
    [(0xdfdddddfccccdd5c, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x22000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 60 22 (.force 56 52 (.fork 26 11 15))))))),
    (0x22022200, .force 5 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.fork 15 10 30)))))),
    (0x2000220000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.force 13 9 (.fork 49 17 25)))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_210110000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_201110000,
     True.intro⟩

public theorem win_200003_110100 : Winning 30 0x200003 0x110100 :=
  nodePacked 25 2 false
    [(0xddfdfdddccccdcdc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 51 38 (.force 19 35 (.fork 22 28 60)))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8b0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_870000,
     True.intro⟩

public theorem win_200003_110200 : Winning 30 0x200003 0x110200 :=
  nodePacked 25 2 false
    [(0x77f7fbbbccccecec, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x8808044400001110, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 19 35 (.force 41 61 (.fork 22 28 60))))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_70080,
     True.intro⟩

public theorem win_200003_110400 : Winning 30 0x200003 0x110400 :=
  nodePacked 25 2 false
    [(0x77f7fbbbcccceaec, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x8808044400001110, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_800000000b0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80000000070000,
     True.intro⟩

public theorem win_200003_110800 : Winning 30 0x200003 0x110800 :=
  nodePacked 25 2 false
    [(0xddfdfdddccccd5dc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80000b0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000070000,
     True.intro⟩

public theorem win_200003_111000 : Winning 30 0x200003 0x111000 :=
  nodePacked 48 2 false
    [(0x2020200c202c, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0x5bdad9d9cec0cfd0, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58)))))),
    (0x4000600020000, .force 61 41 (.force 63 42 (.force 60 62 (.force 52 56 (.force 53 58 (.force 54 55 (.fork 57 49 51))))))),
    (0x2000020000000000, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))))))),
    (0x8420040000000000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 26 15 (.force 56 11 (.fork 60 22 52)))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_1000200020002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_3000000020002,
     True.intro⟩

public theorem win_200003_112000 : Winning 30 0x200003 0x112000 :=
  nodePacked 25 2 false
    [(0x7f77bbbfccc0ceec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x88004000000110, .force 29 17 (.force 41 61 (.force 9 57 (.force 3 2 (.force 63 42 (.fork 12 6 46)))))),
    (0x1000, .force 17 29 (.force 49 33 (.force 61 41 (.force 53 57 (.force 51 34 (.force 48 50 (.fork 63 42 58))))))),
    (0x80004400000e0000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x20000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0040,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_70040,
     True.intro⟩

public theorem win_200003_114000 : Winning 30 0x200003 0x114000 :=
  nodePacked 25 2 false
    [(0xddfdfdddcccc9ddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400000000b0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_40000000070000,
     True.intro⟩

public theorem win_200003_120020 : Winning 30 0x200003 0x120020 :=
  nodePacked 26 2 false
    [(0x8045000c, .force 41 61 (.force 11 56 (.force 42 63 (.force 10 58 (.force 8 9 (.force 59 25 (.fork 43 27 40))))))),
    (0xcffefdf03b88ffd0, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 41 61 (.fork 22 30 60)))))),
    (0x1001000f40000000, .force 31 16 (.force 3 2 (.force 63 42 (.force 41 61 (.force 11 56 (.fork 15 7 47)))))),
    (0x2000020000000000, .force 2 3 (.force 42 63 (.force 10 58 (.force 14 6 (.force 50 38 (.force 18 34 (.fork 22 30 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120040 : Winning 30 0x200003 0x120040 :=
  nodePacked 26 2 false
    [(0x7bdefbde7bcc7f9c, .force 16 31 (.force 48 32 (.force 63 42 (.force 37 15 (.fork 53 5 58))))),
    (0x8420042000008020, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 41 61 (.fork 22 30 60)))))),
    (0x1000180010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 42 63 (.fork 10 5 58))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
