module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_8000000002000400 : Winning 30 0x200003 0x8000000002000400 :=
  nodePacked 48 2 false
    [(0x600084044, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff4fff0fdd0bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000900030000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 60 22 (.force 56 52 (.fork 26 11 15))))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000002004000 : Winning 30 0x200003 0x8000000002004000 :=
  nodePacked 48 2 false
    [(0x600000444, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff4fff0fdd0bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009000b0000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53)))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000002010000 : Winning 30 0x200003 0x8000000002010000 :=
  nodePacked 5 2 false
    [(0x7254, .force 37 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 48 26 (.force 60 30 (.force 20 40 (.force 52 56 (.fork 22 3 7))))))))),
    (0x8, .force 37 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 48 26 (.force 60 30 (.force 20 40 (.force 52 56 (.fork 22 7 23))))))))),
    (0x80, .force 37 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 48 26 (.force 60 30 (.force 20 40 (.force 52 56 (.fork 22 3 23))))))))),
    (0xd00, .force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0x8000, .force 9 13 (.force 41 61 (.force 3 2 (.force 12 6 (.force 4 8 (.force 60 22 (.force 20 40 (.force 38 55 (.fork 44 28 35))))))))),
    (0x7ffffffffdde0000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000002020000 : Winning 30 0x200003 0x8000000002020000 :=
  nodePacked 12 2 false
    [(0xc, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 45 33 (.force 15 30 (.fork 5 10 53))))))))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))))),
    (0xaee0, .force 4 8 (.force 3 2 (.force 41 61 (.force 38 55 (.force 44 35 (.fork 60 22 28)))))),
    (0x7ffffffffddd4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000004000010 : Winning 30 0x200003 0x8000000004000010 :=
  nodePacked 25 2 false
    [(0x5edddddfd9ddd5cc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2120222000002a20, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000004000020 : Winning 30 0x200003 0x8000000004000020 :=
  nodePacked 25 2 false
    [(0xc, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50))))))))),
    (0x7ff0bff1d9d0efd0, .force 17 29 (.force 33 49 (.force 3 2 (.force 51 34 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000000001000, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.fork 17 29 34)))))),
    (0x5400e200f0000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x8000000000000, .force 17 29 (.force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.force 60 22 (.force 44 28 (.fork 38 35 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000004010000 : Winning 30 0x200003 0x8000000004010000 :=
  nodePacked 5 2 false
    [(0xdd5c, .force 41 61 (.force 37 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x7ffffffffbde0080, .force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x2200, .force 37 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.fork 15 10 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000004020000 : Winning 30 0x200003 0x8000000004020000 :=
  nodePacked 12 2 false
    [(0x204, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xed30, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7ffffffffbdd0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000008000010 : Winning 30 0x200003 0x8000000008000010 :=
  nodePacked 25 2 false
    [(0x5fdddddfd5ddddcc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000008000020 : Winning 30 0x200003 0x8000000008000020 :=
  nodePacked 48 2 false
    [(0x600000004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff4fff0f7d0ffd0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009000b0000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 60 22 (.force 56 52 (.fork 26 11 15))))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000008004000 : Winning 30 0x200003 0x8000000008004000 :=
  nodePacked 51 2 false
    [(0x50008000d044c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7ff0fff1f7d0bbb0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000600020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000008010000 : Winning 30 0x200003 0x8000000008010000 :=
  nodePacked 12 2 false
    [(0x664c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 40 20 43))))))))),
    (0x8930, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x7ffffffff7de0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000008020000 : Winning 30 0x200003 0x8000000008020000 :=
  nodePacked 12 2 false
    [(0x4604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xa930, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7ffffffff7dd0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000010000008 : Winning 30 0x200003 0x8000000010000008 :=
  nodePacked 25 2 false
    [(0x4fddd5dfcd1dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3020220000402220, .force 17 29 (.force 51 34 (.force 12 38 (.force 4 8 (.force 49 33 (.force 48 50 (.force 24 36 (.force 26 27 (.fork 16 31 32))))))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 12 38 (.force 4 8 (.force 48 50 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))))))))))),
    (0x2002000000000, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 41 61 (.force 57 9 (.force 60 54 (.fork 40 20 43)))))))))]
    [17, 23, 43] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_42000040002,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_42100040000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_842000040000,
     True.intro⟩

