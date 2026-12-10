module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_40100000000004 : Winning 30 0x200003 0x40100000000004 :=
  nodePacked 25 3 false
    [(0xddbdedddddddddd8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40100000000008 : Winning 30 0x200003 0x40100000000008 :=
  nodePacked 25 2 false
    [(0x7737abbbddddefe4, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x8888444400001010, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40100000100000 : Winning 30 0x200003 0x40100000100000 :=
  nodePacked 37 2 false
    [(0xdf0dcdddfdcddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 42 63 (.fork 32 16 47)))))),
    (0x2092220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40100000400000 : Winning 30 0x200003 0x40100000400000 :=
  nodePacked 38 2 false
    [(0x4000040000000004, .force 4 55 (.force 61 41 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))),
    (0x3737ebbbdd9deee8, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x88000002000110, .force 2 3 (.force 42 63 (.force 34 46 (.force 50 18 (.force 26 14 (.force 16 31 (.force 48 32 (.force 15 37 (.fork 10 5 58))))))))),
    (0x1000, .force 55 4 (.force 2 3 (.force 63 42 (.force 51 59 (.force 34 17 (.force 50 18 (.force 48 49 (.force 16 32 (.fork 26 14 31))))))))),
    (0x8800000420020000, .force 4 55 (.force 41 61 (.force 3 2 (.force 12 8 (.force 9 6 (.fork 25 51 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40120000000000 : Winning 30 0x200003 0x40120000000000 :=
  nodePacked 38 2 false
    [(0x7737e0bbddddeeec, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x888000002020110, .force 2 3 (.force 42 63 (.force 34 46 (.force 50 18 (.force 26 14 (.force 16 31 (.force 48 32 (.force 15 37 (.fork 10 5 58))))))))),
    (0x1000, .force 63 42 (.force 55 4 (.force 51 59 (.force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35)))))))),
    (0x8000090020000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 51 25 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))))),
    (0x40400000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 9 6 (.fork 13 5 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40140000000000 : Winning 30 0x200003 0x40140000000000 :=
  nodePacked 48 2 false
    [(0x400400060044000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 24 27 (.force 29 17 (.fork 61 41 45))))))))),
    (0xbfb0ebf0ff98fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xa000900030000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40180000000000 : Winning 30 0x200003 0x40180000000000 :=
  nodePacked 37 2 false
    [(0xdf0dc5ddfddddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0xb0000000000020, .force 41 61 (.force 3 2 (.force 42 63 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40200000000004 : Winning 30 0x200003 0x40200000000004 :=
  nodePacked 37 3 false
    [(0xcd95dddddddddfd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 40 43 (.force 60 20 (.force 52 56 (.fork 22 3 7)))))))),
    (0x320a020222022000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40200000000008 : Winning 30 0x200003 0x40200000000008 :=
  nodePacked 25 2 false
    [(0xddbcddddddd9ddd4, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2203022200042220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40200000100000 : Winning 30 0x200003 0x40200000100000 :=
  nodePacked 25 2 false
    [(0xdd9dddddddcddfdc, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40200000400000 : Winning 30 0x200003 0x40200000400000 :=
  nodePacked 38 2 false
    [(0x7f079bbbed95eeec, .force 4 55 (.force 12 8 (.force 51 25 (.force 42 63 (.fork 34 17 46))))),
    (0xb0000012000110, .force 42 63 (.force 3 2 (.force 41 61 (.force 34 46 (.force 51 17 (.fork 35 19 44)))))),
    (0x400021000, .force 55 4 (.force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 63 42 59)))))),
    (0x40000080000, .force 4 55 (.force 61 41 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))),
    (0x8400000000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))),
    (0x8000000000000000, .force 41 61 (.force 35 44 (.force 3 2 (.force 51 19 (.force 25 12 (.fork 17 29 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40220000000000 : Winning 30 0x200003 0x40220000000000 :=
  nodePacked 37 2 false
    [(0x800c, .force 63 42 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))))),
    (0x20b0004020407f70, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xdf0fdd9fdf9f0080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40240000000000 : Winning 30 0x200003 0x40240000000000 :=
  nodePacked 17 2 false
    [(0xdd9dd0dddddddfdc, .force 49 33 (.force 25 29 (.force 37 13 (.force 61 41 (.fork 53 5 57))))),
    (0x22200b2022002020, .force 3 2 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))),
    (0x2000200000000, .force 3 2 (.force 51 34 (.force 35 19 (.force 25 29 (.force 38 12 (.fork 41 44 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40280000000000 : Winning 30 0x200003 0x40280000000000 :=
  nodePacked 15 2 false
    [(0x7b0e53defbde7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x84b1842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40400000000004 : Winning 30 0x200003 0x40400000000004 :=
  nodePacked 37 3 false
    [(0xdf0d9dddfdddddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 40 43 (.force 44 36 (.force 33 45 (.fork 35 34 38))))))),
    (0x2092220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40400000000008 : Winning 30 0x200003 0x40400000000008 :=
  nodePacked 25 2 false
    [(0x7737b3bbdd5deee4, .force 42 63 (.force 8 59 (.force 17 29 (.force 12 4 (.fork 51 34 38))))),
    (0x88880c4400801110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 42 63 (.force 8 59 (.fork 10 11 15)))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40400000100000 : Winning 30 0x200003 0x40400000100000 :=
  nodePacked 25 2 false
    [(0x7737bbbbddcdefec, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x8888044400001010, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40400000400000 : Winning 30 0x200003 0x40400000400000 :=
  nodePacked 38 2 false
    [(0x4008000000000004, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))),
    (0x3737bbbbdd9defe8, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x8880000000000010, .force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))),
    (0x420021000, .force 63 42 (.force 55 4 (.force 51 59 (.force 41 61 (.force 35 44 (.fork 3 2 19)))))),
    (0x2000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 42 63 (.force 40 43 (.fork 60 20 28))))))),
    (0x40000000000, .force 4 55 (.force 61 41 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40420000000000 : Winning 30 0x200003 0x40420000000000 :=
  nodePacked 37 2 false
    [(0x7b0e39df7bde7bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0xb0000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59)))))))),
    (0x8401840084010000, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40440000000000 : Winning 30 0x200003 0x40440000000000 :=
  nodePacked 38 2 false
    [(0x200010080040000c, .force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))))),
    (0x18b0000010000110, .force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))),
    (0xc70fa9b7ed9feee0, .force 41 61 (.force 4 55 (.force 12 8 (.force 44 35 (.force 60 28 (.fork 3 2 22)))))),
    (0x2001000, .force 4 55 (.force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))))),
    (0x20000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 9 6 (.fork 13 5 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40480000000000 : Winning 30 0x200003 0x40480000000000 :=
  nodePacked 37 2 false
    [(0xdf0d95ddfddddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0xb0000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40800000000004 : Winning 30 0x200003 0x40800000000004 :=
  nodePacked 25 3 false
    [(0xdd9d7ddddddddfd8, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40800000000008 : Winning 30 0x200003 0x40800000000008 :=
  nodePacked 25 2 false
    [(0xdd9c5dddddd9dfd4, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2223222200042020, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40800000100000 : Winning 30 0x200003 0x40800000100000 :=
  nodePacked 25 2 false
    [(0xdd9d7dddddcddfdc, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40800000400000 : Winning 30 0x200003 0x40800000400000 :=
  nodePacked 38 2 false
    [(0x4000040000000004, .force 4 55 (.force 61 41 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))),
    (0x37377b9add9defe8, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x8880000000000010, .force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 25 12 (.fork 17 29 34)))))),
    (0x2520021000, .force 55 4 (.force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 63 42 59)))))),
    (0x8000002000000, .force 4 55 (.force 3 2 (.force 61 41 (.force 12 8 (.force 9 6 (.force 13 5 (.force 29 45 (.fork 63 42 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40820000000000 : Winning 30 0x200003 0x40820000000000 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xffb07df1ffd0fff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 55 59 (.force 19 35 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40840000000000 : Winning 30 0x200003 0x40840000000000 :=
  nodePacked 37 2 false
    [(0xdd0d59dfdddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2b2000002020220, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2000, .force 5 53 (.force 15 10 (.force 26 48 (.force 3 2 (.force 11 7 (.fork 41 56 61)))))),
    (0x2000220020000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40880000000000 : Winning 30 0x200003 0x40880000000000 :=
  nodePacked 35 2 false
    [(0xd000c, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))))),
    (0x5fb701b3ffd0fff0, .force 41 61 (.force 3 2 (.force 51 19 (.force 34 17 (.force 38 44 (.fork 42 46 63)))))),
    (0x8000400020000, .force 3 2 (.force 41 61 (.force 38 44 (.force 4 55 (.force 8 12 (.force 60 22 (.force 40 20 (.force 56 24 (.force 11 26 (.force 10 9 (.fork 15 5 7))))))))))),
    (0x8000444000000000, .force 3 2 (.force 51 19 (.force 17 34 (.force 49 33 (.force 50 48 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57))))))))),
    (0x2000320000000000, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000018 : Winning 30 0x200003 0x1000000000000018 :=
  nodePacked 5 2 false
    [(0x6bde79defb9e7bc4, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8401840104018400, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20002000400000, .force 41 61 (.force 9 13 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_2004028000,
     True.intro⟩

public theorem win_200003_1000000000000024 : Winning 30 0x200003 0x1000000000000024 :=
  nodePacked 17 3 false
    [(0x67f3bbbbddd9ee08, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x4040220411d0, .force 33 49 (.force 34 51 (.force 32 35 (.force 42 63 (.force 37 47 (.fork 41 45 61)))))),
    (0xc000400000000, .force 25 29 (.force 49 33 (.force 61 41 (.force 57 53 (.force 37 13 (.force 42 63 (.force 32 47 (.force 48 16 (.force 59 8 (.force 58 56 (.fork 26 10 15))))))))))),
    (0x800040000000000, .force 49 33 (.force 51 34 (.force 25 29 (.force 37 13 (.force 38 12 (.force 4 55 (.force 39 36 (.force 15 27 (.fork 48 26 50))))))))),
    (0x8000000000000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000028 : Winning 30 0x200003 0x1000000000000028 :=
  nodePacked 25 2 false
    [(0x6f77b9bbdd9deec4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8080444000000010, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))),
    (0x400100, .force 41 61 (.force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12)))))),
    (0x1000, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 48 50 (.fork 32 16 47))))))))),
    (0x400000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 29 (.force 49 33 (.force 37 13 (.force 48 50 (.fork 32 16 47)))))))))]
    [17, 41, 51] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2004000012,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2004008010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_22004000010,
     True.intro⟩

