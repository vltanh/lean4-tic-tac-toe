module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_4024 : Winning 30 0x200003 0x4024 :=
  nodePacked 25 3 false
    [(0x7777fbbbddddaa08, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x88004420021090, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))),
    (0x8800040000000100, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))]
    [6, 10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_70000000000010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0000000000010,
     True.intro⟩

public theorem win_200003_4028 : Winning 30 0x200003 0x4028 :=
  nodePacked 38 2 false
    [(0x7777bbbbfdddaec4, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888000002021110, .force 41 61 (.force 35 44 (.force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.fork 34 33 46))))))),
    (0x8000400400000000, .force 4 55 (.force 12 8 (.force 51 25 (.force 41 61 (.force 44 35 (.force 60 28 (.force 54 57 (.force 22 6 (.fork 20 23 40))))))))),
    (0x40000000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4084 : Winning 30 0x200003 0x4084 :=
  nodePacked 10 3 false
    [(0x7beefbde7b9e3b08, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x8411040184410050, .force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4088 : Winning 30 0x200003 0x4088 :=
  nodePacked 15 2 false
    [(0x7fde7bdc7bda3b54, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x20002200000420, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 46 44 (.fork 29 12 13))))))),
    (0x8001840184050000, .force 41 61 (.force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4104 : Winning 30 0x200003 0x4104 :=
  nodePacked 10 3 false
    [(0x7bfefbde7bde3ad8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 26 58 (.force 56 11 (.force 48 52 (.fork 16 31 32)))))))),
    (0x8401040184010000, .force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4108 : Winning 30 0x200003 0x4108 :=
  nodePacked 37 2 false
    [(0xdfdddddddddd9cd4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4208 : Winning 30 0x200003 0x4208 :=
  nodePacked 12 2 false
    [(0x7777f3bbdd5dace4, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x88000000020110, .force 61 41 (.force 63 42 (.force 60 62 (.force 28 44 (.force 29 46 (.force 30 31 (.fork 45 13 15))))))),
    (0x800080400800000, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x8000040002000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 45 33 (.force 15 30 (.fork 5 10 53))))))))))),
    (0x4020000000, .force 61 41 (.force 63 42 (.force 8 4 (.force 60 62 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4804 : Winning 30 0x200003 0x4804 :=
  nodePacked 25 3 false
    [(0xddfdfddddddd9198, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 60 54 (.fork 40 20 43))))))))]
    [6, 10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_70008000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0008000000000,
     True.intro⟩

public theorem win_200003_4808 : Winning 30 0x200003 0x4808 :=
  nodePacked 15 2 false
    [(0x7bfef3de7b5e33d4, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000000420, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 46 44 (.fork 29 12 13))))))),
    (0x84010c0184810000, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_6004 : Winning 30 0x200003 0x6004 :=
  nodePacked 12 3 false
    [(0x7f75bb9bfddd8aa8, .force 4 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x80000000000110, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25)))))))),
    (0x800a442402020000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x4000000000, .force 41 61 (.force 42 63 (.force 40 43 (.force 8 4 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28))))))))]
    [6, 10] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b80,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_d80,
     True.intro⟩