public theorem win_200003_8000000010000010 : Winning 30 0x200003 0x8000000010000010 :=
  nodePacked 48 2 false
    [(0x400060004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 15 37 (.force 10 5 (.force 42 58 (.force 60 52 (.fork 40 20 43))))))))),
    (0x7770fff0efd8ffe0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x88a000900030000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000010000020 : Winning 30 0x200003 0x8000000010000020 :=
  nodePacked 48 2 false
    [(0x4000600000004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff0fff0eec8ffd0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xa000901130000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 15 26 (.force 7 11 (.fork 22 52 60))))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000010000040 : Winning 30 0x200003 0x8000000010000040 :=
  nodePacked 51 2 false
    [(0x50008000d440c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7ff0fff1efd0bbb0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000600020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000010000080 : Winning 30 0x200003 0x8000000010000080 :=
  nodePacked 25 2 false
    [(0x5fdddddfcddddd5c, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000010000100 : Winning 30 0x200003 0x8000000010000100 :=
  nodePacked 25 2 false
    [(0x5fdddddfcddddcdc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000010000200 : Winning 30 0x200003 0x8000000010000200 :=
  nodePacked 48 2 false
    [(0x600000004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff4fff0eec0fdf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009011b0000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53)))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000010000400 : Winning 30 0x200003 0x8000000010000400 :=
  nodePacked 51 2 false
    [(0x50008000d404c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7ff0fff1efd0bbb0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000600020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000010000800 : Winning 30 0x200003 0x8000000010000800 :=
  nodePacked 25 2 false
    [(0x5edddddfc9ddd5dc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2120222004002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000010001000 : Winning 30 0x200003 0x8000000010001000 :=
  nodePacked 15 2 false
    [(0x1000001c401088c, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0xefeadde0bde6770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x2000000000, .force 3 2 (.force 5 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 60))))))))),
    (0x2000020000000000, .force 3 2 (.force 5 10 (.force 13 9 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25))))))),
    (0x4001000000000000, .force 61 41 (.force 5 10 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [29, 44, 46, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000000030001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000100010001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000400010001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_9000000010001000,
     True.intro⟩

public theorem win_200003_8000000010002000 : Winning 30 0x200003 0x8000000010002000 :=
  nodePacked 48 2 false
    [(0x6000c000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0x7ff4fff0eec0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000901130000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000010004000 : Winning 30 0x200003 0x8000000010004000 :=
  nodePacked 51 2 false
    [(0x50008000d044c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7ff0fff1efd0bbb0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000600020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000010008000 : Winning 30 0x200003 0x8000000010008000 :=
  nodePacked 12 2 false
    [(0xc, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 51 25 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.force 20 52 (.fork 40 32 60))))))))))),
    (0x8c8004000400910, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.force 49 33 (.fork 13 5 37))))))),
    (0x7377dbf6f9f60a0, .force 4 8 (.force 3 2 (.force 6 9 (.force 41 61 (.force 38 55 (.fork 22 54 60)))))),
    (0x7000020000000640, .force 4 8 (.force 2 3 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 18 (.force 26 14 (.force 48 49 (.fork 16 31 32)))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000080088000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000800000088000,
     True.intro⟩

public theorem win_200003_8000000010010000 : Winning 30 0x200003 0x8000000010010000 :=
  nodePacked 25 2 false
    [(0x5fdddddfccc0dddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020200e2020, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x22000000000200, .force 17 29 (.force 3 2 (.force 51 34 (.force 35 19 (.force 41 61 (.fork 38 12 44)))))),
    (0x2000020000000000, .force 17 29 (.force 49 33 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 13 5 37)))))))]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_40000070000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400000e0000,
     True.intro⟩

