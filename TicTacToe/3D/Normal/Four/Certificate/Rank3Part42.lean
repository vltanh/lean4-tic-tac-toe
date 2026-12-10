module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_10010800000 : Winning 30 0x200003 0x10010800000 :=
  nodePacked 25 2 false
    [(0xddddfcddcd5ddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10020000004 : Winning 30 0x200003 0x10020000004 :=
  nodePacked 37 3 false
    [(0xdfdddcddddddddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 41 61 (.force 45 33 (.force 60 30 (.force 22 3 (.fork 52 7 56))))))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10040000004 : Winning 30 0x200003 0x10040000004 :=
  nodePacked 25 3 false
    [(0x7777fabb9dddeee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x8888044400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10040000008 : Winning 30 0x200003 0x10040000008 :=
  nodePacked 25 2 false
    [(0xddddfcdd9dddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10040100000 : Winning 30 0x200003 0x10040100000 :=
  nodePacked 37 2 false
    [(0xdfdddcddbdcddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10040400000 : Winning 30 0x200003 0x10040400000 :=
  nodePacked 26 2 false
    [(0x7bdefade0b9e7bdc, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x421000130000420, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x2000008000, .force 16 31 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x8000000080010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 37 48 (.fork 5 10 53)))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10040800000 : Winning 30 0x200003 0x10040800000 :=
  nodePacked 37 2 false
    [(0xdfdddcddbd5ddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000000014 : Winning 30 0x200003 0x20000000014 :=
  nodePacked 5 3 false
    [(0x7bde79de7bde7bc8, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.force 8 59 (.force 32 47 (.force 48 16 (.fork 15 14 26))))))))))),
    (0x8401840184010000, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))),
    (0x2000000000, .force 9 13 (.force 10 15 (.force 8 11 (.force 42 63 (.force 25 59 (.force 26 58 (.force 27 24 (.force 29 17 (.force 31 16 (.force 19 23 (.fork 28 22 30))))))))))),
    (0x20000000000000, .force 13 9 (.force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 25 49 (.force 29 17 (.fork 12 14 46)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_20000008014,
     True.intro⟩

public theorem win_200003_20000000018 : Winning 30 0x200003 0x20000000018 :=
  nodePacked 5 2 false
    [(0x6bde79dd7b9a7bc4, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8400, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 61 45 (.force 63 42 (.force 12 46 (.force 38 51 (.force 60 62 (.force 40 20 (.force 44 28 (.fork 36 32 39)))))))))))),
    (0x8401840284050000, .force 13 9 (.force 15 10 (.force 12 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))),
    (0x20000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 13 9 (.force 12 14 (.force 29 46 (.force 30 28 (.fork 45 60 61))))))))]
    [22, 37, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_20000400018,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208023_22000000418),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_2004028000,
     True.intro⟩

public theorem win_200003_20000000024 : Winning 30 0x200003 0x20000000024 :=
  nodePacked 25 3 false
    [(0x7777f9bbddddee08, .force 42 63 (.force 8 59 (.force 17 29 (.force 12 4 (.fork 51 34 38))))),
    (0x8800040000001d0, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 42 63 (.force 32 47 (.fork 48 16 50))))))),
    (0x1000, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 39 36 (.force 15 27 (.fork 48 26 50)))))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 32 47 (.fork 48 16 50))))))))),
    (0x400000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 29 (.force 49 33 (.force 37 13 (.force 32 47 (.fork 48 16 50))))))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 38 12 (.force 4 55 (.force 39 36 (.force 15 27 (.fork 48 26 50))))))))),
    (0x8000000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50)))))))))]
    [17, 51] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000000008012,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20020000008010,
     True.intro⟩

public theorem win_200003_20000000028 : Winning 30 0x200003 0x20000000028 :=
  nodePacked 25 2 false
    [(0x6f77b0bbdd9deec4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x80804d4000000110, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))),
    (0x1000, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 48 50 (.fork 32 16 47))))))))),
    (0x400000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 29 (.force 49 33 (.force 37 13 (.force 48 50 (.fork 32 16 47)))))))))]
    [17, 22, 51, 60] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2000008012,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1002000008010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_22000008010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2004008010,
     True.intro⟩

