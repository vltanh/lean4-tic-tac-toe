module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_1000040400000 : Winning 30 0x200003 0x1000040400000 :=
  nodePacked 26 2 false
    [(0x1080208001808c, .force 42 63 (.force 58 10 (.force 41 61 (.force 56 11 (.force 59 57 (.force 8 25 (.fork 40 24 43))))))),
    (0xeee79df3b9e7770, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x6100000000000800, .force 31 16 (.force 2 3 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.fork 38 50 55))))))))),
    (0x1000020000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.fork 29 17 46))))))))),
    (0x8000000000000000, .force 16 31 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.force 9 13 (.force 25 57 (.force 27 24 (.force 51 39 (.fork 17 29 34)))))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000002000005000,
     True.intro⟩

public theorem win_200003_1020000004000 : Winning 30 0x200003 0x1020000004000 :=
  nodePacked 12 2 false
    [(0x10000000400aeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0xfefefdfffbdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1020010000000 : Winning 30 0x200003 0x1020010000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 6 9 (.force 22 54 (.fork 23 20 43)))))))),
    (0xfffefdffefdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1020040000000 : Winning 30 0x200003 0x1020040000000 :=
  nodePacked 38 2 false
    [(0x7770b9bf9dddeeec, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x88a000022021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8004440000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1040000004000 : Winning 30 0x200003 0x1040000004000 :=
  nodePacked 25 2 false
    [(0xdddcf9dddddd9ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2220022020, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 9 57 (.fork 12 6 38))))))),
    (0x2222020000000200, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1040010000000 : Winning 30 0x200003 0x1040010000000 :=
  nodePacked 37 2 false
    [(0xdddcf0ddcddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 22 60 (.force 52 7 (.force 20 23 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x22020b0222020000, .force 3 2 (.force 5 53 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1040040000000 : Winning 30 0x200003 0x1040040000000 :=
  nodePacked 37 2 false
    [(0xdddcf0dd9ddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 22 60 (.force 52 7 (.force 20 23 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x22020b0222020000, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1080000004000 : Winning 30 0x200003 0x1080000004000 :=
  nodePacked 25 2 false
    [(0xdddcf5dddddd9ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1080010000000 : Winning 30 0x200003 0x1080010000000 :=
  nodePacked 25 2 false
    [(0x77f6b3bb0dddeeec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x88084044c0001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.fork 37 49 53))))),
    (0x40020020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1080040000000 : Winning 30 0x200003 0x1080040000000 :=
  nodePacked 25 2 false
    [(0x77f6b3bb0dddeeec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0xb0020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000002004 : Winning 30 0x200003 0x2000000002004 :=
  nodePacked 26 3 false
    [(0x7bfc7bde79de5bd8, .force 16 31 (.force 48 32 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8400840000008420, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x1000180010000, .force 42 63 (.force 58 10 (.force 41 61 (.force 40 43 (.force 56 11 (.force 8 24 (.fork 59 25 57)))))))]
    [25, 37] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_220040008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_1000220040000,
     True.intro⟩

public theorem win_200003_2000000004004 : Winning 30 0x200003 0x2000000004004 :=
  nodePacked 25 3 false
    [(0x7775fbbbddddaaa8, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x88004420021010, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))),
    (0x8800040000000100, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))]
    [6, 10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_70000000000200,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0000000000200,
     True.intro⟩

public theorem win_200003_2000000004008 : Winning 30 0x200003 0x2000000004008 :=
  nodePacked 25 2 false
    [(0x7775bbbbddddafe4, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x88400420021010, .force 41 61 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0x44000000000, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 28 30 (.force 27 24 (.fork 19 22 23))))))))))),
    (0x800000000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 12 38 (.force 8 4 (.force 60 54 (.force 40 20 (.fork 42 43 63))))))))),
    (0x8000000000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 12 38 (.force 8 4 (.force 60 54 (.force 40 20 (.fork 42 43 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008004 : Winning 30 0x200003 0x2000000008004 :=
  nodePacked 25 3 false
    [(0x77757bbb5ddd6ee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x8880844080001110, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x8000420020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000104000 : Winning 30 0x200003 0x2000000104000 :=
  nodePacked 12 2 false
    [(0x7f75bb9bfdcd8eec, .force 4 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x2110, .force 3 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x8088446402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000404000 : Winning 30 0x200003 0x2000000404000 :=
  nodePacked 25 2 false
    [(0x7775fbbbdd9daeec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8880000000000110, .force 17 29 (.force 51 34 (.force 41 61 (.force 3 2 (.force 35 19 (.fork 38 12 44)))))),
    (0x8004420021000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27))))))),
    (0x40000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010000004 : Winning 30 0x200003 0x2000010000004 :=
  nodePacked 25 3 false
    [(0x7775fbbbcdddeee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x88004420021010, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))),
    (0x8800040000000100, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010000008 : Winning 30 0x200003 0x2000010000008 :=
  nodePacked 12 2 false
    [(0x7775bbbfcdddeee4, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x888000002020110, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 15 14 (.fork 5 9 10)))))),
    (0x404020000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 43 40 (.force 59 25 (.force 11 27 (.force 10 9 (.fork 26 56 58)))))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.fork 15 10 14)))))))),
    (0x8000000000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 25 (.force 34 17 (.force 32 33 (.force 42 46 (.force 43 40 (.fork 47 37 39))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010100000 : Winning 30 0x200003 0x2000010100000 :=
  nodePacked 16 2 false
    [(0x7bdc7bde6bce7bdc, .force 48 32 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x8400840000000420, .force 48 32 (.force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.fork 26 15 31)))))),
    (0x84008000, .force 48 32 (.force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))),
    (0x1002100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63))))))),
    (0x20000000000000, .force 48 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010400000 : Winning 30 0x200003 0x2000010400000 :=
  nodePacked 25 2 false
    [(0x7775fbbb0d9deeec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x880044e0021010, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27))))))),
    (0x8800000000000100, .force 17 29 (.force 41 61 (.force 57 9 (.force 3 2 (.force 51 34 (.force 35 19 (.fork 38 12 44))))))),
    (0x40000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 38 12 (.force 35 44 (.fork 3 2 19))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000020000004 : Winning 30 0x200003 0x2000020000004 :=
  nodePacked 12 3 false
    [(0x7775bbbbddddeee8, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x80000000000110, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25)))))))),
    (0x8808440402020000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x4000000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 40 43 (.force 56 24 (.force 11 26 (.fork 9 10 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000040000004 : Winning 30 0x200003 0x2000040000004 :=
  nodePacked 25 3 false
    [(0x7775fbbb9dddeee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x88004420021010, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))),
    (0x8800040000000100, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000040000008 : Winning 30 0x200003 0x2000040000008 :=
  nodePacked 15 2 false
    [(0x7fdc7bde3bde7bd4, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x20, .force 61 41 (.force 63 42 (.force 31 47 (.force 16 26 (.force 32 48 (.force 60 62 (.force 40 20 (.force 44 36 (.force 12 28 (.force 4 8 (.force 14 13 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))))))))))),
    (0x400, .force 61 41 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 13 9 (.force 12 14 (.fork 29 45 46))))))))),
    (0x21802180010000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 61 41 (.force 63 42 (.fork 29 45 46))))))),
    (0x8000040004000000, .force 61 41 (.force 5 10 (.force 13 9 (.force 12 14 (.force 29 45 (.force 25 17 (.force 37 53 (.force 38 51 (.fork 4 8 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000040100000 : Winning 30 0x200003 0x2000040100000 :=
  nodePacked 15 2 false
    [(0x7bfcfbde39ce5bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8401042186010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000040400000 : Winning 30 0x200003 0x2000040400000 :=
  nodePacked 25 2 false
    [(0x7775bbbb0999efec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880400000000010, .force 17 29 (.force 51 34 (.force 41 61 (.force 3 2 (.force 35 19 (.fork 38 12 44)))))),
    (0x80044b0021000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27))))))),
    (0x40000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19)))))))]
    [18, 26] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7000000000200,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d000000000200,
     True.intro⟩