public theorem win_200003_6008 : Winning 30 0x200003 0x6008 :=
  nodePacked 15 2 false
    [(0x2000000004, .force 10 5 (.force 41 61 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 8 9 (.fork 59 25 27)))))))),
    (0x7bde7bdf7bde1b90, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20000000000460, .force 61 41 (.force 63 42 (.force 31 47 (.force 26 16 (.force 60 62 (.force 30 45 (.force 22 18 (.fork 20 23 40)))))))),
    (0x400800084010000, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x1000000000000, .force 61 41 (.force 63 42 (.force 60 62 (.force 30 45 (.force 31 47 (.force 28 29 (.force 16 26 (.fork 20 24 40)))))))),
    (0x8000000000000000, .force 5 10 (.force 41 61 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.force 48 26 (.force 52 56 (.fork 22 7 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_7000 : Winning 30 0x200003 0x7000 :=
  nodePacked 15 2 false
    [(0x7fde7bce7ade0bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x21803185010420, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x8000040000000000, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8014 : Winning 30 0x200003 0x8014 :=
  nodePacked 25 3 false
    [(0xddfddddddddd5dc8, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202220022020, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27))))))),
    (0x200020000000200, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 51 34 (.force 63 42 (.fork 48 50 58))))))),
    (0x2000000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 51 34 (.force 12 38 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 6 22)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8018 : Winning 30 0x200003 0x8018 :=
  nodePacked 51 2 false
    [(0xddd5ddd9dddd5504, .force 17 34 (.force 25 29 (.force 41 61 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x202622022260, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x2220020000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 42 63 (.fork 37 13 47))))))),
    (0x2000000000000, .force 17 34 (.force 25 29 (.force 41 61 (.force 42 63 (.force 57 9 (.force 60 54 (.fork 40 20 43)))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000000090008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000800010008,
     True.intro⟩

public theorem win_200003_8024 : Winning 30 0x200003 0x8024 :=
  nodePacked 51 3 false
    [(0x7f773bbb7ddd6ec8, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8080c44080001110, .force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x400020000, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 57 54 (.force 25 9 (.force 8 59 (.fork 12 4 38)))))))),
    (0x2000000, .force 17 34 (.force 49 33 (.force 50 48 (.force 61 41 (.force 57 53 (.force 60 54 (.fork 63 42 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8028 : Winning 30 0x200003 0x8028 :=
  nodePacked 51 2 false
    [(0x7777bbbbdddd6744, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x404422021010, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x40000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 38 12 (.force 55 4 (.force 61 41 (.force 53 57 (.fork 63 58 59))))))))),
    (0x8080000000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 37 13 (.force 12 38 (.force 8 4 (.fork 42 47 59))))))))),
    (0x800000000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 37 13 (.force 12 38 (.force 8 4 (.fork 42 47 63)))))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_80000000a0008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000800020008,
     True.intro⟩

public theorem win_200003_8104 : Winning 30 0x200003 0x8104 :=
  nodePacked 25 3 false
    [(0xddfddddddddd5cd8, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 3 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8404 : Winning 30 0x200003 0x8404 :=
  nodePacked 12 3 false
    [(0x77f77bbb5ddd2aa8, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))))),
    (0x88088404a2020000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x4000000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8700,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8d00,
     True.intro⟩

public theorem win_200003_8408 : Winning 30 0x200003 0x8408 :=
  nodePacked 25 2 false
    [(0x77f7bbbbdddd6264, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 41 61 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.force 56 26 (.fork 57 9 58)))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80007000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000e000000000,
     True.intro⟩

public theorem win_200003_a004 : Winning 30 0x200003 0xa004 :=
  nodePacked 12 3 false
    [(0x77773bbb7ddd4ee8, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x80000000000110, .force 63 42 (.force 41 61 (.force 29 46 (.force 25 17 (.force 9 57 (.force 3 6 (.force 23 43 (.fork 22 20 60)))))))),
    (0x8808c40482020000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x4000000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 3 6 (.force 40 43 (.fork 60 20 22))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_c004 : Winning 30 0x200003 0xc004 :=
  nodePacked 12 3 false
    [(0x7777bbbbfddd2aa8, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x80000000000110, .force 63 42 (.force 29 46 (.force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))))),
    (0x8808440402020000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x4000000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))))))]
    [6, 10] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8b00,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8d00,
     True.intro⟩

public theorem win_200003_c008 : Winning 30 0x200003 0xc008 :=
  nodePacked 12 2 false
    [(0x7777bbbbfddd2664, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x88000000000110, .force 63 42 (.force 29 46 (.force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))))),
    (0x800400402020000, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))),
    (0x4000000000, .force 61 41 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37)))))))),
    (0x8000000000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23)))))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_d800,
     True.intro⟩