public theorem win_200003_20000000030 : Winning 30 0x200003 0x20000000030 :=
  nodePacked 17 2 false
    [(0x4000c, .force 49 33 (.force 51 34 (.force 25 29 (.force 37 13 (.force 42 63 (.force 32 47 (.fork 48 16 50))))))),
    (0xfff4fdf0ffd8ff00, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x3000000010000, .force 25 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 63 42 (.force 22 28 (.fork 23 20 43))))))),
    (0x300000000, .force 25 29 (.force 2 3 (.force 34 51 (.force 18 50 (.force 19 16 (.force 22 28 (.fork 42 62 63))))))),
    (0x8000c00000000, .force 2 3 (.force 33 49 (.force 25 29 (.force 42 63 (.force 22 62 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))))))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_20000070000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_1000108010,
     True.intro⟩

public theorem win_200003_20000000050 : Winning 30 0x200003 0x20000000050 :=
  nodePacked 5 2 false
    [(0x7bde79de7bde7b8c, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 2 3 (.force 37 53 (.force 42 63 (.force 22 62 (.force 32 47 (.force 48 16 (.force 52 7 (.force 60 56 (.fork 20 23 40))))))))),
    (0x8000, .force 3 2 (.force 9 13 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))),
    (0x8401840184010000, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))),
    (0x2000000000, .force 2 3 (.force 9 13 (.force 10 15 (.force 42 63 (.force 22 62 (.force 23 20 (.force 26 58 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29))))))))))),
    (0x20000000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 2 3 (.force 63 42 (.force 29 46 (.force 45 61 (.force 31 47 (.fork 30 28 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000000060 : Winning 30 0x200003 0x20000000060 :=
  nodePacked 17 2 false
    [(0x77f7b9bbddddee0c, .force 51 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x8800444022001100, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x8000400000000, .force 2 3 (.force 33 49 (.force 25 29 (.force 42 63 (.force 22 62 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))))))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_20000070000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_200000e0000,
     True.intro⟩

public theorem win_200003_20000000090 : Winning 30 0x200003 0x20000000090 :=
  nodePacked 5 2 false
    [(0x7bde79defbde7b4c, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400, .force 3 2 (.force 9 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))),
    (0x8000, .force 3 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49))))))))),
    (0x8401840104010000, .force 13 9 (.force 15 10 (.force 12 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))),
    (0x20002000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000000a0 : Winning 30 0x200003 0x200000000a0 :=
  nodePacked 4 2 false
    [(0x7f77b03fdd5dee4c, .force 12 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x10022021100, .force 2 3 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))))),
    (0x8000800000, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0x4000000000, .force 2 3 (.force 8 12 (.force 42 63 (.force 22 62 (.force 23 20 (.force 25 59 (.force 19 28 (.force 31 27 (.force 16 26 (.fork 17 18 29)))))))))),
    (0x40000000000, .force 12 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 25 51 (.force 29 17 (.force 22 54 (.force 23 20 (.fork 63 43 46))))))))),
    (0x80000000000, .force 12 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 25 51 (.force 29 17 (.force 22 54 (.force 23 20 (.fork 63 42 46))))))))),
    (0x400000000000, .force 12 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 25 51 (.force 29 17 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))),
    (0x8000000000000, .force 3 2 (.force 12 8 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 55 (.force 22 54 (.fork 23 20 43))))))))),
    (0x80000000000000, .force 3 2 (.force 12 8 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))))),
    (0x8000000000000000, .force 12 8 (.force 2 3 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 18 (.force 26 14 (.force 16 31 (.fork 48 32 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000000104 : Winning 30 0x200003 0x20000000104 :=
  nodePacked 17 3 false
    [(0x7773b9bbddd9eee8, .force 51 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 49 33 (.force 51 34 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.fork 48 26 50))))))),
    (0x22040000, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53)))))))),
    (0xc000400000000, .force 63 42 (.force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000000110 : Winning 30 0x200003 0x20000000110 :=
  nodePacked 37 2 false
    [(0x7fde79de7bde7acc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000004000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 3 2 (.force 63 42 (.force 43 23 (.force 53 5 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))),
    (0x8001840180010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 3 2 (.force 51 34 (.force 15 10 (.force 11 7 (.fork 12 14 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000000120 : Winning 30 0x200003 0x20000000120 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xfff0fdf1ffd0fed0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000000210 : Winning 30 0x200003 0x20000000210 :=
  nodePacked 25 2 false
    [(0x5000c, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0xfff4fdf0ddd8fde0, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x20000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 19 28 (.force 31 27 (.force 16 26 (.force 32 48 (.force 37 47 (.force 49 13 (.fork 17 18 33))))))))))),
    (0x3000b00000000, .force 42 63 (.force 2 3 (.force 22 62 (.force 19 28 (.force 17 29 (.force 18 16 (.fork 34 50 51))))))),
    (0x8000400000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 19 28 (.force 31 27 (.force 16 26 (.force 32 48 (.force 37 47 (.force 49 13 (.fork 17 18 29)))))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_108082,
     True.intro⟩

public theorem win_200003_20000000220 : Winning 30 0x200003 0x20000000220 :=
  nodePacked 25 2 false
    [(0x77f7b9bbddddeccc, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8800444000001110, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x420020000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 2 3 (.force 42 63 (.force 32 47 (.force 22 62 (.force 19 28 (.fork 16 18 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000000404 : Winning 30 0x200003 0x20000000404 :=
  nodePacked 25 3 false
    [(0x7777f9bbddddaaa8, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x880000000001110, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 51 34 (.force 63 42 (.fork 48 50 58))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 32 47 (.fork 48 16 50))))))))),
    (0x8004400000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 61 57 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 38 12 (.force 39 36 (.force 15 27 (.fork 48 26 50)))))))),
    (0x8000000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50)))))))))]
    [6, 14, 17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0000000008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0000000008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_a0000000008002,
     True.intro⟩

public theorem win_200003_20000000408 : Winning 30 0x200003 0x20000000408 :=
  nodePacked 17 2 false
    [(0x6777b9bbdd9de9a4, .force 51 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000000250, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0x22001000, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 63 (.force 37 47 (.force 53 5 (.force 57 61 (.force 15 26 (.force 60 54 (.force 40 20 (.force 36 44 (.fork 39 27 38))))))))))))),
    (0x8000400000000, .force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))))))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_20400400008,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_80002004008000,
     True.intro⟩

