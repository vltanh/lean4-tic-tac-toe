module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_34 : Winning 30 0x200003 0x34 :=
  nodePacked 25 3 false
    [(0xfff0fff0dff408, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0x5f000b000d000b00, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 42 63 (.force 32 47 (.fork 48 16 50))))))),
    (0x8000040000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x2000000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 51 34 (.force 38 12 (.force 50 48 (.force 26 14 (.force 24 27 (.force 16 31 (.force 28 20 (.fork 19 18 22)))))))))))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_30000000100010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20001000100010,
     True.intro⟩

public theorem win_200003_38 : Winning 30 0x200003 0x38 :=
  nodePacked 51 2 false
    [(0x4da7d0ebddcdcd04, .force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.force 40 20 (.fork 42 43 63))))))),
    (0x92500f1000100200, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0x200422023000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x2000000000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 42 63 (.fork 37 13 47)))))))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_70008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_b0008,
     True.intro⟩

public theorem win_200003_54 : Winning 30 0x200003 0x54 :=
  nodePacked 5 3 false
    [(0x7bde7bde7bde3b88, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4000, .force 10 15 (.force 13 9 (.force 41 61 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x8401840184018000, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x20002000000000, .force 10 15 (.force 41 61 (.force 9 13 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_454,
     True.intro⟩

public theorem win_200003_58 : Winning 30 0x200003 0x58 :=
  nodePacked 5 2 false
    [(0xddddddddddddcd84, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x1000, .force 9 13 (.force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48)))))),
    (0x2202220222022000, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20002000000000, .force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_258,
     True.intro⟩

public theorem win_200003_64 : Winning 30 0x200003 0x64 :=
  nodePacked 25 3 false
    [(0x3f77bbbfdd9daa08, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc000040000000100, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x1000, .force 41 61 (.force 9 57 (.force 42 63 (.force 40 43 (.force 8 59 (.force 56 24 (.fork 11 10 26))))))),
    (0x88404020420000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58)))))))]
    [4, 7, 10, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_30000000100010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_30001000000010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0000000000010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_70000000000010,
     True.intro⟩

public theorem win_200003_68 : Winning 30 0x200003 0x68 :=
  nodePacked 51 2 false
    [(0x7777bbbbdddded04, .force 17 34 (.force 25 29 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x422020000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x8880444000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32)))))))]
    [4, 7, 9, 12] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_70008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_e0008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_200060008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1000000060008,
     True.intro⟩

