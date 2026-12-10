module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_8000000088000000 : Winning 30 0x200003 0x8000000088000000 :=
  nodePacked 15 2 false
    [(0x4000000018dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x20002620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x7fffbfff57574100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [19, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000000088080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000000088800000,
     True.intro⟩

public theorem win_200003_80000000a0000000 : Winning 30 0x200003 0x80000000a0000000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 25 (.force 34 17 (.force 32 33 (.force 42 46 (.force 43 40 (.fork 47 37 39)))))))))),
    (0x9b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7fff7fff0fdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [15, 28, 30, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000080808000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000080880000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000088800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000800080800000,
     True.intro⟩

public theorem win_200003_8000000100000100 : Winning 30 0x200003 0x8000000100000100 :=
  nodePacked 25 2 false
    [(0x5fdddddedddddcdc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x22202020022020, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44))))))),
    (0x2000020000000200, .force 17 29 (.force 33 49 (.force 51 34 (.force 12 38 (.force 3 2 (.force 18 48 (.fork 19 16 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000100000200 : Winning 30 0x200003 0x8000000100000200 :=
  nodePacked 17 2 false
    [(0xd0000000d000c, .force 25 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x7ff0fff0ffd0fdf0, .force 33 49 (.force 3 2 (.force 51 34 (.force 19 35 (.fork 18 16 48))))),
    (0x2000200000000, .force 25 29 (.force 41 61 (.force 3 2 (.force 51 34 (.force 35 19 (.fork 38 12 44)))))),
    (0xc00000000, .force 25 29 (.force 33 49 (.force 41 61 (.force 3 2 (.force 18 48 (.force 19 16 (.fork 22 28 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000100000800 : Winning 30 0x200003 0x8000000100000800 :=
  nodePacked 25 2 false
    [(0x5eddddded9ddd5dc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x122202024022020, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44))))))),
    (0x2000020000000200, .force 17 29 (.force 33 49 (.force 51 34 (.force 12 38 (.force 3 2 (.force 18 48 (.fork 19 16 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000100001000 : Winning 30 0x200003 0x8000000100001000 :=
  nodePacked 37 2 false
    [(0x5dddbdd0ddddcddc, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29))))),
    (0x222000002022220, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x2000020e00000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_40002800100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_800040002800000,
     True.intro⟩

public theorem win_200003_8000000100002000 : Winning 30 0x200003 0x8000000100002000 :=
  nodePacked 17 2 false
    [(0x400000004000c, .force 25 29 (.force 33 49 (.force 41 61 (.force 45 37 (.force 57 9 (.force 51 34 (.force 12 38 (.force 8 4 (.force 60 54 (.force 40 20 (.fork 42 43 59))))))))))),
    (0x7ff0ffd0fdd0dff0, .force 33 49 (.force 3 2 (.force 51 34 (.force 19 35 (.fork 18 16 48))))),
    (0x3002200010000, .force 41 61 (.force 3 2 (.force 51 34 (.force 35 19 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))),
    (0x8000000080000, .force 29 25 (.force 41 61 (.force 33 49 (.force 37 45 (.force 3 2 (.force 48 18 (.force 15 26 (.fork 5 10 53)))))))),
    (0x2000000, .force 41 61 (.force 3 2 (.force 51 34 (.force 35 19 (.force 38 44 (.force 4 55 (.force 12 8 (.force 6 9 (.fork 22 54 60))))))))),
    (0xc00000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 22 28 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000100008000 : Winning 30 0x200003 0x8000000100008000 :=
  nodePacked 37 2 false
    [(0x5ddd7ddc5ddd0fdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x22000002020020, .force 3 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 33 45 (.force 48 18 (.force 52 56 (.force 36 4 (.force 38 39 (.force 44 35 (.fork 12 24 28))))))))))),
    (0x200000200005000, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x2000020020000000, .force 5 53 (.force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 36 39 (.force 48 24 (.force 51 25 (.force 49 50 (.fork 17 33 34)))))))))))]
    [13, 31, 47] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_60000800200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_70000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e0000800000,
     True.intro⟩

public theorem win_200003_8000000101000000 : Winning 30 0x200003 0x8000000101000000 :=
  nodePacked 15 2 false
    [(0x19dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 60 22 (.force 45 30 (.fork 37 33 48))))))),
    (0x7ffffffefedf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000102000000 : Winning 30 0x200003 0x8000000102000000 :=
  nodePacked 37 2 false
    [(0x804, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 48 26 (.force 60 30 (.force 20 40 (.force 52 56 (.fork 22 3 7))))))))),
    (0x8, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 48 26 (.force 60 30 (.force 20 40 (.force 52 56 (.fork 22 7 23))))))))),
    (0x420000000007770, .force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x7bdeffdefddf0080, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))),
    (0x1000000008000, .force 41 61 (.force 33 45 (.force 17 49 (.force 3 2 (.force 51 34 (.force 35 19 (.force 38 44 (.force 4 55 (.force 36 39 (.force 20 52 (.fork 60 22 40)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000104000000 : Winning 30 0x200003 0x8000000104000000 :=
  nodePacked 12 2 false
    [(0x6604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x8930, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7ffffffefbdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000108000000 : Winning 30 0x200003 0x8000000108000000 :=
  nodePacked 15 2 false
    [(0x4000000018dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x20002620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 60 22 (.force 45 30 (.fork 37 33 48))))))),
    (0x7fffbffed7df4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000120000000 : Winning 30 0x200003 0x8000000120000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x89b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 38 51 (.force 60 22 (.fork 44 28 35))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7ffffffedfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000180000000 : Winning 30 0x200003 0x8000000180000000 :=
  nodePacked 15 2 false
    [(0x19dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 60 22 (.force 37 48 (.fork 45 30 33))))))),
    (0x7ffffffe7fdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000200002000 : Winning 30 0x200003 0x8000000200002000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 41 61 (.force 44 35 (.force 60 28 (.fork 40 20 43))))))))),
    (0x880000000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x577ddbddddf88a0, .force 4 8 (.force 3 2 (.force 9 6 (.force 41 61 (.force 38 55 (.fork 25 51 57)))))),
    (0x7200220022004000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))),
    (0x8004000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000202000000 : Winning 30 0x200003 0x8000000202000000 :=
  nodePacked 15 2 false
    [(0x804, .force 5 10 (.force 37 53 (.force 41 61 (.force 48 26 (.force 32 16 (.force 42 47 (.force 40 43 (.force 36 44 (.force 24 12 (.force 60 20 (.fork 56 8 52))))))))))),
    (0x88, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 37 53 (.force 48 26 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32)))))))))),
    (0x3770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7ffffffdfddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000208000000 : Winning 30 0x200003 0x8000000208000000 :=
  nodePacked 12 2 false
    [(0x4604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xa930, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7ffffffdf7df0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000220000000 : Winning 30 0x200003 0x8000000220000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x89b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 38 51 (.force 60 22 (.fork 44 28 35))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7ffffffddfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000280000000 : Winning 30 0x200003 0x8000000280000000 :=
  nodePacked 15 2 false
    [(0x50dc, .force 61 41 (.force 5 10 (.force 37 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))),
    (0x2420, .force 3 2 (.force 11 7 (.force 41 61 (.force 56 26 (.force 60 22 (.force 20 40 (.force 52 48 (.force 4 36 (.force 12 8 (.force 38 55 (.fork 44 28 35))))))))))),
    (0x7ffffffd7fdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0xa00, .force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 38 55 (.force 50 26 (.force 51 25 (.fork 34 17 18)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000800002000 : Winning 30 0x200003 0x8000000800002000 :=
  nodePacked 48 2 false
    [(0xc, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.force 42 58 (.force 41 61 (.force 56 11 (.force 60 52 (.fork 40 20 43))))))))),
    (0xeeed9d65b9ed770, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.fork 16 31 32)))))),
    (0x2004000880, .force 16 32 (.force 3 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 56 (.force 36 4 (.fork 24 12 28)))))))),
    (0x180010000, .force 3 2 (.force 41 61 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45))))))),
    (0x5110060000400000, .force 16 32 (.force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 26 31 (.force 24 27 (.force 12 36 (.fork 51 34 38))))))))),
    (0x2000200020000000, .force 16 32 (.force 2 3 (.force 26 31 (.force 15 37 (.force 10 5 (.force 14 6 (.force 50 38 (.force 34 18 (.fork 51 17 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000802000000 : Winning 30 0x200003 0x8000000802000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.force 41 61 (.force 45 33 (.force 60 30 (.fork 40 20 43))))))))),
    (0x3770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7ffffff7fddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000808000000 : Winning 30 0x200003 0x8000000808000000 :=
  nodePacked 37 2 false
    [(0x5ddded95d5dddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x2202124222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000820000000 : Winning 30 0x200003 0x8000000820000000 :=
  nodePacked 12 2 false
    [(0x8004, .force 4 8 (.force 41 61 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 40 43 (.force 60 20 (.force 28 44 (.force 54 57 (.fork 22 3 6))))))))))),
    (0x990, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))))),
    (0x2660, .force 4 8 (.force 2 3 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 18 (.force 26 14 (.force 16 31 (.fork 48 32 49))))))))),
    (0x7ffffff7dfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000100000801000,
     True.intro⟩

public theorem win_200003_8000000880000000 : Winning 30 0x200003 0x8000000880000000 :=
  nodePacked 15 2 false
    [(0x58dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 60 22 (.force 37 48 (.fork 45 30 33))))))),
    (0x7ffffff77fdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000001000002000 : Winning 30 0x200003 0x8000001000002000 :=
  nodePacked 48 2 false
    [(0x60004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 15 37 (.force 10 5 (.force 42 58 (.fork 40 20 43))))))))),
    (0x7ff4ffe0ffd0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009000b0000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000001000008000 : Winning 30 0x200003 0x8000001000008000 :=
  nodePacked 25 2 false
    [(0x4fdd5dcf1ddd5ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3020222040002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_44410000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_444010000000,
     True.intro⟩

public theorem win_200003_8000001002000000 : Winning 30 0x200003 0x8000001002000000 :=
  nodePacked 48 2 false
    [(0x60004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 15 37 (.force 10 5 (.force 42 58 (.fork 40 20 43))))))))),
    (0x7ff4ffe0fdd0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009000b0000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000001008000000 : Winning 30 0x200003 0x8000001008000000 :=
  nodePacked 51 2 false
    [(0x50008000d000c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7ff0ffe1f7d0fff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000600020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000001020000000 : Winning 30 0x200003 0x8000001020000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x100000001089b0, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7fefffefdfcf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000001080000000 : Winning 30 0x200003 0x8000001080000000 :=
  nodePacked 15 2 false
    [(0x58dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x7fffffef7fdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000002000002000 : Winning 30 0x200003 0x8000002000002000 :=
  nodePacked 17 2 false
    [(0x8, .force 25 29 (.force 49 33 (.force 51 34 (.force 12 38 (.force 4 8 (.force 48 50 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60)))))))))),
    (0x7ff0ffd0fdd0dff0, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x3000b00090000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 61)))))),
    (0x40000, .force 25 29 (.force 49 33 (.force 3 2 (.force 51 34 (.force 50 48 (.force 12 38 (.force 9 6 (.fork 41 57 61)))))))),
    (0x2000000, .force 49 33 (.force 41 61 (.force 3 2 (.force 51 34 (.force 35 19 (.force 44 38 (.force 60 22 (.force 28 12 (.force 20 40 (.force 16 24 (.fork 48 32 50))))))))))),
    (0x400000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 22 28 (.fork 41 60 61))))))),
    (0x4000000000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x8000000000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 24 27 (.force 28 20 (.force 12 36 (.force 9 6 (.fork 41 57 61)))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_20040000001040,
     True.intro⟩

public theorem win_200003_8000002008000000 : Winning 30 0x200003 0x8000002008000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x80008000000a9b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x77fff7dff7df4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000002020000000 : Winning 30 0x200003 0x8000002020000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x89b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0x7fffffdfdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000002080000000 : Winning 30 0x200003 0x8000002080000000 :=
  nodePacked 15 2 false
    [(0x88, .force 5 10 (.force 13 9 (.force 12 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52))))))))))),
    (0x1250, .force 3 2 (.force 10 5 (.force 41 61 (.force 60 22 (.force 30 45 (.force 40 20 (.force 42 43 (.force 26 58 (.fork 11 7 56))))))))),
    (0x2420, .force 3 2 (.force 11 7 (.force 41 61 (.force 56 26 (.force 60 22 (.force 52 48 (.force 20 40 (.force 4 36 (.force 12 8 (.force 38 55 (.fork 44 28 35))))))))))),
    (0x900, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))))),
    (0x7fffffdf7fdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000002080000004,
     True.intro⟩

public theorem win_200003_8000004000002000 : Winning 30 0x200003 0x8000004000002000 :=
  nodePacked 48 2 false
    [(0x60004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0x7ff4edb0ffd0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000900030000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45))))))),
    (0x120000080000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000004000008000 : Winning 30 0x200003 0x8000004000008000 :=
  nodePacked 25 2 false
    [(0x4fdd4d971ddd5ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3020322040002220, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000820020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.force 12 4 (.fork 9 6 57))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000044400000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000444000000000,
     True.intro⟩

public theorem win_200003_8000004020000000 : Winning 30 0x200003 0x8000004020000000 :=
  nodePacked 12 2 false
    [(0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 57 25 (.force 60 22 (.force 54 51 (.fork 15 10 30)))))))))),
    (0x8ea0, .force 3 2 (.force 4 8 (.force 41 61 (.force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))))),
    (0x40000000002000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30))))))))),
    (0x7fbfffbfdf9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 6, 22] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000020000800100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000020000801000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000020000800200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000020002800000,
     True.intro⟩