public theorem win_200003_20000000410 : Winning 30 0x200003 0x20000000410 :=
  nodePacked 17 2 false
    [(0xd400c, .force 49 33 (.force 51 34 (.force 25 29 (.force 37 13 (.force 53 5 (.force 63 42 (.fork 48 50 58))))))),
    (0xfff4fdf1ffd0bba0, .force 3 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0xb000e00000040, .force 2 3 (.force 25 29 (.force 42 63 (.force 22 62 (.force 19 28 (.force 23 20 (.force 31 27 (.fork 16 18 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000000420 : Winning 30 0x200003 0x20000000420 :=
  nodePacked 51 2 false
    [(0x77f7b9bbddddeacc, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800444022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000000440 : Winning 30 0x200003 0x20000000440 :=
  nodePacked 25 2 false
    [(0x8104800080008, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))))),
    (0xfff0edb0ddd0bbb0, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x7000720074000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0000000008000,
     True.intro⟩

public theorem win_200003_20000000480 : Winning 30 0x200003 0x20000000480 :=
  nodePacked 48 2 false
    [(0x7bde70de7bde7b5c, .force 16 32 (.force 26 31 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x84208d2084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000000500 : Winning 30 0x200003 0x20000000500 :=
  nodePacked 25 2 false
    [(0x7777b9bbdddde0ec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 3 2 (.force 17 29 (.force 33 49 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x20020000, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 19 28 (.force 31 27 (.force 16 26 (.force 32 48 (.force 37 47 (.force 13 49 (.fork 5 9 53))))))))))),
    (0x8000400000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))))))]
    [9, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80000000808080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80008000808000,
     True.intro⟩

public theorem win_200003_20000000600 : Winning 30 0x200003 0x20000000600 :=
  nodePacked 25 2 false
    [(0x800080008000c, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))))),
    (0xfff4fdf1ddd0b0b0, .force 3 2 (.force 17 29 (.force 33 49 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x3000620074040, .force 42 63 (.force 8 59 (.force 12 4 (.force 2 3 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))))]
    [8, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80000000808080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80008000008080,
     True.intro⟩

public theorem win_200003_20000000810 : Winning 30 0x200003 0x20000000810 :=
  nodePacked 26 2 false
    [(0x7bfe79de7bde73cc, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x1802180010020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x8400040000008400, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000000820 : Winning 30 0x200003 0x20000000820 :=
  nodePacked 25 2 false
    [(0x7677f0bbd9dde7cc, .force 17 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0x88800d4000001010, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x420020000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 2 3 (.force 42 63 (.force 32 47 (.force 22 62 (.force 19 28 (.fork 16 18 48)))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008000008010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008008010,
     True.intro⟩

public theorem win_200003_20000000c00 : Winning 30 0x200003 0x20000000c00 :=
  nodePacked 26 2 false
    [(0x7bde70de7bde70dc, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x21012100000020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 34 50 (.force 16 31 (.fork 17 19 51))))))),
    (0x84008c0000008000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25)))))))),
    (0x10000, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 18 30 (.force 34 50 (.force 17 51 (.force 25 29 (.force 49 33 (.force 37 13 (.force 7 52 (.force 55 39 (.fork 38 4 46))))))))))))),
    (0x80000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 34 50 (.force 17 51 (.force 19 16 (.fork 25 28 29))))))))]
    [8, 9] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000088800000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000088080000,
     True.intro⟩

