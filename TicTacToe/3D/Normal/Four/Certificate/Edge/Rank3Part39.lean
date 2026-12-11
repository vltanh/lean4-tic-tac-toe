module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_200100100000 : Winning 30 0x200003 0x200100100000 :=
  nodePacked 25 2 false
    [(0xdddddddcddcddddc, .force 41 61 (.force 9 57 (.force 17 29 (.force 13 5 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200100400000 : Winning 30 0x200003 0x200100400000 :=
  nodePacked 25 2 false
    [(0xdddddddcdd9ddddc, .force 41 61 (.force 9 57 (.force 17 29 (.force 13 5 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_202000100000 : Winning 30 0x200003 0x202000100000 :=
  nodePacked 33 2 false
    [(0x100090005200c, .force 42 63 (.force 61 41 (.force 17 49 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))),
    (0xfff4dfd0fdc8dff0, .force 17 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0xa000002020000, .force 3 2 (.force 48 18 (.force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.fork 60 22 52))))))),
    (0x400000000, .force 17 49 (.force 3 2 (.force 18 48 (.force 16 19 (.force 41 61 (.force 22 60 (.fork 26 30 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_208000000004 : Winning 30 0x200003 0x208000000004 :=
  nodePacked 25 3 false
    [(0xdddddd5ddddddfd8, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_208000000008 : Winning 30 0x200003 0x208000000008 :=
  nodePacked 51 2 false
    [(0x7777db3bddddeee4, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880040000001110, .force 41 61 (.force 17 34 (.force 49 33 (.force 25 29 (.force 13 37 (.fork 9 5 57)))))),
    (0x4422020000, .force 61 41 (.force 63 42 (.force 60 62 (.force 57 54 (.force 53 49 (.force 58 48 (.fork 59 55 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_208000100000 : Winning 30 0x200003 0x208000100000 :=
  nodePacked 25 2 false
    [(0xdddddd5dddcddfdc, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_208000400000 : Winning 30 0x200003 0x208000400000 :=
  nodePacked 25 2 false
    [(0xdddddd5ddd9ddddc, .force 41 61 (.force 9 57 (.force 17 29 (.force 13 5 (.fork 49 33 37))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_210000002000 : Winning 30 0x200003 0x210000002000 :=
  nodePacked 29 2 false
    [(0x7000000000d0000c, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xfffd0ffdf0fdff0, .force 41 61 (.force 3 2 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x80000e0000000000, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_210000800000 : Winning 30 0x200003 0x210000800000 :=
  nodePacked 15 2 false
    [(0x7bde5adefb5e7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_210020000000 : Winning 30 0x200003 0x210020000000 :=
  nodePacked 37 2 false
    [(0x5bde5adedbde5bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000002020, .force 61 41 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x401800104018400, .force 5 53 (.force 13 9 (.force 41 61 (.force 3 2 (.force 63 42 (.force 23 43 (.fork 22 20 60))))))),
    (0x8000040000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26)))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_80000d00,
     True.intro⟩

public theorem win_200003_220000000100 : Winning 30 0x200003 0x220000000100 :=
  nodePacked 37 2 false
    [(0x800c, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12)))))))),
    (0x2020000020003ef0, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xdfdfdddfdfdf4000, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220000002000 : Winning 30 0x200003 0x220000002000 :=
  nodePacked 37 2 false
    [(0x5bde59df5bde5bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420000004000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 42 63 (.force 5 53 (.force 2 3 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))),
    (0x8001840080010000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8b00,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8e00,
     True.intro⟩

public theorem win_200003_220000100000 : Winning 30 0x200003 0x220000100000 :=
  nodePacked 37 2 false
    [(0x800c, .force 63 42 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))))),
    (0x3020000060003f70, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xcfdfdddf9fcf4080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220000800000 : Winning 30 0x200003 0x220000800000 :=
  nodePacked 37 2 false
    [(0x800c, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x2020000020007f70, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xdfdfdddfdf5f0080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220002000000 : Winning 30 0x200003 0x220002000000 :=
  nodePacked 37 2 false
    [(0x79de59df79de79dc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 9 13 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))))),
    (0x8401840084010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d800,
     True.intro⟩

public theorem win_200003_220008000000 : Winning 30 0x200003 0x220008000000 :=
  nodePacked 37 2 false
    [(0x800c, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x2020000020007f70, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xdfdfdddfd7df0080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220020000000 : Winning 30 0x200003 0x220020000000 :=
  nodePacked 37 2 false
    [(0x5bde59df5bde5bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 2 3 (.force 42 63 (.force 8 59 (.force 22 62 (.force 7 52 (.fork 4 6 12))))))))),
    (0x8400840084010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))),
    (0x1000000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63)))))))]
    [13, 61] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8b00,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8d00,
     True.intro⟩

public theorem win_200003_220080000000 : Winning 30 0x200003 0x220080000000 :=
  nodePacked 37 2 false
    [(0x7ede59de7bde73dc, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x20000000000420, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 8 12 (.force 25 59 (.force 49 13 (.fork 17 29 33))))))))))),
    (0x8800, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x8101840104010000, .force 3 2 (.force 5 53 (.force 9 13 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220100000000 : Winning 30 0x200003 0x220100000000 :=
  nodePacked 37 2 false
    [(0x7bde59de7bde7bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 8 12 (.force 25 59 (.force 49 13 (.fork 17 29 33))))))))))),
    (0x8400, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x8401840084010000, .force 3 2 (.force 5 53 (.force 9 13 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_228000000000 : Winning 30 0x200003 0x228000000000 :=
  nodePacked 37 2 false
    [(0x800c, .force 42 63 (.force 5 53 (.force 13 9 (.force 25 49 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38)))))))),
    (0x2020000020007f70, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xdfdfdd5fdfdf0080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_240000000100 : Winning 30 0x200003 0x240000000100 :=
  nodePacked 17 2 false
    [(0xddfd59dcdddddcdc, .force 25 29 (.force 49 33 (.force 41 61 (.force 13 37 (.fork 9 5 57))))),
    (0x2200822120002220, .force 3 2 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))),
    (0x2000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 35 19 (.force 38 12 (.fork 41 44 61))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_200042100000000,
     True.intro⟩

public theorem win_200003_240000002000 : Winning 30 0x200003 0x240000002000 :=
  nodePacked 48 2 false
    [(0x40000008204c000c, .force 61 41 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))))),
    (0x9ff4dbf0df90dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000600020000, .force 16 32 (.force 3 2 (.force 26 31 (.force 37 15 (.force 53 5 (.force 63 58 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))))))]
    [16, 32, 61] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_50040000000002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_50040000000004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d0040000000000,
     True.intro⟩

public theorem win_200003_240000800000 : Winning 30 0x200003 0x240000800000 :=
  nodePacked 17 2 false
    [(0xd000d000d000c, .force 49 33 (.force 25 29 (.force 37 13 (.force 61 41 (.fork 53 5 57))))),
    (0xfff0dbf0ff50fff0, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x2000200000000, .force 3 2 (.force 51 34 (.force 35 19 (.force 25 29 (.force 38 12 (.fork 41 44 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_240002000000 : Winning 30 0x200003 0x240002000000 :=
  nodePacked 48 2 false
    [(0x400a000e000e0004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 57 49 (.force 63 58 (.force 60 62 (.force 52 56 (.fork 54 51 55)))))))))),
    (0xb7f4dbf0fd90fef0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 53 58 (.force 37 5 (.fork 26 15 30))))))))),
    (0x400000, .force 16 32 (.force 2 3 (.force 26 31 (.force 37 15 (.force 53 5 (.force 63 58 (.force 61 41 (.force 60 62 (.force 52 56 (.force 54 55 (.fork 57 49 51)))))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_40042100000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_40842000000000,
     True.intro⟩

public theorem win_200003_240020000000 : Winning 30 0x200003 0x240020000000 :=
  nodePacked 48 2 false
    [(0x40200c, .force 61 41 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 63 58 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))))),
    (0x9ff0dbf0df98dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x4000000e00060000, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 41 61 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))))),
    (0x100000000, .force 3 2 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.force 37 5 (.force 25 13 (.force 26 15 (.force 24 27 (.force 12 36 (.fork 51 38 50))))))))))),
    (0xe000000000000, .force 16 32 (.force 3 2 (.force 18 33 (.force 19 17 (.force 26 31 (.force 22 30 (.force 28 25 (.fork 20 23 24))))))))]
    [16, 61] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_60040000000002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0040000000000,
     True.intro⟩