public theorem win_200003_8000004080000000 : Winning 30 0x200003 0x8000004080000000 :=
  nodePacked 15 2 false
    [(0x58dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x7fffffbf7fdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000008000001000 : Winning 30 0x200003 0x8000008000001000 :=
  nodePacked 17 2 false
    [(0xd000d0005000c, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.fork 25 13 29))))),
    (0x7ff0bf70dfd8eff0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2000200000000, .force 41 61 (.force 3 2 (.force 60 22 (.force 51 34 (.force 57 54 (.fork 25 9 29)))))),
    (0x400000000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_140000400004,
     True.intro⟩

public theorem win_200003_8000008000002000 : Winning 30 0x200003 0x8000008000002000 :=
  nodePacked 48 2 false
    [(0x60004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0x7ff47770ffd0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa8809000b0000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000008008000000 : Winning 30 0x200003 0x8000008008000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x400020003670, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fffbf7fd7df4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000008020000000 : Winning 30 0x200003 0x8000008020000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x89b0, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7fffff7fdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000008080000000 : Winning 30 0x200003 0x8000008080000000 :=
  nodePacked 15 2 false
    [(0x19dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 41 61 (.force 3 2 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x7fffff7f7fdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000010000000100 : Winning 30 0x200003 0x8000010000000100 :=
  nodePacked 37 2 false
    [(0x5cddf0dddcdddedc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x22020e0222020000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))))]
    [24, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_400b0000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_400e0000000,
     True.intro⟩

public theorem win_200003_8000010000002000 : Winning 30 0x200003 0x8000010000002000 :=
  nodePacked 37 2 false
    [(0x4, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 48 26 (.force 60 30 (.force 52 56 (.fork 22 3 7)))))))),
    (0x408008, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 25 29 (.force 51 34 (.force 48 50 (.force 32 16 (.force 12 38 (.force 8 4 (.fork 42 47 59))))))))))),
    (0xfdfd8ddbb9b5bd0, .force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 15 30 (.fork 5 10 53)))))),
    (0x20000000000420, .force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x4000240244040000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 22 52 (.fork 41 60 61)))))),
    (0x3000020000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000010000008000 : Winning 30 0x200003 0x8000010000008000 :=
  nodePacked 5 2 false
    [(0x59dc5cdf5ddd5ddc, .force 37 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2000200, .force 37 53 (.force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x423002000020000, .force 9 13 (.force 41 61 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.fork 25 51 57))))))),
    (0x2200220020000000, .force 37 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 36 39 (.force 51 25 (.force 17 34 (.force 49 33 (.fork 48 24 50)))))))))))]
    [13, 31, 47] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_60080000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_70080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_e0080000000,
     True.intro⟩