public theorem win_200003_20000001010 : Winning 30 0x200003 0x20000001010 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0xfff0fdf0ffd8efe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 18 33 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000001020 : Winning 30 0x200003 0x20000001020 :=
  nodePacked 17 2 false
    [(0x4, .force 49 33 (.force 51 34 (.force 50 48 (.force 25 29 (.force 63 42 (.force 55 59 (.force 38 4 (.force 26 14 (.force 31 16 (.force 15 47 (.fork 27 24 39))))))))))),
    (0x4000000008, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63))))))),
    (0xfff4fdb0fdd8efd0, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x3000000010000, .force 25 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 63 42 (.force 22 28 (.fork 23 20 43))))))),
    (0x40000, .force 2 3 (.force 51 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 37 13 (.fork 42 47 63)))))))),
    (0xc02000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))))),
    (0x300000000, .force 25 29 (.force 2 3 (.force 34 51 (.force 18 50 (.force 19 16 (.force 22 28 (.fork 42 62 63))))))),
    (0x8000000000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 63 42 (.force 43 23 (.force 26 31 (.force 27 24 (.force 11 59 (.fork 15 7 37)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000001400 : Winning 30 0x200003 0x20000001400 :=
  nodePacked 17 2 false
    [(0x10010d004c, .force 49 33 (.force 51 34 (.force 25 29 (.force 37 13 (.force 53 5 (.force 63 42 (.fork 48 50 58))))))),
    (0xfff4fde1fed0abb0, .force 3 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x3000200004000, .force 2 3 (.force 34 51 (.force 25 29 (.force 42 63 (.force 46 38 (.force 22 62 (.force 19 28 (.fork 18 16 50)))))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))))),
    (0x8000800000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000002010 : Winning 30 0x200003 0x20000002010 :=
  nodePacked 26 2 false
    [(0x7bfe79de7bde5bcc, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x1802180018020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x8400040000000400, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000002020 : Winning 30 0x200003 0x20000002020 :=
  nodePacked 51 2 false
    [(0x7f77b9bbddddcecc, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080444020001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x402020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000002400 : Winning 30 0x200003 0x20000002400 :=
  nodePacked 51 2 false
    [(0x7f77b9bbddddcaec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080440022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x4400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000004004 : Winning 30 0x200003 0x20000004004 :=
  nodePacked 37 3 false
    [(0x7fde79de7bde3b98, .force 42 63 (.force 32 47 (.force 5 53 (.force 48 16 (.fork 15 10 26))))),
    (0x1840184018000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 4 55 (.force 36 39 (.force 52 20 (.fork 7 6 22)))))))))),
    (0x8000000000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))))))]
    [5, 6, 10, 53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_220000000008002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_222000000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2220000000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_220000000008004,
     True.intro⟩

public theorem win_200003_20000004008 : Winning 30 0x200003 0x20000004008 :=
  nodePacked 17 2 false
    [(0x6777b0bbdd9dafe4, .force 63 42 (.force 51 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x88804d4000000010, .force 49 33 (.force 51 34 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.fork 48 26 50))))))),
    (0x22001000, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26)))))))),
    (0x8000400000000, .force 25 29 (.force 42 63 (.force 49 33 (.force 37 13 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))))))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_4020000400008,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40002004008000,
     True.intro⟩