public theorem win_200003_2000080000004 : Winning 30 0x200003 0x2000080000004 :=
  nodePacked 25 3 false
    [(0x77757bbb5ddd6ee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x8880844000009110, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x8000420020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2020000004000 : Winning 30 0x200003 0x2020000004000 :=
  nodePacked 12 2 false
    [(0x7775f9bbddddaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0x8888044422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2020010000000 : Winning 30 0x200003 0x2020010000000 :=
  nodePacked 15 2 false
    [(0x7bdcf9de0bde7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x84210421e0010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2020040000000 : Winning 30 0x200003 0x2020040000000 :=
  nodePacked 15 2 false
    [(0x100000000003bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xfefdfdffbbdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2040000004000 : Winning 30 0x200003 0x2040000004000 :=
  nodePacked 25 2 false
    [(0x8020100810089004, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.force 22 23 (.force 28 19 (.fork 12 38 44))))))))),
    (0x4dd589b3cdd50ff0, .force 17 29 (.force 51 34 (.force 38 12 (.force 41 61 (.force 35 44 (.fork 3 2 19)))))),
    (0x200020022000, .force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57))))))),
    (0x8404400000000, .force 29 17 (.force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 28 19 (.force 16 24 (.fork 31 26 30)))))))),
    (0x3200020000000000, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2040010000000 : Winning 30 0x200003 0x2040010000000 :=
  nodePacked 12 2 false
    [(0x400000000040000c, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.fork 15 10 14)))))))),
    (0x110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0xaee0, .force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.force 3 2 (.fork 51 19 25)))))),
    (0xbffdfbffef9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2040040000000 : Winning 30 0x200003 0x2040040000000 :=
  nodePacked 12 2 false
    [(0x400000000040000c, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.fork 15 10 14)))))))),
    (0x110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0xaee0, .force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.force 3 2 (.fork 51 19 25)))))),
    (0xbffdfbffbf9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2080000004000 : Winning 30 0x200003 0x2080000004000 :=
  nodePacked 12 2 false
    [(0x80000000800aeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xf7fdf7fff7df0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2080010000000 : Winning 30 0x200003 0x2080010000000 :=
  nodePacked 12 2 false
    [(0x800aeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x800000000000110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xf7fdf7ffe7df4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2080040000000 : Winning 30 0x200003 0x2080040000000 :=
  nodePacked 12 2 false
    [(0x8008eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x800000000002110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xf7fdf7ffb7df4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2100000000004 : Winning 30 0x200003 0x2100000000004 :=
  nodePacked 25 3 false
    [(0x7775ebbbddddeee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x88004420021010, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))),
    (0x8800040000000100, .force 41 61 (.force 57 9 (.force 17 29 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2200000000004 : Winning 30 0x200003 0x2200000000004 :=
  nodePacked 12 3 false
    [(0x77750bbbfdddeee8, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x80104000000110, .force 61 41 (.force 63 42 (.force 46 29 (.force 62 60 (.force 14 30 (.force 15 13 (.force 5 10 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))))))),
    (0x8808c40402020000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2400000000004 : Winning 30 0x200003 0x2400000000004 :=
  nodePacked 26 3 false
    [(0x7bfc3bde79de5bd8, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x840084200200a420, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x1000180010000, .force 42 63 (.force 58 10 (.force 41 61 (.force 40 43 (.force 56 11 (.force 8 24 (.fork 59 25 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2800000000004 : Winning 30 0x200003 0x2800000000004 :=
  nodePacked 25 3 false
    [(0x77f13bbbddd9eee8, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xc404420061010, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))),
    (0x8800040000000100, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000004004 : Winning 30 0x200003 0x4000000004004 :=
  nodePacked 26 3 false
    [(0x7bfafbda7bda3b98, .force 16 31 (.force 48 32 (.force 15 37 (.force 42 63 (.fork 10 5 58))))),
    (0x1002180018020, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58))))))),
    (0x8400040000000000, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23)))))))]
    [6, 10, 18, 34] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_200070000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_2000e0000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_200060002000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_2000200060000000,
     True.intro⟩

public theorem win_200003_4000000004008 : Winning 30 0x200003 0x4000000004008 :=
  nodePacked 26 2 false
    [(0x7bfa7bde7bde3bd4, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x1802180018020, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58))))))),
    (0x400040000000400, .force 41 61 (.force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000008004 : Winning 30 0x200003 0x4000000008004 :=
  nodePacked 34 3 false
    [(0x7f733bbb7ddd6ee8, .force 51 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8080c44080001110, .force 17 51 (.force 49 33 (.force 25 29 (.force 41 61 (.force 13 37 (.fork 9 5 57)))))),
    (0x8000002020000, .force 41 61 (.force 42 63 (.force 38 46 (.force 35 44 (.force 32 33 (.force 43 40 (.fork 47 37 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000008008 : Winning 30 0x200003 0x4000000008008 :=
  nodePacked 25 2 false
    [(0xddd9fddddddd5554, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58)))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_200007000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000e000000000,
     True.intro⟩

public theorem win_200003_4000000104000 : Winning 30 0x200003 0x4000000104000 :=
  nodePacked 26 2 false
    [(0x7bdafbde7bce0fdc, .force 16 31 (.force 48 32 (.force 63 42 (.force 37 15 (.fork 53 5 58))))),
    (0x842004200000b020, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 41 61 (.fork 22 30 60)))))),
    (0x1000180010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000108000 : Winning 30 0x200003 0x4000000108000 :=
  nodePacked 51 2 false
    [(0x3002a040d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xfff0ffd1fbc07ff0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 41 61 (.force 63 42 (.force 55 59 (.force 38 4 (.force 35 44 (.fork 3 2 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000404000 : Winning 30 0x200003 0x4000000404000 :=
  nodePacked 26 2 false
    [(0x7beafbde7b9e3b5c, .force 16 31 (.force 48 32 (.force 15 37 (.force 42 63 (.fork 10 5 58))))),
    (0x8410000000000020, .force 16 31 (.force 3 2 (.force 41 61 (.force 11 56 (.force 48 32 (.fork 15 7 37)))))),
    (0x40000000480, .force 16 31 (.force 41 61 (.force 11 56 (.force 48 32 (.force 37 15 (.force 33 45 (.fork 3 2 18))))))),
    (0x8000, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 63))))))),
    (0x1000180010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 42 63 (.force 15 7 (.fork 10 5 58)))))),
    (0x2000000000, .force 42 63 (.force 41 61 (.force 11 56 (.force 3 2 (.force 10 58 (.fork 15 5 7))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000408000 : Winning 30 0x200003 0x4000000408000 :=
  nodePacked 25 2 false
    [(0xddd9fddddd9d5ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000004004000 : Winning 30 0x200003 0x4000004004000 :=
  nodePacked 38 2 false
    [(0x7f73bbbbf0ddaeec, .force 4 55 (.force 12 8 (.force 51 25 (.force 42 63 (.fork 34 17 46))))),
    (0x8840040b021110, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x8000040000000000, .force 41 61 (.force 4 55 (.force 12 8 (.force 44 35 (.force 60 28 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000010000004 : Winning 30 0x200003 0x4000010000004 :=
  nodePacked 34 3 false
    [(0x7f73bbbbed95eee8, .force 51 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8080444000481110, .force 17 51 (.force 49 33 (.force 25 29 (.force 41 61 (.force 13 37 (.fork 9 5 57)))))),
    (0x8000002020000, .force 41 61 (.force 42 63 (.force 43 40 (.force 38 46 (.force 35 44 (.force 32 33 (.fork 47 37 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000010000008 : Winning 30 0x200003 0x4000010000008 :=
  nodePacked 25 2 false
    [(0x7f73bbbbcdddeee4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000010100000 : Winning 30 0x200003 0x4000010100000 :=
  nodePacked 16 2 false
    [(0x7bdafbde0bce7fdc, .force 48 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8420042000008020, .force 48 32 (.force 3 2 (.force 18 33 (.force 17 19 (.force 41 61 (.force 26 31 (.fork 22 30 60))))))),
    (0x4000000, .force 32 48 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 34 35 (.fork 17 49 51))))))),
    (0xe0000000, .force 3 2 (.force 48 32 (.force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))),
    (0x1000100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000010400000 : Winning 30 0x200003 0x4000010400000 :=
  nodePacked 25 2 false
    [(0xcfd9ddddcd9dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.fork 37 49 53))))),
    (0x3022222200002228, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020000004 : Winning 30 0x200003 0x4000020000004 :=
  nodePacked 37 3 false
    [(0xdfd9ddd9ddd9ddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 47 32 (.force 43 40 (.force 35 39 (.fork 44 38 46))))))),
    (0x2002220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [18, 34] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_70000000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e0000000000100,
     True.intro⟩

public theorem win_200003_4000020000008 : Winning 30 0x200003 0x4000020000008 :=
  nodePacked 37 2 false
    [(0x7bda7bdf5bde7bd4, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8401840084018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020100000 : Winning 30 0x200003 0x4000020100000 :=
  nodePacked 37 2 false
    [(0xdfd9ddddddcddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020400000 : Winning 30 0x200003 0x4000020400000 :=
  nodePacked 37 2 false
    [(0xddd9dddddd9ddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000040000004 : Winning 30 0x200003 0x4000040000004 :=
  nodePacked 34 3 false
    [(0x3f73bbbbbdddaee8, .force 51 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xc080444000005110, .force 17 51 (.force 49 33 (.force 25 29 (.force 37 13 (.force 61 41 (.fork 53 5 57)))))),
    (0x8000002020000, .force 41 61 (.force 42 63 (.force 43 40 (.force 38 46 (.force 35 44 (.force 32 33 (.fork 47 37 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000040000008 : Winning 30 0x200003 0x4000040000008 :=
  nodePacked 25 2 false
    [(0xddd9fddd9dddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000040100000 : Winning 30 0x200003 0x4000040100000 :=
  nodePacked 25 2 false
    [(0xddd9fddd9dcddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000040400000 : Winning 30 0x200003 0x4000040400000 :=
  nodePacked 26 2 false
    [(0x4020000000008424, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 63))))))),
    (0x3fda7bde3b9e7bd8, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.fork 37 48 53))))),
    (0x802180010000, .force 42 63 (.force 3 2 (.force 10 58 (.force 15 5 (.force 41 61 (.fork 11 7 56)))))),
    (0x40000000000, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))))),
    (0x8001000000000000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.force 9 13 (.force 25 57 (.force 29 17 (.force 27 24 (.force 51 39 (.fork 12 6 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080000004 : Winning 30 0x200003 0x4000080000004 :=
  nodePacked 34 3 false
    [(0x7f733bbb7ddd6ee8, .force 51 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8080c44000009110, .force 17 51 (.force 49 33 (.force 25 29 (.force 37 13 (.force 61 41 (.fork 53 5 57)))))),
    (0x8000002020000, .force 41 61 (.force 42 63 (.force 43 40 (.force 38 46 (.force 35 44 (.force 32 33 (.fork 47 37 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080000008 : Winning 30 0x200003 0x4000080000008 :=
  nodePacked 25 2 false
    [(0x7f73bbbb5dddeee4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080100000 : Winning 30 0x200003 0x4000080100000 :=
  nodePacked 25 2 false
    [(0xddd9fddd5dcddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080400000 : Winning 30 0x200003 0x4000080400000 :=
  nodePacked 25 2 false
    [(0xc088444400001114, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.fork 37 49 53))))),
    (0x3f73bbbb5d9deee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