public theorem win_200003_70 : Winning 30 0x200003 0x70 :=
  nodePacked 7 2 false
    [(0x4, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 11 15 (.force 56 26 (.force 8 24 (.force 25 59 (.fork 9 10 57)))))))))),
    (0x4ffff1ffff0fbb00, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x4400, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x3000000000100000, .force 3 2 (.force 15 11 (.force 63 42 (.force 23 43 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))),
    (0x400000, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 2 (.force 11 15 (.force 56 26 (.force 8 24 (.force 25 59 (.fork 9 10 57)))))))))),
    (0xc0000800000, .force 3 2 (.force 15 11 (.force 41 61 (.force 22 60 (.force 37 52 (.force 33 45 (.fork 48 18 26))))))),
    (0x20000000000, .force 3 2 (.force 15 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))),
    (0x8000000000000000, .force 3 2 (.force 11 15 (.force 41 61 (.force 56 26 (.force 60 22 (.force 40 20 (.force 8 24 (.force 42 43 (.force 25 59 (.fork 9 10 57))))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200083_78,
     True.intro⟩

public theorem win_200003_94 : Winning 30 0x200003 0x94 :=
  nodePacked 5 3 false
    [(0xdfdddddfdddddd48, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x2002220022022200, .force 15 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x20002000000000, .force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_98 : Winning 30 0x200003 0x98 :=
  nodePacked 5 2 false
    [(0x7bde7bdf7bde7b44, .force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x8401840084010400, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x20002000000000, .force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_8098,
     True.intro⟩

public theorem win_200003_a4 : Winning 30 0x200003 0xa4 :=
  nodePacked 4 3 false
    [(0x3777bbbbdd9dee48, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0x401100, .force 38 55 (.force 41 61 (.force 42 63 (.force 40 43 (.force 44 35 (.force 36 32 (.fork 20 52 60))))))),
    (0xc808440422020000, .force 12 8 (.force 38 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x80004000000000, .force 8 12 (.force 41 61 (.force 42 63 (.force 40 43 (.force 56 24 (.force 11 26 (.force 9 10 (.fork 25 57 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_a8 : Winning 30 0x200003 0xa8 :=
  nodePacked 51 2 false
    [(0x7777bbbbdddd6704, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x404422021000, .force 61 41 (.force 63 42 (.force 60 62 (.force 57 54 (.force 53 49 (.force 59 55 (.fork 58 48 56))))))),
    (0x40000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 38 12 (.force 39 36 (.fork 15 26 27)))))))),
    (0x8880000000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 12 38 (.force 24 36 (.fork 26 15 27))))))))]
    [4, 6, 11, 15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_b0008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_e0008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000a0008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_80000000a0008,
     True.intro⟩

public theorem win_200003_b0 : Winning 30 0x200003 0xb0 :=
  nodePacked 6 2 false
    [(0x4, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 9 12 (.force 25 57 (.force 8 59 (.force 11 10 (.fork 56 24 26)))))))))),
    (0x4ffff1ffff0fff00, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xc0000900000, .force 3 2 (.force 12 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0x400000, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 2 (.force 9 12 (.force 25 57 (.force 8 59 (.force 11 10 (.fork 56 24 26)))))))))),
    (0x20000000000, .force 2 3 (.force 14 10 (.force 42 63 (.force 22 62 (.force 38 54 (.force 50 26 (.fork 34 18 46))))))),
    (0x3000000000000000, .force 3 2 (.force 12 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.fork 38 51 54)))))))),
    (0x8000000000000000, .force 3 2 (.force 9 12 (.force 41 61 (.force 25 57 (.force 29 17 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.force 11 10 (.fork 56 24 26)))))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200043_b8,
     True.intro⟩

public theorem win_200003_d0 : Winning 30 0x200003 0xd0 :=
  nodePacked 5 2 false
    [(0x90000c0000d04404, .force 37 53 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x2000020000000008, .force 15 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x4ffff1ffff0fbb00, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_e0 : Winning 30 0x200003 0xe0 :=
  nodePacked 4 2 false
    [(0x7f77bb3fdd5dee0c, .force 12 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x8840c022821100, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 12 8 (.force 38 55 (.force 41 61 (.force 44 35 (.force 3 2 (.fork 60 22 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10c : Winning 30 0x200003 0x10c :=
  nodePacked 37 4 false
    [(0xdfdddddddddddcd0, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_114 : Winning 30 0x200003 0x114 :=
  nodePacked 37 3 false
    [(0x7fde7bde7bde7ac8, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x8001840184018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_118 : Winning 30 0x200003 0x118 :=
  nodePacked 37 2 false
    [(0xdfdddddddddddcc4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_124 : Winning 30 0x200003 0x124 :=
  nodePacked 51 3 false
    [(0x3773fbbbdd99eec8, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0x800004022401010, .force 61 41 (.force 17 34 (.force 49 33 (.force 57 53 (.force 60 54 (.fork 63 42 62)))))),
    (0x4000400060000, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 35 19 (.force 57 54 (.force 38 44 (.fork 25 9 12))))))))),
    (0xc080040000000000, .force 41 61 (.force 17 34 (.force 25 29 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_128 : Winning 30 0x200003 0x128 :=
  nodePacked 51 2 false
    [(0x7777bbbbddddeec4, .force 17 34 (.force 25 29 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x404422021010, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x8880040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_144 : Winning 30 0x200003 0x144 :=
  nodePacked 10 3 false
    [(0x7bfefbde7bde7a08, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x8401040184010090, .force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 26 58 (.force 40 43 (.force 56 11 (.force 60 20 (.force 48 52 (.fork 16 31 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_184 : Winning 30 0x200003 0x184 :=
  nodePacked 37 3 false
    [(0xdfdddddddddddc58, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_214 : Winning 30 0x200003 0x214 :=
  nodePacked 37 3 false
    [(0x7fde7bde7bde79c8, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x8001840184018400, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_218 : Winning 30 0x200003 0x218 :=
  nodePacked 5 2 false
    [(0x7bde7bdf7bde6084, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x84018d00, .force 37 53 (.force 41 61 (.force 42 63 (.force 43 40 (.force 45 33 (.force 47 32 (.force 35 39 (.fork 44 38 46)))))))),
    (0x21002000000000, .force 15 10 (.force 61 41 (.force 63 42 (.force 60 62 (.force 45 30 (.force 29 13 (.force 47 31 (.fork 46 12 44)))))))),
    (0x400040000000000, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x8000800000000000, .force 37 53 (.force 41 61 (.force 33 45 (.force 15 10 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))]
    [6, 12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_258,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_1218,
     True.intro⟩

public theorem win_200003_224 : Winning 30 0x200003 0x224 :=
  nodePacked 38 3 false
    [(0x7f77bbbbddddecc8, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x88000022021110, .force 41 61 (.force 35 44 (.force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.fork 34 33 46))))))),
    (0x8000440400000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_228 : Winning 30 0x200003 0x228 :=
  nodePacked 51 2 false
    [(0x7777bbbbdddded84, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x800404022000010, .force 17 34 (.force 49 33 (.force 61 41 (.force 57 53 (.force 60 54 (.fork 63 42 62)))))),
    (0x400020000, .force 61 41 (.force 63 42 (.force 60 62 (.force 57 54 (.force 53 49 (.force 59 55 (.fork 58 48 56))))))),
    (0x8080040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32)))))))]
    [6, 12] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_200060008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1000200020008,
     True.intro⟩

public theorem win_200003_414 : Winning 30 0x200003 0x414 :=
  nodePacked 5 3 false
    [(0xdfdddddfdddd9088, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x22022b00, .force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 40 43 (.force 44 36 (.force 35 38 (.fork 33 34 45)))))))),
    (0x2000000000, .force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.force 44 35 (.force 60 28 (.fork 3 6 22)))))))))),
    (0x20000000000, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 42 63 (.force 8 59 (.force 32 47 (.force 48 16 (.force 15 26 (.force 51 34 (.fork 12 14 38))))))))))),
    (0x2000200000000000, .force 13 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 49 25 (.force 17 33 (.fork 51 34 50))))))))),
    (0x2000000000000, .force 9 13 (.force 37 53 (.force 41 61 (.force 57 25 (.force 42 63 (.force 32 47 (.force 40 43 (.force 44 36 (.force 35 38 (.fork 33 34 45)))))))))),
    (0x20000000000000, .force 9 13 (.force 41 61 (.force 42 63 (.force 40 43 (.force 57 25 (.force 60 20 (.force 3 22 (.force 51 54 (.force 34 17 (.force 38 46 (.fork 35 19 44)))))))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_454,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_4414,
     True.intro⟩

public theorem win_200003_418 : Winning 30 0x200003 0x418 :=
  nodePacked 37 2 false
    [(0xdfddddddddddd9c4, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_424 : Winning 30 0x200003 0x424 :=
  nodePacked 25 3 false
    [(0x7773bbbbddd9ab08, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8c404420061090, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))),
    (0x8800040000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0000000000010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0000000000010,
     True.intro⟩

public theorem win_200003_428 : Winning 30 0x200003 0x428 :=
  nodePacked 51 2 false
    [(0x7f77b3bbfd5deac4, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x404402821110, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x80800c0000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_484 : Winning 30 0x200003 0x484 :=
  nodePacked 5 3 false
    [(0xdfdddddfdddd9018, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x22022b00, .force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 40 43 (.force 44 36 (.force 35 38 (.fork 33 34 45)))))))),
    (0x2000000000, .force 42 63 (.force 9 13 (.force 41 61 (.force 25 57 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34)))))))),
    (0x20000000000, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))),
    (0x2000200000000000, .force 13 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 49 25 (.force 17 33 (.fork 51 34 50)))))))),
    (0x22000000000000, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_4c4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_4484,
     True.intro⟩

public theorem win_200003_488 : Winning 30 0x200003 0x488 :=
  nodePacked 25 2 false
    [(0xcfdddddfdd9d5154, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000402220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 41 61 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.force 56 26 (.fork 57 9 58)))))))]
    [11, 15] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000b000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80007000000000,
     True.intro⟩