public theorem win_200003_8000010002000000 : Winning 30 0x200003 0x8000010002000000 :=
  nodePacked 15 2 false
    [(0x98c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x3670, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7ffffefffddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000010008000000 : Winning 30 0x200003 0x8000010008000000 :=
  nodePacked 51 2 false
    [(0x10009000d000c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7ff4fef0f7d0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x2000600020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000010020000000 : Winning 30 0x200003 0x8000010020000000 :=
  nodePacked 12 2 false
    [(0xc, .force 4 8 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 25 (.force 34 17 (.force 32 33 (.force 42 46 (.force 48 16 (.force 24 36 (.force 50 49 (.force 26 14 (.fork 37 15 47))))))))))))),
    (0x110, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0xaee0, .force 3 2 (.force 4 8 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61)))))),
    (0x7ffffeffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000010080000000 : Winning 30 0x200003 0x8000010080000000 :=
  nodePacked 5 2 false
    [(0x5cdc, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x7ffffeff7fdf0100, .force 15 10 (.force 3 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2200, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 3 2 (.fork 60 22 30))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_70080000000,
     True.intro⟩

public theorem win_200003_8000020000100000 : Winning 30 0x200003 0x8000020000100000 :=
  nodePacked 5 2 false
    [(0x80008000095c, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 15 10 14))))))),
    (0x7fff7dff7fcf4080, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x3200, .force 37 53 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x400, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 15 14 (.force 27 39 (.fork 26 24 48))))))))),
    (0x8000, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 4 8 (.force 7 6 (.force 22 52 (.fork 19 28 35)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000020008000000 : Winning 30 0x200003 0x8000020008000000 :=
  nodePacked 17 2 false
    [(0x90005000c, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.fork 51 34 50))))))),
    (0x7ff0fdf0f7d8fff0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x3000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))),
    (0xc000400000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000020080000000 : Winning 30 0x200003 0x8000020080000000 :=
  nodePacked 17 2 false
    [(0x90005000c, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.fork 51 34 50))))))),
    (0x7ff07df07fd87ff0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x3000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))),
    (0xc000400000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))))))]
    [15, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_44400008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_440400008000,
     True.intro⟩

public theorem win_200003_8000040020000000 : Winning 30 0x200003 0x8000040020000000 :=
  nodePacked 12 2 false
    [(0x40000c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 5 53 (.force 13 9 (.fork 15 10 14))))))))))),
    (0x110, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60))))))),
    (0x8ee0, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 3 2 (.fork 60 22 28)))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0x3ffffbffdf9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8800040000800000,
     True.intro⟩