public theorem win_200003_8000000010020000 : Winning 30 0x200003 0x8000000010020000 :=
  nodePacked 15 2 false
    [(0x884, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x3770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fffffffefdd4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000010040000 : Winning 30 0x200003 0x8000000010040000 :=
  nodePacked 37 2 false
    [(0x5dddfdddcdd9dfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 32 47 (.force 44 36 (.force 35 38 (.fork 33 34 45))))))))),
    (0x2202020222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000010080000 : Winning 30 0x200003 0x8000000010080000 :=
  nodePacked 25 2 false
    [(0x5fdddddfcdd0dddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x22202000052020, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.fork 17 29 34)))))),
    (0x2000020000000200, .force 17 29 (.force 3 2 (.force 34 51 (.force 33 49 (.force 48 18 (.fork 32 16 35)))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000010800000 : Winning 30 0x200003 0x8000000010800000 :=
  nodePacked 25 2 false
    [(0x5fddd5dfcd5dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20202a2000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_42100040000,
     True.intro⟩

public theorem win_200003_8000000011000000 : Winning 30 0x200003 0x8000000011000000 :=
  nodePacked 16 2 false
    [(0x4, .force 48 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 48 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0xeee7dfe0a9e77f0, .force 41 61 (.force 48 32 (.force 3 2 (.force 26 31 (.force 56 11 (.fork 60 22 52)))))),
    (0x110000084400800, .force 48 32 (.force 3 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 41 61 (.force 37 45 (.force 5 53 (.fork 13 9 25))))))))),
    (0x800060008000, .force 41 61 (.force 48 32 (.force 3 2 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))),
    (0x1000100000000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 31 (.force 11 56 (.force 15 7 (.fork 10 5 58))))))))),
    (0x7000020000000000, .force 48 32 (.force 2 3 (.force 26 31 (.force 15 37 (.force 10 5 (.force 14 6 (.force 50 38 (.force 34 18 (.fork 51 17 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000012000000 : Winning 30 0x200003 0x8000000012000000 :=
  nodePacked 48 2 false
    [(0x601000004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff4fff0ec80fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000900130000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53)))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [19, 22] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_8002002000002000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_8002002002000000,
     True.intro⟩

public theorem win_200003_8000000018000000 : Winning 30 0x200003 0x8000000018000000 :=
  nodePacked 51 2 false
    [(0x80008000c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7ff0fff1e7d0fff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x7000600070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000020000004 : Winning 30 0x200003 0x8000000020000004 :=
  nodePacked 12 3 false
    [(0x800008, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 41 61 (.force 44 35 (.force 60 28 (.fork 40 20 43))))))))),
    (0x777c4b70f07cee0, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 22 3 (.fork 20 23 40))))))),
    (0x2000, .force 4 8 (.force 38 55 (.force 61 41 (.force 51 25 (.force 17 34 (.force 49 33 (.force 57 53 (.force 54 60 (.force 22 6 (.force 20 23 (.force 36 52 (.fork 48 24 50)))))))))))),
    (0x50001900d0580000, .force 4 8 (.force 38 55 (.force 61 41 (.force 51 25 (.force 17 34 (.force 49 33 (.force 50 48 (.force 14 26 (.force 15 13 (.force 5 10 (.fork 53 37 57))))))))))),
    (0x800000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 40 43 (.force 60 20 (.force 28 44 (.force 54 57 (.fork 22 3 6))))))))))),
    (0x20000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 50 48 (.force 14 26 (.force 15 13 (.force 5 10 (.force 6 7 (.force 22 54 (.force 23 20 (.force 27 39 (.force 19 31 (.fork 3 9 35)))))))))))))))]
    [4, 8, 38, 45, 51, 55, 59, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000000800102,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000000800104,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000020000800100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000008000800100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_9000000000800100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_a000000000800100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_c000000000800100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8080000000800100,
     True.intro⟩

public theorem win_200003_8000000020000010 : Winning 30 0x200003 0x8000000020000010 :=
  nodePacked 17 2 false
    [(0x4, .force 33 49 (.force 41 61 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 60 22 (.force 20 40 (.force 56 52 (.force 26 11 (.fork 37 15 45))))))))))),
    (0x8, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))),
    (0x7774bff0dfd8efe0, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x3000200010000, .force 41 61 (.force 3 2 (.force 60 22 (.force 51 34 (.force 57 54 (.force 25 9 (.force 35 19 (.fork 38 12 44)))))))),
    (0x40000, .force 33 49 (.force 41 61 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 2 (.force 60 22 (.force 20 40 (.force 56 52 (.force 26 11 (.fork 37 15 45))))))))))),
    (0x500000000, .force 33 49 (.force 41 61 (.force 3 2 (.force 18 48 (.force 16 19 (.force 26 31 (.fork 22 30 60))))))),
    (0x888000800000000, .force 33 49 (.force 41 61 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.fork 37 15 45)))))))]
    [12, 46] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40000500004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_4000040000100004,
     True.intro⟩