public theorem win_200003_d000 : Winning 30 0x200003 0xd000 :=
  nodePacked 13 2 false
    [(0xddfcfdddd9dd0ddc, .force 9 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x203002226020220, .force 3 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x2000020000000000, .force 5 9 (.force 53 37 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_e000 : Winning 30 0x200003 0xe000 :=
  nodePacked 12 2 false
    [(0x7f77bb3fd5dd0eec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x8840c02a020110, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10014 : Winning 30 0x200003 0x10014 :=
  nodePacked 25 3 false
    [(0xddfdfddddddcddc8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2002220022020, .force 42 63 (.force 8 59 (.force 41 61 (.force 40 43 (.force 56 24 (.force 11 26 (.fork 9 10 57))))))),
    (0x200020000000200, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.fork 51 34 50))))))),
    (0x2000000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 51 34 (.fork 12 14 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10018 : Winning 30 0x200003 0x10018 :=
  nodePacked 5 2 false
    [(0xdfddddddfddccd84, .force 37 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x22002202020040, .force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63)))))),
    (0x3200, .force 15 10 (.force 37 53 (.force 41 61 (.force 42 63 (.force 45 33 (.force 60 30 (.fork 40 20 43))))))),
    (0x2000220000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 37 53 (.force 63 42 (.force 29 46 (.fork 25 17 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10024 : Winning 30 0x200003 0x10024 :=
  nodePacked 38 3 false
    [(0x7f77bbbbfddceec8, .force 4 55 (.force 12 8 (.force 51 25 (.force 42 63 (.fork 34 17 46))))),
    (0x80000000001110, .force 41 61 (.force 35 44 (.force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.fork 34 33 46))))))),
    (0x8008440402020000, .force 4 55 (.force 41 61 (.force 44 35 (.force 12 8 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10028 : Winning 30 0x200003 0x10028 :=
  nodePacked 51 2 false
    [(0x7777bbbbdddcefc4, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x404422021010, .force 61 41 (.force 63 42 (.force 60 62 (.force 57 54 (.force 53 49 (.force 59 55 (.fork 58 48 56))))))),
    (0x8880040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.force 24 27 (.fork 12 36 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10044 : Winning 30 0x200003 0x10044 :=
  nodePacked 10 3 false
    [(0x220220002b028, .force 42 63 (.force 26 58 (.force 41 61 (.force 43 40 (.force 11 56 (.force 59 27 (.fork 8 9 25))))))),
    (0xdfddddddfddc4990, .force 41 61 (.force 5 15 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x2000200, .force 5 15 (.force 37 53 (.force 41 61 (.force 42 63 (.force 43 40 (.force 45 33 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))))),
    (0x2020020000000000, .force 5 15 (.force 9 13 (.force 8 11 (.force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10048 : Winning 30 0x200003 0x10048 :=
  nodePacked 12 2 false
    [(0x7777bbbfdddceea4, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x888000002020110, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 15 14 (.fork 5 9 10)))))),
    (0x404020000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))),
    (0x8000040000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.force 17 49 (.fork 25 29 51)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10084 : Winning 30 0x200003 0x10084 :=
  nodePacked 25 3 false
    [(0xddddfddddddcdf58, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10088 : Winning 30 0x200003 0x10088 :=
  nodePacked 15 2 false
    [(0xddddddddddd05954, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2220022020e0620, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x2000, .force 5 10 (.force 37 53 (.force 41 61 (.force 42 63 (.force 45 33 (.force 60 30 (.fork 40 20 43))))))),
    (0x2000220020000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 37 53 (.force 42 63 (.fork 25 49 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10104 : Winning 30 0x200003 0x10104 :=
  nodePacked 25 3 false
    [(0xddfdfddddddcdcd8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 57 9 (.force 51 54 (.force 12 38 (.force 28 44 (.fork 22 3 19)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10108 : Winning 30 0x200003 0x10108 :=
  nodePacked 51 2 false
    [(0x7777bbbbdddceee4, .force 17 34 (.force 25 29 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x8880444000001010, .force 41 61 (.force 17 34 (.force 49 33 (.force 25 29 (.force 13 37 (.fork 9 5 57)))))),
    (0x422020000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10204 : Winning 30 0x200003 0x10204 :=
  nodePacked 25 3 false
    [(0xddddfddddddcddd8, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 40 43 (.force 60 20 (.force 28 44 (.fork 22 3 19))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10208 : Winning 30 0x200003 0x10208 :=
  nodePacked 12 2 false
    [(0x7777bbbfdddce0e4, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x888000000020d10, .force 61 41 (.force 63 42 (.force 60 62 (.force 28 44 (.force 29 46 (.force 45 13 (.fork 30 15 31))))))),
    (0x8000040002000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 45 33 (.force 15 30 (.fork 5 10 53))))))))))),
    (0x404020000000, .force 61 41 (.force 63 42 (.force 8 4 (.force 60 62 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10404 : Winning 30 0x200003 0x10404 :=
  nodePacked 5 3 false
    [(0xdfddddddfddc9098, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x2022b00, .force 41 61 (.force 42 63 (.force 43 40 (.force 37 53 (.force 45 33 (.force 47 32 (.force 35 39 (.fork 44 38 46)))))))),
    (0x220200000000, .force 37 53 (.force 42 63 (.force 13 9 (.force 25 49 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34)))))))),
    (0x2000000000, .force 41 61 (.force 42 63 (.force 9 13 (.force 25 57 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34)))))))),
    (0x22000000000000, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55)))))))),
    (0x2000000000000000, .force 13 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 49 25 (.force 33 17 (.force 35 34 (.force 41 45 (.force 40 43 (.fork 44 36 38))))))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_10444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_14404,
     True.intro⟩

public theorem win_200003_10408 : Winning 30 0x200003 0x10408 :=
  nodePacked 25 2 false
    [(0xddddfddddddcd9d4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.force 56 26 (.fork 57 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10804 : Winning 30 0x200003 0x10804 :=
  nodePacked 25 3 false
    [(0xddfdfddddddcd5d8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 41 61 (.force 57 9 (.force 60 54 (.fork 40 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10808 : Winning 30 0x200003 0x10808 :=
  nodePacked 5 2 false
    [(0x4000704, .force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.force 34 35 (.fork 17 49 51))))))),
    (0xaff90ff9b9e10d0, .force 15 10 (.force 61 41 (.force 63 42 (.force 60 62 (.force 45 30 (.fork 13 9 29)))))),
    (0x2000, .force 15 10 (.force 37 53 (.force 41 61 (.force 42 63 (.force 45 33 (.force 60 30 (.fork 40 20 43))))))),
    (0xf5006d0060404000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x20000000000, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 15 10 14)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_18808,
     True.intro⟩

public theorem win_200003_11004 : Winning 30 0x200003 0x11004 :=
  nodePacked 37 3 false
    [(0xfff0004dfdeeff8, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 45 33 (.fork 44 38 46))))))),
    (0xf000fd9020000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 15 10 (.fork 48 26 50))))))),
    (0x24b00000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.force 27 39 (.fork 26 24 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_11008 : Winning 30 0x200003 0x11008 :=
  nodePacked 17 2 false
    [(0xcddcdddddd98cd94, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.fork 25 13 29))))),
    (0x1202022042020, .force 51 34 (.force 63 42 (.force 61 41 (.force 60 62 (.force 57 54 (.fork 49 33 53)))))),
    (0x3200020000400000, .force 25 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 63 42 (.force 53 58 (.fork 37 5 13))))))),
    (0x200000000, .force 29 25 (.force 61 41 (.force 51 34 (.force 63 42 (.force 60 62 (.force 57 54 (.force 53 49 (.force 59 55 (.fork 58 48 56))))))))),
    (0x22000000000000, .force 29 25 (.force 41 61 (.force 42 63 (.force 43 40 (.force 34 51 (.force 38 46 (.force 35 44 (.force 32 33 (.fork 47 37 39)))))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_1000000040018,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_2000420080,
     True.intro⟩

public theorem win_200003_12004 : Winning 30 0x200003 0x12004 :=
  nodePacked 38 3 false
    [(0x7777bbbbfddccee8, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x80000000001110, .force 41 61 (.force 35 44 (.force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.fork 34 33 46))))))),
    (0x8808440402020000, .force 4 55 (.force 41 61 (.force 44 35 (.force 12 8 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_12008 : Winning 30 0x200003 0x12008 :=
  nodePacked 51 2 false
    [(0x7777fbbbdddccee4, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x4422021110, .force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 58 56 (.fork 53 48 49))))))),
    (0x8880040000000000, .force 61 41 (.force 17 34 (.force 49 33 (.force 48 50 (.force 53 57 (.force 37 5 (.force 15 26 (.force 39 27 (.force 38 36 (.fork 25 12 29))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_14004 : Winning 30 0x200003 0x14004 :=
  nodePacked 10 3 false
    [(0xdfddddddfddc19d8, .force 5 15 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x220220002a020, .force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 8 9 (.force 43 40 (.fork 59 25 27))))))),
    (0x2000200, .force 15 5 (.force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 3 7 (.force 40 43 (.fork 60 20 22)))))))),
    (0x20000000000, .force 5 15 (.force 42 63 (.force 13 9 (.force 37 53 (.force 25 49 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))))))),
    (0x20000000000000, .force 5 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))))))),
    (0x2000000000000000, .force 5 15 (.force 13 9 (.force 37 53 (.force 42 63 (.force 47 32 (.force 49 25 (.force 17 33 (.force 34 51 (.force 38 46 (.force 39 36 (.force 43 35 (.force 55 4 (.force 23 7 (.force 20 22 (.fork 40 41 60)))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_14008 : Winning 30 0x200003 0x14008 :=
  nodePacked 25 2 false
    [(0x7777bbbbdddcafe4, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x8888444400001010, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_18008 : Winning 30 0x200003 0x18008 :=
  nodePacked 25 2 false
    [(0xddddfddddddc5554, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27)))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7000020000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e000020000,
     True.intro⟩

public theorem win_200003_20024 : Winning 30 0x200003 0x20024 :=
  nodePacked 26 3 false
    [(0x11101180d10008, .force 41 61 (.force 42 63 (.force 58 10 (.force 56 11 (.force 59 57 (.force 8 25 (.fork 40 24 43))))))),
    (0xceeeecee7b0cf7d0, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x100000000000800, .force 16 31 (.force 48 32 (.force 15 37 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 30 45 (.fork 22 3 18))))))))),
    (0x10000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 41 61 (.force 11 56 (.force 3 7 (.force 22 60 (.fork 18 30 33)))))))),
    (0x1000000000000000, .force 16 31 (.force 61 41 (.force 48 32 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.force 37 15 (.force 25 13 (.force 24 27 (.fork 12 36 38)))))))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000020010002,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_420010002,
     True.intro⟩

public theorem win_200003_20028 : Winning 30 0x200003 0x20028 :=
  nodePacked 26 2 false
    [(0x2fff0fff0ddf0d4, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58))))))),
    (0xcc0008000b000700, .force 16 31 (.force 48 32 (.force 41 61 (.force 15 37 (.force 56 11 (.force 60 52 (.force 30 45 (.force 22 18 (.fork 20 23 40))))))))),
    (0x100000000000800, .force 16 31 (.force 41 61 (.force 32 48 (.force 42 63 (.force 47 37 (.force 43 40 (.force 35 39 (.force 38 44 (.fork 34 33 46))))))))),
    (0x10000000000, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.force 41 61 (.force 56 11 (.force 52 60 (.force 55 54 (.force 4 38 (.force 12 8 (.fork 36 20 24))))))))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45)))))))))]
    [41, 60, 61] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000002010002,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_4002010002,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_402010002,
     True.intro⟩