public theorem win_200003_240080000000 : Winning 30 0x200003 0x240080000000 :=
  nodePacked 37 2 false
    [(0xddddd0dd5ddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x22020b0222022000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_240100000000 : Winning 30 0x200003 0x240100000000 :=
  nodePacked 37 2 false
    [(0xddddd0dcdddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 52 (.force 15 11 (.force 63 43 (.force 31 47 (.fork 26 16 48))))))))),
    (0x2000, .force 5 53 (.force 15 10 (.force 26 48 (.force 3 2 (.force 11 7 (.fork 41 56 61)))))),
    (0x22020b0222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_248000000000 : Winning 30 0x200003 0x248000000000 :=
  nodePacked 37 2 false
    [(0xddddd05ddddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))),
    (0x2000, .force 5 53 (.force 15 10 (.force 26 48 (.force 3 2 (.force 11 7 (.fork 41 56 61)))))),
    (0x22020b0222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280000000100 : Winning 30 0x200003 0x280000000100 :=
  nodePacked 15 2 false
    [(0x2000000020003adc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xdfffd7ffdfdf4000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280000002000 : Winning 30 0x200003 0x280000002000 :=
  nodePacked 25 2 false
    [(0x7f7700bfddddceec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x88004000000110, .force 29 17 (.force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.fork 63 42 46)))))),
    (0x8000000000001000, .force 17 29 (.force 61 41 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))),
    (0x20000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61)))))),
    (0x20000000, .force 61 41 (.force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))))),
    (0xd30000000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x40000000000, .force 29 17 (.force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280000800000 : Winning 30 0x200003 0x280000800000 :=
  nodePacked 15 2 false
    [(0x7bde50df7b5e7bdc, .force 63 42 (.force 5 10 (.force 37 53 (.force 26 48 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421872084010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280002000000 : Winning 30 0x200003 0x280002000000 :=
  nodePacked 15 2 false
    [(0x7bde53df79de7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280008000000 : Winning 30 0x200003 0x280008000000 :=
  nodePacked 11 2 false
    [(0xc, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))))),
    (0x7bde53df73de3310, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))),
    (0x842084200000c4e0, .force 3 2 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 60))))))),
    (0x1000084010000, .force 3 2 (.force 15 7 (.force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280020000000 : Winning 30 0x200003 0x280020000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xdff0d7f0dfd8dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100002000, .force 61 41 (.force 3 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 53 57 (.fork 63 42 58))))))),
    (0x10000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 5 37 (.force 41 61 (.force 13 9 (.force 22 60 (.force 26 30 (.force 15 10 (.fork 11 7 56)))))))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0400000000000,
     True.intro⟩