public theorem win_200003_8000080000000100 : Winning 30 0x200003 0x8000080000000100 :=
  nodePacked 17 2 false
    [(0xd000d00050004, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x7ff0f7f0ffd8fef0, .force 3 2 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2000200000000, .force 51 34 (.force 41 61 (.force 3 2 (.force 60 22 (.force 57 54 (.fork 25 9 29))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_842000800000,
     True.intro⟩

public theorem win_200003_8000080000002000 : Winning 30 0x200003 0x8000080000002000 :=
  nodePacked 51 2 false
    [(0x800080004, .force 17 34 (.force 33 49 (.force 25 29 (.force 41 61 (.force 45 37 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))))),
    (0x7ff47770ffd0dff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3808700070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8002080000000008,
     True.intro⟩

public theorem win_200003_8000080008000000 : Winning 30 0x200003 0x8000080008000000 :=
  nodePacked 51 2 false
    [(0x800080004, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x77f47770f7d0f7f0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3808700070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [3, 11, 59] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000088000000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000088800000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000888000000000,
     True.intro⟩

public theorem win_200003_8000080020000000 : Winning 30 0x200003 0x8000080020000000 :=
  nodePacked 12 2 false
    [(0x8008ee4, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x800000000000110, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57))))))),
    (0x2000, .force 3 2 (.force 9 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x77fff7ffd7df4000, .force 3 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000400000801000,
     True.intro⟩

public theorem win_200003_8000080080000000 : Winning 30 0x200003 0x8000080080000000 :=
  nodePacked 15 2 false
    [(0x8000000080019d4, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x77fff7ff77df4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000080080000008,
     True.intro⟩

public theorem win_200003_8000100000000100 : Winning 30 0x200003 0x8000100000000100 :=
  nodePacked 5 2 false
    [(0xdcdc, .force 41 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2200, .force 37 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.fork 15 10 30)))))),
    (0x7fffefffffdf0000, .force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000100000002000 : Winning 30 0x200003 0x8000100000002000 :=
  nodePacked 48 2 false
    [(0x60004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0x7ff4edb0ffd0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000900030000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45))))))),
    (0x24000080000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000100002000000 : Winning 30 0x200003 0x8000100002000000 :=
  nodePacked 48 2 false
    [(0x60004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0x7ff4edb0fdd0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000900030000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 15 26 (.fork 5 10 53)))))),
    (0x24000080000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000100008000000 : Winning 30 0x200003 0x8000100008000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x800080000007670, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x77ffe7fff7df0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000100020000000 : Winning 30 0x200003 0x8000100020000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 40 43 (.force 60 20 (.force 54 57 (.fork 22 3 6)))))))))),
    (0x2048, .force 4 8 (.force 38 55 (.force 61 41 (.force 51 25 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 36 24 (.force 37 39 (.fork 53 5 57))))))))))),
    (0x89b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60))))))),
    (0x7fffefffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