public theorem win_200003_20000004010 : Winning 30 0x200003 0x20000004010 :=
  nodePacked 37 2 false
    [(0x7fde79de7bde3bcc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000004000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x800000000400, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x8000, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 29 25 (.force 32 16 (.fork 34 35 51))))))))),
    (0x8001040180010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.force 39 27 (.fork 38 12 36))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000004020 : Winning 30 0x200003 0x20000004020 :=
  nodePacked 51 2 false
    [(0x77f7b9bbddddaecc, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800444022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000004040 : Winning 30 0x200003 0x20000004040 :=
  nodePacked 10 2 false
    [(0x7bde79de7bde3b9c, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37))))),
    (0x8020, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 26 58 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27))))))))),
    (0x421002104010000, .force 3 2 (.force 15 5 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))))),
    (0x800080000000, .force 2 3 (.force 15 5 (.force 42 63 (.force 22 62 (.force 26 58 (.force 30 18 (.force 60 45 (.fork 20 23 40)))))))),
    (0x8000040000000000, .force 3 2 (.force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 7 52 (.force 23 20 (.force 31 27 (.fork 16 18 26)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000004080 : Winning 30 0x200003 0x20000004080 :=
  nodePacked 51 2 false
    [(0x77f7b9bbddddae6c, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800444022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000004100 : Winning 30 0x200003 0x20000004100 :=
  nodePacked 15 2 false
    [(0x3adc, .force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x20, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x400, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11))))))))),
    (0xfffffdffffdf0000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000004200 : Winning 30 0x200003 0x20000004200 :=
  nodePacked 25 2 false
    [(0x77f7b9bbddddacec, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8800444000001110, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x420020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 2 3 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000004400 : Winning 30 0x200003 0x20000004400 :=
  nodePacked 37 2 false
    [(0x7bdef0de7bde0b98, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x420000000003060, .force 2 3 (.force 42 63 (.force 32 47 (.force 48 16 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0x10d0184018000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 4 55 (.force 36 39 (.force 52 20 (.fork 7 6 22)))))))))),
    (0x8000000000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 2 3 (.force 42 59 (.force 32 47 (.force 48 16 (.force 24 36 (.fork 26 15 27)))))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2220000000008000,
     True.intro⟩

public theorem win_200003_20000004800 : Winning 30 0x200003 0x20000004800 :=
  nodePacked 26 2 false
    [(0x7bfe79de7bde33dc, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x401802100000420, .force 31 16 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))))),
    (0x8000040000008000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25)))))))),
    (0x80010000, .force 42 63 (.force 10 58 (.force 2 3 (.force 15 5 (.force 22 62 (.force 30 18 (.force 60 45 (.fork 20 23 40))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000005000 : Winning 30 0x200003 0x20000005000 :=
  nodePacked 15 2 false
    [(0x7bdeb9de5bde2bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x421402124010020, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))),
    (0x400, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 27 24 39)))))))))),
    (0x40080000000, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 26 48 (.force 51 34 (.fork 27 24 39)))))))),
    (0x8000000000000000, .force 2 3 (.force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.force 22 62 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000006000 : Winning 30 0x200003 0x20000006000 :=
  nodePacked 12 2 false
    [(0x7777b9bfdddd8eec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80000000000110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0x8808440020020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))),
    (0x4002000000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000008010 : Winning 30 0x200003 0x20000008010 :=
  nodePacked 17 2 false
    [(0x90005000c, .force 25 29 (.force 63 42 (.force 49 33 (.force 37 13 (.force 53 5 (.force 48 58 (.fork 51 34 50))))))),
    (0xfff0fdf0ffd87fe0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x7000600000000, .force 2 3 (.force 25 29 (.force 42 63 (.force 59 8 (.force 22 62 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26))))))))),
    (0x8000000000000, .force 2 3 (.force 33 49 (.force 25 29 (.force 42 63 (.force 22 62 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000008020 : Winning 30 0x200003 0x20000008020 :=
  nodePacked 51 2 false
    [(0x7002a040d000c, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0xfff0fdd1fbd07fd0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000008400 : Winning 30 0x200003 0x20000008400 :=
  nodePacked 51 2 false
    [(0x7f7739bb5ddd6aec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080c440a2001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 55 59 (.force 19 35 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000c000 : Winning 30 0x200003 0x2000000c000 :=
  nodePacked 12 2 false
    [(0x777779bb5ddd2eec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x80000000000110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0x88088404a0020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))),
    (0x2000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 4 8 (.force 55 38 (.force 7 39 (.force 5 6 (.fork 37 52 53))))))))),
    (0x4000000000, .force 8 4 (.force 2 3 (.force 42 63 (.force 25 59 (.force 17 29 (.force 22 62 (.force 19 28 (.force 18 16 (.fork 34 50 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000010010 : Winning 30 0x200003 0x20000010010 :=
  nodePacked 5 2 false
    [(0xddd5fd9bdddc00cc, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))),
    (0x8900, .force 3 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49))))))))),
    (0x200, .force 53 37 (.force 3 2 (.force 15 10 (.force 63 42 (.force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))))),
    (0x400, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 15 14 (.force 26 48 (.fork 27 24 39))))))))),
    (0x220a004422023000, .force 37 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))),
    (0x4000, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 15 10 (.force 26 48 (.fork 27 24 39))))))))),
    (0x20002000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000010020 : Winning 30 0x200003 0x20000010020 :=
  nodePacked 38 2 false
    [(0x7777b9bbfddceecc, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x888000002021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x440400000000, .force 4 55 (.force 12 8 (.force 25 51 (.force 3 2 (.force 6 9 (.force 22 54 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))))),
    (0x8000000000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 22 54 (.force 20 23 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000010040 : Winning 30 0x200003 0x20000010040 :=
  nodePacked 51 2 false
    [(0x77f7b9bbdddceeac, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x404422021110, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47))))))),
    (0x8800040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 5 53 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000010080 : Winning 30 0x200003 0x20000010080 :=
  nodePacked 51 2 false
    [(0x77f7b9bbdddcee6c, .force 17 34 (.force 42 63 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800444000001110, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 5 53 (.fork 15 10 26))))))),
    (0x20000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43)))))))),
    (0x422000000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000010100 : Winning 30 0x200003 0x20000010100 :=
  nodePacked 51 2 false
    [(0x7777b9bbdddceeec, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 5 53 (.fork 15 10 26))))))),
    (0x422020000, .force 3 2 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000010200 : Winning 30 0x200003 0x20000010200 :=
  nodePacked 17 2 false
    [(0x77f7e9b3dddcecec, .force 25 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x8800144000001110, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 5 53 (.fork 15 10 26))))))),
    (0x20000000, .force 49 33 (.force 3 2 (.force 51 34 (.force 63 42 (.force 59 55 (.force 35 19 (.force 43 23 (.force 27 11 (.fork 39 15 47))))))))),
    (0x8000c00000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 3 2 (.force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.fork 26 24 48)))))))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_28088,
     True.intro⟩