public theorem win_200003_280080000000 : Winning 30 0x200003 0x280080000000 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xfff0d7f17fd0fff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280100000000 : Winning 30 0x200003 0x280100000000 :=
  nodePacked 15 2 false
    [(0x7bde53de7bde7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_288000000000 : Winning 30 0x200003 0x288000000000 :=
  nodePacked 35 2 false
    [(0x400000000040000c, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))))),
    (0x8080004000000010, .force 3 2 (.force 51 19 (.force 17 34 (.force 49 33 (.force 50 48 (.force 25 29 (.force 37 13 (.force 61 41 (.fork 53 5 57))))))))),
    (0x1777c037f597f6e0, .force 63 42 (.force 3 2 (.force 51 19 (.force 55 59 (.force 38 4 (.fork 41 44 61)))))),
    (0x120000000100, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))),
    (0x80805000a080800, .force 3 2 (.force 41 61 (.force 22 60 (.force 38 44 (.force 4 55 (.force 12 8 (.fork 6 9 54))))))),
    (0x2000000000000000, .force 3 2 (.force 51 19 (.force 17 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000000108 : Winning 30 0x200003 0x400000000108 :=
  nodePacked 37 2 false
    [(0xcdddbddddd9dded4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x3202020222422000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000002008 : Winning 30 0x200003 0x400000002008 :=
  nodePacked 48 2 false
    [(0x7bdebb9a7bde5bd4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x2180018020, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0x400004004000400, .force 32 16 (.force 42 63 (.force 37 47 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0x20040400000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000008004 : Winning 30 0x200003 0x400000008004 :=
  nodePacked 25 3 false
    [(0xdddcbdddd9dd5dd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2223022204002220, .force 42 63 (.force 8 59 (.force 17 29 (.force 12 4 (.fork 51 34 38))))),
    (0x20000, .force 41 61 (.force 57 9 (.force 42 63 (.force 59 8 (.force 43 40 (.force 56 58 (.fork 11 26 27))))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000008008 : Winning 30 0x200003 0x400000008008 :=
  nodePacked 5 2 false
    [(0xdfdd9dddfddd4514, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x2000000040, .force 42 63 (.force 9 13 (.force 41 61 (.force 25 57 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34)))))))),
    (0x2023200, .force 63 42 (.force 53 37 (.force 48 58 (.force 32 16 (.force 61 41 (.force 60 62 (.force 52 56 (.force 54 55 (.fork 57 49 51))))))))),
    (0x220200000000, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59)))))))),
    (0x2000000000000, .force 9 13 (.force 41 61 (.force 25 57 (.force 53 37 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))))))),
    (0x2000000000000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63))))))))]
    [7, 11, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_400000008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_400000008808,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_20400000008008,
     True.intro⟩

public theorem win_200003_400000100100 : Winning 30 0x200003 0x400000100100 :=
  nodePacked 37 2 false
    [(0xddddbdddddcddedc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202020222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000102000 : Winning 30 0x200003 0x400000102000 :=
  nodePacked 48 2 false
    [(0x7bfe3bde5bce4bdc, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x84008420a4009420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000108000 : Winning 30 0x200003 0x400000108000 :=
  nodePacked 25 2 false
    [(0x7777bbbbddcd0fec, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x8888044400005010, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20022000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000400100 : Winning 30 0x200003 0x400000400100 :=
  nodePacked 37 2 false
    [(0xcdddbddddd9dded4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x3202020222022008, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000402000 : Winning 30 0x200003 0x400000402000 :=
  nodePacked 48 2 false
    [(0x7bde3bde7b9e0fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842080208000d020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 33 17 (.fork 3 2 18)))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 41 61 (.force 42 63 (.force 37 47 (.fork 33 18 45)))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000408000 : Winning 30 0x200003 0x400000408000 :=
  nodePacked 25 2 false
    [(0x77773bbb5d9d6eec, .force 42 63 (.force 8 59 (.force 17 29 (.force 12 4 (.fork 51 34 38))))),
    (0x8888044480001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x800020020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400002100000 : Winning 30 0x200003 0x400002100000 :=
  nodePacked 48 2 false
    [(0x7bde3bde79ce7fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400008000004 : Winning 30 0x200003 0x400008000004 :=
  nodePacked 37 3 false
    [(0xddddbdddd5dddfd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 40 43 (.force 44 36 (.force 35 38 (.fork 33 34 45))))))),
    (0x2202020222022000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400008000008 : Winning 30 0x200003 0x400008000008 :=
  nodePacked 37 2 false
    [(0xcdddbdddd59ddfd4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x3202020222422000, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400008100000 : Winning 30 0x200003 0x400008100000 :=
  nodePacked 25 2 false
    [(0x7777bbbbd5cdefec, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x8888044400001010, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400008400000 : Winning 30 0x200003 0x400008400000 :=
  nodePacked 37 2 false
    [(0xdddd9ddfd59ddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 3 2 (.fork 33 18 45)))))),
    (0x2202220022022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400020000008 : Winning 30 0x200003 0x400020000008 :=
  nodePacked 12 2 false
    [(0x5591ffd55f4044, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))),
    (0xeaa20000a80a6a0, .force 61 41 (.force 8 4 (.force 63 42 (.force 60 62 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32)))))))),
    (0x100, .force 61 41 (.force 63 42 (.force 60 62 (.force 40 20 (.force 44 28 (.force 32 36 (.force 16 48 (.force 31 26 (.force 15 47 (.force 13 14 (.force 30 45 (.fork 5 9 10)))))))))))),
    (0x7100020000000800, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.fork 37 13 47))))))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x8000080000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23)))))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000801002,
     True.intro⟩