public theorem win_200003_504 : Winning 30 0x200003 0x504 :=
  nodePacked 25 3 false
    [(0xdfdddddfdddd9098, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002020, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 13 5 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 12 6 (.force 14 15 (.force 44 28 (.fork 38 35 51)))))))))))]
    [6, 9, 11, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_a0000000800080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_a0008000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0000000800000,
     True.intro⟩

public theorem win_200003_508 : Winning 30 0x200003 0x508 :=
  nodePacked 37 2 false
    [(0xdfddddddddddd0d4, .force 41 61 (.force 33 45 (.force 5 53 (.force 49 17 (.fork 13 9 25))))),
    (0x20000002000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220220022000, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [9, 11] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2000002020002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2000202020000000,
     True.intro⟩

public theorem win_200003_604 : Winning 30 0x200003 0x604 :=
  nodePacked 25 3 false
    [(0xddddfddddddd9098, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 40 43 (.force 60 20 (.force 28 44 (.fork 22 3 19))))))))]
    [6, 8, 11, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0000000000080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_a0000000800080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_a0008000000080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0000000000080,
     True.intro⟩

public theorem win_200003_608 : Winning 30 0x200003 0x608 :=
  nodePacked 37 2 false
    [(0x7bdefbde7bde6014, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x8401040184018080, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [6, 8, 11, 12] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2002002000002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2000002020002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2000202000002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2000002002002000,
     True.intro⟩

public theorem win_200003_700 : Winning 30 0x200003 0x700 :=
  nodePacked 11 2 false
    [(0x404c, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))))),
    (0x4ffff0ffff8fb0b0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x90000c0000500000, .force 3 2 (.force 15 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x2000030000000000, .force 3 2 (.force 15 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_814 : Winning 30 0x200003 0x814 :=
  nodePacked 37 3 false
    [(0xdfddddddddddd5c8, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_818 : Winning 30 0x200003 0x818 :=
  nodePacked 15 2 false
    [(0x7bde7bdf7bde70c4, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20002000000720, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x8401840084010000, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_824 : Winning 30 0x200003 0x824 :=
  nodePacked 38 3 false
    [(0x7f77bbbbdddde6c8, .force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.fork 4 8 55))))),
    (0x88000022021110, .force 41 61 (.force 35 44 (.force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.fork 34 33 46))))))),
    (0x8000440400000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_828 : Winning 30 0x200003 0x828 :=
  nodePacked 51 2 false
    [(0x77f7f3bbdd5d6644, .force 17 34 (.force 25 29 (.force 42 63 (.force 12 38 (.fork 8 4 59))))),
    (0x4422821110, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x40000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 37 13 (.force 38 12 (.force 39 36 (.fork 15 26 27))))))))),
    (0x8800080000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 12 38 (.force 24 36 (.fork 26 15 27))))))))]
    [7, 15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000a0008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000800020008,
     True.intro⟩

public theorem win_200003_904 : Winning 30 0x200003 0x904 :=
  nodePacked 9 3 false
    [(0xddfdfdddddddd4d8, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2000002020, .force 41 61 (.force 25 57 (.force 29 17 (.force 63 42 (.force 12 46 (.force 3 6 (.force 22 60 (.fork 23 20 43)))))))),
    (0x2202020222020000, .force 5 13 (.force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_c04 : Winning 30 0x200003 0xc04 :=
  nodePacked 25 3 false
    [(0xddfdfddddddd9098, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002020, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 41 61 (.force 42 63 (.force 57 9 (.force 8 59 (.force 12 4 (.force 51 38 (.force 60 54 (.fork 40 20 43))))))))]
    [6, 8, 9, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0008000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_a0008000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_a0008000000080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0008000000000,
     True.intro⟩

public theorem win_200003_c08 : Winning 30 0x200003 0xc08 :=
  nodePacked 25 2 false
    [(0x77f7bbbbdddd6064, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001010, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 41 61 (.force 42 63 (.force 57 9 (.force 8 59 (.force 12 4 (.force 51 38 (.force 60 54 (.fork 40 20 43))))))))]
    [7, 8, 9, 15] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000b000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000a000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000a000000080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000e000000000,
     True.intro⟩

public theorem win_200003_d00 : Winning 30 0x200003 0xd00 :=
  nodePacked 9 2 false
    [(0xddfdfdddddddd0dc, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x202002222022020, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x2000020000000000, .force 5 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_e00 : Winning 30 0x200003 0xe00 :=
  nodePacked 8 2 false
    [(0x77f7f3bbd5dde0ec, .force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x80800442a021010, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x40000000000, .force 4 12 (.force 3 2 (.force 41 61 (.force 38 55 (.force 22 60 (.force 6 54 (.force 7 5 (.force 20 23 (.fork 52 36 37))))))))),
    (0x8000080000000000, .force 12 4 (.force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1014 : Winning 30 0x200003 0x1014 :=
  nodePacked 37 3 false
    [(0xdfddddddddddcdc8, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1024 : Winning 30 0x200003 0x1024 :=
  nodePacked 17 3 false
    [(0xd01d9d0ffd9efd8, .force 61 41 (.force 51 34 (.force 49 33 (.force 57 53 (.force 60 54 (.fork 63 42 62)))))),
    (0x8000000000040000, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 41 61 (.force 37 45 (.force 26 15 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 47))))))))))),
    (0x40b2042b00000000, .force 51 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x4c000400000000, .force 33 49 (.force 41 61 (.force 37 45 (.force 42 63 (.force 32 47 (.force 48 16 (.force 40 43 (.force 60 20 (.fork 3 18 22))))))))),
    (0x3200220000000000, .force 49 33 (.force 51 34 (.force 50 48 (.force 25 29 (.force 63 42 (.force 55 59 (.force 38 4 (.force 26 14 (.force 31 16 (.force 15 47 (.fork 27 24 39)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1028 : Winning 30 0x200003 0x1028 :=
  nodePacked 51 2 false
    [(0xd04d9d0ff99ed94, .force 17 34 (.force 49 33 (.force 61 41 (.force 57 53 (.force 60 54 (.fork 63 42 62)))))),
    (0x2f00060000, .force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 58 56 (.fork 53 48 49))))))),
    (0x72f0220000400000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 42 63 (.force 37 47 (.fork 25 13 29))))))),
    (0x8000040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 29 25 (.force 61 41 (.force 57 53 (.force 45 13 (.force 60 54 (.force 15 30 (.force 26 37 (.fork 16 31 32))))))))))),
    (0x3000000000000, .force 61 41 (.force 63 42 (.force 55 59 (.force 4 38 (.force 60 62 (.force 54 57 (.force 52 53 (.fork 20 36 40))))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1000000060008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1000200020008,
     True.intro⟩

public theorem win_200003_1104 : Winning 30 0x200003 0x1104 :=
  nodePacked 37 3 false
    [(0xddddfdddddddccd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29))))),
    (0x20000000000220, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2202020222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200c : Winning 30 0x200003 0x200c :=
  nodePacked 37 4 false
    [(0x7bde7bdefbde1b90, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x42100000401c460, .force 41 61 (.force 42 63 (.force 47 32 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8000800100000000, .force 5 53 (.force 15 10 (.force 48 26 (.force 41 61 (.force 45 33 (.force 60 30 (.force 52 56 (.force 22 7 (.fork 20 23 40))))))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2014 : Winning 30 0x200003 0x2014 :=
  nodePacked 37 3 false
    [(0x7fde7bde7bde5bc8, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x21000084018420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000840100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2018 : Winning 30 0x200003 0x2018 :=
  nodePacked 15 2 false
    [(0x7bde7bdf7bde5bc4, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20000000000420, .force 61 41 (.force 63 42 (.force 31 47 (.force 26 16 (.force 60 62 (.force 30 45 (.force 22 18 (.fork 20 23 40)))))))),
    (0x400800084010000, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))),
    (0x2000000000, .force 41 61 (.force 10 5 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 8 9 (.fork 59 25 27)))))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x1000000000000, .force 61 41 (.force 63 42 (.force 31 47 (.force 16 26 (.force 60 62 (.force 30 45 (.force 28 29 (.fork 20 24 40)))))))),
    (0x8000000000000000, .force 5 10 (.force 41 61 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.force 48 26 (.force 52 56 (.fork 22 7 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2024 : Winning 30 0x200003 0x2024 :=
  nodePacked 38 3 false
    [(0x7777bbbbfdddcec8, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x80000000001110, .force 41 61 (.force 35 44 (.force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.fork 34 33 46))))))),
    (0x8808440402020000, .force 4 55 (.force 41 61 (.force 44 35 (.force 12 8 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2028 : Winning 30 0x200003 0x2028 :=
  nodePacked 12 2 false
    [(0x7775bb9bfdddcec4, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x802002000000110, .force 61 41 (.force 63 42 (.force 29 46 (.force 25 17 (.force 60 62 (.force 28 44 (.force 22 19 (.fork 20 23 40)))))))),
    (0x88404400020000, .force 8 4 (.force 41 61 (.force 42 63 (.force 43 40 (.force 59 25 (.force 11 27 (.force 10 9 (.fork 26 56 58)))))))),
    (0x8000040002000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 45 33 (.force 15 30 (.fork 48 24 26)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2044 : Winning 30 0x200003 0x2044 :=
  nodePacked 12 3 false
    [(0x7777bbbbfddd8aa8, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x80000000000110, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25)))))))),
    (0x8808440402020000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x4000000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 40 43 (.force 56 24 (.fork 11 10 26))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_780,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b80,
     True.intro⟩

public theorem win_200003_2084 : Winning 30 0x200003 0x2084 :=
  nodePacked 37 3 false
    [(0x7fde7bde7bde5b58, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x20000000008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))),
    (0x8001840184010000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2104 : Winning 30 0x200003 0x2104 :=
  nodePacked 37 3 false
    [(0x7fde7bde7bde5ad8, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x21000084018420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000840100000000, .force 5 53 (.force 15 10 (.force 41 61 (.force 45 33 (.force 60 30 (.force 22 3 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2204 : Winning 30 0x200003 0x2204 :=
  nodePacked 37 3 false
    [(0x7fde7bde7bde59d8, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x21000084018420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000840100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2404 : Winning 30 0x200003 0x2404 :=
  nodePacked 12 3 false
    [(0x7777bbbbfddd80a8, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x80000000000b10, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25)))))))),
    (0x8808440402020000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x4000000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 40 43 (.force 60 20 (.fork 3 6 22))))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_780,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_d80,
     True.intro⟩

public theorem win_200003_2408 : Winning 30 0x200003 0x2408 :=
  nodePacked 37 2 false
    [(0x7bdefbde7bde0354, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x42100008401d8a0, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x100000000, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 51 34 50)))))))),
    (0x8000040000000000, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2804 : Winning 30 0x200003 0x2804 :=
  nodePacked 37 3 false
    [(0x7fde7bde7bde53d8, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x21000084018420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000840100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_3004 : Winning 30 0x200003 0x3004 :=
  nodePacked 15 3 false
    [(0x7bde7bdefbde0b98, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000004460, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 45 30 (.force 37 33 (.force 48 26 (.fork 32 16 47)))))))),
    (0x8401840104010000, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x2000000000, .force 10 5 (.force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 3 7 (.force 40 43 (.fork 60 20 22))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4014 : Winning 30 0x200003 0x4014 :=
  nodePacked 10 3 false
    [(0x7bfefbde7bde3b08, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25))))))),
    (0x84010401840100c0, .force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4018 : Winning 30 0x200003 0x4018 :=
  nodePacked 37 2 false
    [(0xdfdddddddddd9dc4, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