public theorem win_200003_8000000020000020 : Winning 30 0x200003 0x8000000020000020 :=
  nodePacked 12 2 false
    [(0x4, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x22000000004510, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x7000220000002040, .force 4 8 (.force 2 3 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 18 (.force 26 14 (.force 16 31 (.fork 48 32 49))))))))),
    (0xd55ddbfdddf8880, .force 4 8 (.force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.fork 38 51 55)))))),
    (0x288004002000200, .force 8 4 (.force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000020000400 : Winning 30 0x200003 0x8000000020000400 :=
  nodePacked 12 2 false
    [(0x4, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x910, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x777cdb70f9fc0e0, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.fork 3 2 22)))))),
    (0x888004800000200, .force 8 4 (.force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32)))))))),
    (0x70003200d0402000, .force 4 8 (.force 3 2 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000020004000 : Winning 30 0x200003 0x8000000020004000 :=
  nodePacked 12 2 false
    [(0x404, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x110, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0xaaa0, .force 4 8 (.force 38 55 (.force 51 25 (.force 3 2 (.force 35 19 (.fork 41 44 61)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7fffffffdfdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000020010000 : Winning 30 0x200003 0x8000000020010000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x89b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 38 51 (.force 60 22 (.fork 44 28 35))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7fffffffdfde4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000020020000 : Winning 30 0x200003 0x8000000020020000 :=
  nodePacked 12 2 false
    [(0x204, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x8db0, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7fffffffdfdd4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000030000000 : Winning 30 0x200003 0x8000000030000000 :=
  nodePacked 12 2 false
    [(0x66c, .force 4 8 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 25 (.force 34 17 (.force 32 33 (.force 42 46 (.force 43 40 (.fork 47 37 39)))))))))),
    (0x990, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))))),
    (0xa000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0x7fffffff0fdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [30, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000008880000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000080880000,
     True.intro⟩

public theorem win_200003_8000000040000010 : Winning 30 0x200003 0x8000000040000010 :=
  nodePacked 37 2 false
    [(0x5dddfddd9ddddf0c, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x2220000020200e0, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2000000220002000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0x20000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 15 10 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000040000020 : Winning 30 0x200003 0x8000000040000020 :=
  nodePacked 51 2 false
    [(0x800080004, .force 41 61 (.force 17 34 (.force 25 29 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0x7ff0fff1bfd0ffd0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x7000600070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000040000040 : Winning 30 0x200003 0x8000000040000040 :=
  nodePacked 25 2 false
    [(0x4fdddddf9ddd5d9c, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x302022200000a220, .force 3 2 (.force 17 29 (.force 33 49 (.force 51 34 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 57 9 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.force 12 4 (.fork 51 38 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000040000080 : Winning 30 0x200003 0x8000000040000080 :=
  nodePacked 25 2 false
    [(0x4fdddddf9ddd5d5c, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x302022200000a220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000040000100 : Winning 30 0x200003 0x8000000040000100 :=
  nodePacked 25 2 false
    [(0x4fdddddf9ddd5cdc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x302022200000a220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000040000200 : Winning 30 0x200003 0x8000000040000200 :=
  nodePacked 48 2 false
    [(0xc, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0x7ff0fff0bb98fdf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 5 53 (.fork 15 10 26)))))),
    (0xe000e00460000, .force 41 61 (.force 16 32 (.force 3 2 (.force 26 31 (.force 11 56 (.fork 15 7 37)))))),
    (0x4000000, .force 16 32 (.force 3 2 (.force 18 33 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 56 (.force 36 4 (.fork 24 12 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000040000400 : Winning 30 0x200003 0x8000000040000400 :=
  nodePacked 25 2 false
    [(0x4fdddddf9ddd59dc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x302022200000a220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000040001000 : Winning 30 0x200003 0x8000000040001000 :=
  nodePacked 15 2 false
    [(0x5101000194010084, .force 61 41 (.force 5 10 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x808, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0xefebdde0bde6770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x2000000000, .force 3 2 (.force 10 5 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.fork 11 7 56)))))))),
    (0x2000020000000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000000060001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000400040001000,
     True.intro⟩

public theorem win_200003_8000000040002000 : Winning 30 0x200003 0x8000000040002000 :=
  nodePacked 51 2 false
    [(0x800000004, .force 41 61 (.force 17 34 (.force 33 49 (.force 25 29 (.force 45 37 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))))),
    (0x80008, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 53 57 (.force 37 5 (.force 26 15 (.fork 16 31 32)))))))),
    (0x7ff4fff0bfd0dff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000700070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000040004000 : Winning 30 0x200003 0x8000000040004000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xa9b0, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x3fffbfffbfdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000080008000800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8800000008000800,
     True.intro⟩

public theorem win_200003_8000000040008000 : Winning 30 0x200003 0x8000000040008000 :=
  nodePacked 12 2 false
    [(0x6774cb70e0f6ee4, .force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x6000020030000008, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))),
    (0x988114801d00110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.force 49 33 (.fork 13 5 37)))))))]
    [31, 45, 47, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000088008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000008008008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000800008008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8008000008008000,
     True.intro⟩

public theorem win_200003_8000000040010000 : Winning 30 0x200003 0x8000000040010000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 40 20 43))))))))),
    (0xa9b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x7fffffffbfde4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000040020000 : Winning 30 0x200003 0x8000000040020000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xa9b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7fffffffbfdd4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000040040000 : Winning 30 0x200003 0x8000000040040000 :=
  nodePacked 26 2 false
    [(0x400040000000c, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 42 58 (.force 41 61 (.force 56 11 (.force 60 52 (.fork 40 20 43))))))))),
    (0xeeaf9da3b9af770, .force 3 2 (.force 41 61 (.force 60 22 (.force 56 11 (.force 48 52 (.fork 16 31 32)))))),
    (0x1002000000880, .force 16 31 (.force 3 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 24 (.force 12 44 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38))))))))))),
    (0x10040180410000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))),
    (0x7100020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 15 37 (.force 5 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000040080000 : Winning 30 0x200003 0x8000000040080000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x3770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fffffffbfd74000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000041000000 : Winning 30 0x200003 0x8000000041000000 :=
  nodePacked 15 2 false
    [(0x19dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.fork 16 31 32)))))),
    (0x7fffffffbedf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000042000000 : Winning 30 0x200003 0x8000000042000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x3770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fffffffbddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000048000000 : Winning 30 0x200003 0x8000000048000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x400020003670, .force 41 61 (.force 3 2 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 16 31 32)))))),
    (0x7fffbfff97df4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000050000000 : Winning 30 0x200003 0x8000000050000000 :=
  nodePacked 12 2 false
    [(0x464c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 51 25 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.force 20 52 (.fork 40 32 60))))))))))),
    (0xa930, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x7fffffff0fdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000008880000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000088080000,
     True.intro⟩

public theorem win_200003_8000000060000000 : Winning 30 0x200003 0x8000000060000000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 25 (.force 34 17 (.force 32 33 (.force 42 46 (.force 43 40 (.fork 47 37 39)))))))))),
    (0x910, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60))))))),
    (0xa0a0, .force 3 2 (.force 6 9 (.force 4 8 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))),
    (0x7fffffff0fdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [28, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000008880000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000088800000,
     True.intro⟩

public theorem win_200003_8000000080000010 : Winning 30 0x200003 0x8000000080000010 :=
  nodePacked 15 2 false
    [(0x5ddddddd5ddd50cc, .force 61 41 (.force 5 10 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x22000002022f20, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26))))))))),
    (0x2200220020000000, .force 3 2 (.force 5 10 (.force 13 9 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25))))))),
    (0x2200000000, .force 3 2 (.force 10 5 (.force 41 61 (.force 60 22 (.force 30 45 (.force 40 20 (.force 42 43 (.force 26 58 (.fork 11 7 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000080000020 : Winning 30 0x200003 0x8000000080000020 :=
  nodePacked 17 2 false
    [(0x7000b00050004, .force 25 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 25 29 (.force 49 33 (.force 61 41 (.force 37 13 (.force 51 34 (.force 12 38 (.force 48 50 (.force 24 36 (.fork 26 15 27))))))))),
    (0x7ff07ff07fd87fd0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x400000000, .force 25 29 (.force 33 49 (.force 41 61 (.force 3 2 (.force 18 48 (.force 19 16 (.fork 22 28 60))))))),
    (0x8000000000000, .force 29 25 (.force 33 49 (.force 41 61 (.force 37 45 (.force 3 2 (.force 48 18 (.force 60 22 (.force 56 52 (.fork 26 11 15)))))))))]
    [15, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_44400000010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_440400000010,
     True.intro⟩

end TicTacToe.Qubic