public theorem win_200003_20000010400 : Winning 30 0x200003 0x20000010400 :=
  nodePacked 25 2 false
    [(0x7777b9bbdddcebec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x880404000001010, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 51 34 (.force 48 50 (.fork 63 42 58))))))),
    (0x20000, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 8 59 (.force 4 12 (.force 55 38 (.force 7 39 (.force 37 52 (.fork 5 6 53)))))))))),
    (0x420000000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000040000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 51 34 (.force 48 50 (.force 26 15 (.force 24 27 (.fork 12 36 38))))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 2 3 (.force 42 63 (.force 32 47 (.force 22 62 (.force 7 52 (.force 4 6 (.fork 8 12 59)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000010800 : Winning 30 0x200003 0x20000010800 :=
  nodePacked 25 2 false
    [(0x7677b9bbd9dce7ec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x20000, .force 42 63 (.force 2 3 (.force 22 62 (.force 23 20 (.force 8 59 (.force 4 12 (.force 55 38 (.force 7 39 (.force 37 52 (.fork 5 6 53)))))))))),
    (0x420000000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 3 2 (.force 15 10 (.force 63 42 (.force 31 47 (.force 26 48 (.force 27 24 (.fork 23 19 43)))))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008000028000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008028000,
     True.intro⟩

public theorem win_200003_20000012000 : Winning 30 0x200003 0x20000012000 :=
  nodePacked 38 2 false
    [(0x7777b9bbfddcceec, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x888000002021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8000440400000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000014000 : Winning 30 0x200003 0x20000014000 :=
  nodePacked 12 2 false
    [(0x7777f9bbdddcaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0x8888044422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