public theorem win_200003_1000000000000030 : Winning 30 0x200003 0x1000000000000030 :=
  nodePacked 25 2 false
    [(0xc000c, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 42 63 (.force 32 47 (.fork 48 16 50))))))),
    (0xeff0fff1ddd0ff00, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0xf000e20030000, .force 41 61 (.force 57 9 (.force 2 3 (.force 42 63 (.force 62 22 (.force 59 8 (.force 43 40 (.force 11 27 (.fork 56 26 58)))))))))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10000004100010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1004100010,
     True.intro⟩

public theorem win_200003_1000000000000050 : Winning 30 0x200003 0x1000000000000050 :=
  nodePacked 5 2 false
    [(0xcfdddddfdd9dcd84, .force 37 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x2002220022423208, .force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20002000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 2 3 (.force 63 42 (.force 29 46 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000060 : Winning 30 0x200003 0x1000000000000060 :=
  nodePacked 25 2 false
    [(0x6777bbbbddddef0c, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x8880444000001000, .force 61 41 (.force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))),
    (0x8000420020000, .force 41 61 (.force 2 3 (.force 42 63 (.force 62 22 (.force 59 8 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58)))))))))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10000004100010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10001004000010,
     True.intro⟩

public theorem win_200003_1000000000000090 : Winning 30 0x200003 0x1000000000000090 :=
  nodePacked 5 2 false
    [(0xcdddddddfddddd4c, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x2202220202022200, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20002000000000, .force 13 9 (.force 61 41 (.force 15 10 (.force 12 14 (.force 63 42 (.fork 29 45 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000000000000a0 : Winning 30 0x200003 0x10000000000000a0 :=
  nodePacked 4 2 false
    [(0x6777bbbbddddee4c, .force 63 42 (.force 12 8 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0x2001100, .force 2 3 (.force 41 61 (.force 38 55 (.force 42 63 (.force 62 22 (.force 46 34 (.force 14 30 (.force 26 50 (.fork 10 6 58))))))))),
    (0x800440420020000, .force 3 2 (.force 41 61 (.force 12 8 (.force 38 55 (.force 9 6 (.fork 25 51 57)))))),
    (0x80004000000000, .force 12 8 (.force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46))))))),
    (0x8000000000000, .force 3 2 (.force 12 8 (.force 6 9 (.force 38 55 (.force 63 42 (.force 23 43 (.fork 22 20 54))))))),
    (0x8000000000000000, .force 12 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000104 : Winning 30 0x200003 0x1000000000000104 :=
  nodePacked 25 3 false
    [(0xcdfddddddddddcd8, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x2202222200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000110 : Winning 30 0x200003 0x1000000000000110 :=
  nodePacked 37 2 false
    [(0x6bde7bdefbde70cc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x8401840104018e00, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000120 : Winning 30 0x200003 0x1000000000000120 :=
  nodePacked 51 2 false
    [(0x6777bbbbddddeecc, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8880444022001010, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000210 : Winning 30 0x200003 0x1000000000000210 :=
  nodePacked 48 2 false
    [(0x6bde7bde7bde7dcc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 3 2 (.force 33 18 (.fork 37 5 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000220 : Winning 30 0x200003 0x1000000000000220 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0xeff4fff0ffd0fdd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000410 : Winning 30 0x200003 0x1000000000000410 :=
  nodePacked 48 2 false
    [(0x6bde7bde7bde7bcc, .force 16 32 (.force 26 31 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000420 : Winning 30 0x200003 0x1000000000000420 :=
  nodePacked 51 2 false
    [(0x7f7fbbbddddeacc, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))),
    (0xe800044022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000480 : Winning 30 0x200003 0x1000000000000480 :=
  nodePacked 51 2 false
    [(0xf77bbbbfdddea6c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xe080444002001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 12 25 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000500 : Winning 30 0x200003 0x1000000000000500 :=
  nodePacked 9 2 false
    [(0xdb5fdddddddd8dc, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x4000002200002020, .force 41 61 (.force 63 42 (.force 25 57 (.force 29 17 (.force 12 46 (.fork 3 2 6)))))),
    (0x2002020022020000, .force 5 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x8248000000000000, .force 5 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000600 : Winning 30 0x200003 0x1000000000000600 :=
  nodePacked 25 2 false
    [(0x67f7bbbbdddde0ec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001010, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x20020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 55 59 (.fork 38 4 12))))))))]
    [8, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80000004800080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80008004000080,
     True.intro⟩

public theorem win_200003_1000000000000810 : Winning 30 0x200003 0x1000000000000810 :=
  nodePacked 37 2 false
    [(0x6bde7bdf7bde70cc, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x20000004000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x8401840080018700, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000820 : Winning 30 0x200003 0x1000000000000820 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))),
    (0xeff0fff1ffd0f7d0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000c00 : Winning 30 0x200003 0x1000000000000c00 :=
  nodePacked 9 2 false
    [(0xdb5fdddddddd1dc, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x4000002200002020, .force 63 42 (.force 41 61 (.force 25 57 (.force 29 17 (.force 12 46 (.fork 3 2 6)))))),
    (0x24a000002020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 13 5 (.force 61 41 (.force 29 45 (.fork 12 6 46))))))),
    (0x2000020020000000, .force 5 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x8000000000000000, .force 13 5 (.force 3 2 (.force 12 6 (.force 14 15 (.force 4 8 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000001010 : Winning 30 0x200003 0x1000000000001010 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0xeff4eff0efd0efe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b000000010000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d000000010000,
     True.intro⟩

public theorem win_200003_1000000000001020 : Winning 30 0x200003 0x1000000000001020 :=
  nodePacked 17 2 false
    [(0x1100010010d000c, .force 29 25 (.force 33 49 (.force 42 63 (.force 34 51 (.force 38 46 (.force 35 32 (.fork 41 44 61))))))),
    (0xeee4efe1eed0efd0, .force 51 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x3000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 19 28 35))))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 25 29 (.force 26 31 (.force 63 42 (.force 23 43 (.fork 22 20 30))))))))),
    (0x8000800000000, .force 33 49 (.force 41 61 (.force 37 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_4440010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_44400010,
     True.intro⟩

public theorem win_200003_1000000000002004 : Winning 30 0x200003 0x1000000000002004 :=
  nodePacked 48 3 false
    [(0xfde7bdefbde5bd8, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0x802100018020, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0x4000400, .force 32 16 (.force 61 41 (.force 42 63 (.force 37 47 (.force 53 5 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0x6020000000000000, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 42 58 63)))))]
    [63] (by decide +kernel)
    ⟨moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 61 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_700421_20040004808200)),
     True.intro⟩

public theorem win_200003_1000000000002010 : Winning 30 0x200003 0x1000000000002010 :=
  nodePacked 48 2 false
    [(0x6bde7bde7bde5fcc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 3 2 (.force 33 18 (.fork 37 5 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000002020 : Winning 30 0x200003 0x1000000000002020 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xeff4fff0ffd0dfd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000002400 : Winning 30 0x200003 0x1000000000002400 :=
  nodePacked 51 2 false
    [(0x6377fbbbd9ddcaec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8c80044026001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000004010 : Winning 30 0x200003 0x1000000000004010 :=
  nodePacked 37 2 false
    [(0xcdddddddfddd9dcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000004020 : Winning 30 0x200003 0x1000000000004020 :=
  nodePacked 51 2 false
    [(0x6777bbbbddddafcc, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8880444022001010, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000004080 : Winning 30 0x200003 0x1000000000004080 :=
  nodePacked 51 2 false
    [(0x6777bbbbddddaf6c, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8880444022001010, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 41 61 (.force 55 59 (.fork 38 4 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000004100 : Winning 30 0x200003 0x1000000000004100 :=
  nodePacked 15 2 false
    [(0x100010003adc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0xefffefffefdf0000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000004200 : Winning 30 0x200003 0x1000000000004200 :=
  nodePacked 48 2 false
    [(0x6bde7bde7bde3ddc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 3 2 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000004800 : Winning 30 0x200003 0x1000000000004800 :=
  nodePacked 51 2 false
    [(0x6777f3bbd5dda6ec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x88800c402a001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000006000 : Winning 30 0x200003 0x1000000000006000 :=
  nodePacked 15 2 false
    [(0xbdefbde7bde1bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x4420000000000420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0x2001002104010000, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8000000080000000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 41 45 61))))))))),
    (0x40000000000, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000008010 : Winning 30 0x200003 0x1000000000008010 :=
  nodePacked 5 2 false
    [(0xcdddddddbddd5dcc, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x2200020002002200, .force 63 42 (.force 53 37 (.force 48 58 (.force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0x20000, .force 53 37 (.force 9 13 (.force 41 61 (.force 25 57 (.force 3 2 (.force 12 6 (.force 51 38 (.force 19 35 (.force 63 42 (.force 23 43 (.fork 22 20 28))))))))))),
    (0x22002200000000, .force 9 13 (.force 41 61 (.force 3 2 (.force 12 6 (.force 63 42 (.force 29 46 (.fork 25 17 57)))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_100020004020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_20004020800,
     True.intro⟩

public theorem win_200003_1000000000008400 : Winning 30 0x200003 0x1000000000008400 :=
  nodePacked 25 2 false
    [(0x67f79bbb9ddd6aec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x20020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 55 59 (.fork 38 4 12))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_84004004000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80004004004000,
     True.intro⟩

end TicTacToe.Qubic