public theorem win_200003_20044 : Winning 30 0x200003 0x20044 :=
  nodePacked 10 3 false
    [(0x7bfefbde7bdc7b08, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x21800180b0, .force 42 63 (.force 26 58 (.force 41 61 (.force 43 40 (.force 11 56 (.force 59 27 (.fork 8 9 25))))))),
    (0x8401040004000000, .force 5 15 (.force 9 13 (.force 8 11 (.force 12 4 (.force 41 61 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20048 : Winning 30 0x200003 0x20048 :=
  nodePacked 9 2 false
    [(0x21802080010004, .force 5 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63)))))),
    (0x7bde7bdf7bdc1990, .force 63 42 (.force 5 13 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48)))))),
    (0xa020, .force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.force 11 10 (.force 56 26 (.fork 40 24 43))))))),
    (0x4004400, .force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))))),
    (0x400040000000000, .force 5 13 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56)))))))))),
    (0x8000000000000000, .force 5 13 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 48 26 (.force 16 32 (.force 60 30 (.force 20 40 (.force 52 56 (.fork 22 7 23)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20084 : Winning 30 0x200003 0x20084 :=
  nodePacked 26 3 false
    [(0x7bfe7bde7bdc7b58, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x1802180018020, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58))))))),
    (0x8400040000000400, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20088 : Winning 30 0x200003 0x20088 :=
  nodePacked 15 2 false
    [(0x7bde7bdf7bdc7b54, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421002004010420, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x8000840080000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20104 : Winning 30 0x200003 0x20104 :=
  nodePacked 37 3 false
    [(0x7fde7bde7bd07ad8, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x210000840d8420, .force 41 61 (.force 45 33 (.force 42 63 (.force 47 32 (.force 44 46 (.force 35 38 (.fork 43 39 40))))))),
    (0x8000840100000000, .force 5 53 (.force 15 10 (.force 41 61 (.force 45 33 (.force 60 30 (.force 22 3 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20108 : Winning 30 0x200003 0x20108 :=
  nodePacked 15 2 false
    [(0x7bfef3de7b5c7ad4, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x401002104810420, .force 61 41 (.force 63 42 (.force 60 62 (.force 45 30 (.force 29 13 (.force 47 31 (.fork 46 12 44))))))),
    (0x8000080080000000, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 48 26 (.force 60 30 (.force 52 56 (.force 22 7 (.fork 20 23 40))))))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20204 : Winning 30 0x200003 0x20204 :=
  nodePacked 26 3 false
    [(0x7bde7bde7bdc7dd8, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x21802180018020, .force 41 61 (.force 56 11 (.force 42 63 (.force 40 43 (.force 8 24 (.force 59 25 (.fork 58 10 57))))))),
    (0x8400040000000000, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20208 : Winning 30 0x200003 0x20208 :=
  nodePacked 15 2 false
    [(0x7bfef3de7b5c6994, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x401002104810420, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x8000080080000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 41 61 (.force 45 33 (.force 60 30 (.force 52 56 (.force 22 7 (.fork 20 23 40))))))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56)))))))))]
    [6, 12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_20248,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_21208,
     True.intro⟩

public theorem win_200003_20404 : Winning 30 0x200003 0x20404 :=
  nodePacked 26 3 false
    [(0x7bde7bde7bdc3b98, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420842000008020, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x180010000, .force 41 61 (.force 11 56 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 15 7 (.force 45 30 (.fork 37 33 48))))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 41 61 (.force 11 56 (.force 3 7 (.force 23 43 (.fork 22 20 60))))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_b0000002,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_e0000002,
     True.intro⟩

public theorem win_200003_20408 : Winning 30 0x200003 0x20408 :=
  nodePacked 48 2 false
    [(0x7bde7bde7bdc7bd4, .force 16 32 (.force 26 31 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x8420000000000020, .force 16 32 (.force 26 31 (.force 15 37 (.force 41 61 (.force 56 11 (.force 60 52 (.force 30 45 (.force 22 18 (.fork 20 23 40))))))))),
    (0x2184018000, .force 61 41 (.force 63 42 (.force 58 53 (.force 60 62 (.force 40 20 (.force 56 52 (.force 59 57 (.force 55 51 (.force 4 38 (.fork 8 12 24)))))))))),
    (0x840000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20804 : Winning 30 0x200003 0x20804 :=
  nodePacked 15 3 false
    [(0x7bfefbde7bdc73d8, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 45 30 (.force 37 33 (.force 48 26 (.fork 32 16 47)))))))),
    (0x8401040184010000, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x2000000000, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 30 45 (.force 10 5 (.force 26 58 (.fork 22 3 18))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20808 : Winning 30 0x200003 0x20808 :=
  nodePacked 15 2 false
    [(0x7bfef3de7b5c73d4, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x401002100810420, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x84000000, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))),
    (0x40000000000, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x80000000000, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 48 26 (.force 32 16 (.force 60 30 (.force 40 20 (.fork 42 47 63))))))))),
    (0x8000000000000000, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 48 26 (.force 32 16 (.force 60 30 (.force 40 20 (.fork 42 43 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_21004 : Winning 30 0x200003 0x21004 :=
  nodePacked 37 3 false
    [(0x3bdefbde7b9c6bd8, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x421000084418420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0xc000040100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_21008 : Winning 30 0x200003 0x21008 :=
  nodePacked 9 2 false
    [(0x7bde7bdf7bdc49d4, .force 63 42 (.force 5 13 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48)))))),
    (0x180208001a020, .force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.force 11 10 (.force 56 26 (.fork 40 24 43))))))),
    (0x4000400, .force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))))),
    (0x400040000000000, .force 5 13 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56)))))))))),
    (0x20000000000000, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.force 42 63 (.force 8 59 (.force 11 10 (.force 56 26 (.fork 40 24 43))))))))),
    (0x8000000000000000, .force 5 13 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 48 26 (.force 16 32 (.force 60 30 (.force 20 40 (.force 52 56 (.fork 22 7 23)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_22004 : Winning 30 0x200003 0x22004 :=
  nodePacked 37 3 false
    [(0x7fde7bdefbdc1b98, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x2100000401c460, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000840100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