public theorem win_200003_400020100000 : Winning 30 0x200003 0x400020100000 :=
  nodePacked 12 2 false
    [(0xc, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))),
    (0x110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 51 25 (.fork 35 19 44))))))),
    (0x1000100000aee0, .force 42 63 (.force 4 8 (.force 38 55 (.force 51 25 (.force 3 2 (.force 35 19 (.fork 41 44 61))))))),
    (0xffefbfefdfcf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400020400000 : Winning 30 0x200003 0x400020400000 :=
  nodePacked 12 2 false
    [(0x24c, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x4000000000a8a0, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 25 51 (.fork 41 57 61)))))),
    (0x4000000400, .force 41 61 (.force 42 63 (.force 8 4 (.force 25 59 (.force 3 2 (.fork 9 6 57)))))),
    (0xbfbfbbbfdf9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x4000040000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.fork 3 2 6))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400100000008 : Winning 30 0x200003 0x400100000008 :=
  nodePacked 5 2 false
    [(0xdfdd9ddcfdddcd94, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x2002220002023240, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20002200000000, .force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400100100000 : Winning 30 0x200003 0x400100100000 :=
  nodePacked 25 2 false
    [(0x77f7bbb0ddcdeeec, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x8808044e00001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400100400000 : Winning 30 0x200003 0x400100400000 :=
  nodePacked 25 2 false
    [(0x7777bbbadd9deeec, .force 42 63 (.force 8 59 (.force 17 29 (.force 12 4 (.fork 51 34 38))))),
    (0x8888044400001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_402000000008 : Winning 30 0x200003 0x402000000008 :=
  nodePacked 12 2 false
    [(0x7777b39bdd5deee4, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x800000422820000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))),
    (0x88004000000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 43 40 (.force 59 25 (.force 11 27 (.force 10 9 (.fork 26 56 58)))))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x8000080000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23)))))))))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_82000001002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_82000001004,
     True.intro⟩

public theorem win_200003_402000100000 : Winning 30 0x200003 0x402000100000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x10001000000110, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0xffefbfcfffcf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_402000400000 : Winning 30 0x200003 0x402000400000 :=
  nodePacked 25 2 false
    [(0x7767bb9bdd9dee6c, .force 42 63 (.force 8 59 (.force 17 29 (.force 12 4 (.fork 51 34 38))))),
    (0x88004400020010, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 42 59 63)))))),
    (0x1100, .force 17 29 (.force 63 42 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x8800000020000000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x40000000000, .force 17 29 (.force 61 41 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4001001000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4001000001001000,
     True.intro⟩

public theorem win_200003_408000000004 : Winning 30 0x200003 0x408000000004 :=
  nodePacked 37 3 false
    [(0xdfdd9d5fddddddd8, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x2002220022022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_408000000008 : Winning 30 0x200003 0x408000000008 :=
  nodePacked 37 2 false
    [(0x7bde3b5efbde7bd4, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x8401840104018400, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_408000100000 : Winning 30 0x200003 0x408000100000 :=
  nodePacked 37 2 false
    [(0xdfdd9d5fddcddddc, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220022022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
