module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_140000020000 : Winning 30 0x200003 0x140000020000 :=
  nodePacked 15 2 false
    [(0x4000000000007ad4, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 22 3 (.fork 20 23 40))))))),
    (0x400008, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x400000004000420, .force 3 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47))))))))),
    (0xbbffebfffb9d0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140010000000 : Winning 30 0x200003 0x140010000000 :=
  nodePacked 12 2 false
    [(0x40000c, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.force 13 5 (.force 14 15 (.force 17 29 (.fork 49 33 37))))))))),
    (0xa930, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x4000000000004640, .force 41 61 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 3 2 (.force 22 60 (.fork 23 20 43))))))))),
    (0xbfffebffef9f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140040000000 : Winning 30 0x200003 0x140040000000 :=
  nodePacked 12 2 false
    [(0x400000000040064c, .force 61 41 (.force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))),
    (0xa9b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0xbfffebffbf9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180000000010 : Winning 30 0x200003 0x180000000010 :=
  nodePacked 37 2 false
    [(0xdfddc5ddfdddddcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180000000020 : Winning 30 0x200003 0x180000000020 :=
  nodePacked 51 2 false
    [(0x3000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xfff4e7f1ffd0ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 41 61 (.force 19 35 (.force 22 60 (.force 25 28 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180000004000 : Winning 30 0x200003 0x180000004000 :=
  nodePacked 48 2 false
    [(0xe000e0006044c, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0xfff0e7f0ffd8bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180000010000 : Winning 30 0x200003 0x180000010000 :=
  nodePacked 25 2 false
    [(0xddfde5dddddcdddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180000020000 : Winning 30 0x200003 0x180000020000 :=
  nodePacked 15 2 false
    [(0x7fde60df7bdc7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8021872084010000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180010000000 : Winning 30 0x200003 0x180010000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0xffffe7ffefdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180040000000 : Winning 30 0x200003 0x180040000000 :=
  nodePacked 37 2 false
    [(0xdfddc5ddbddddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000000014 : Winning 30 0x200003 0x200000000014 :=
  nodePacked 37 3 false
    [(0xdddddddddddddf08, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000060, .force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.force 40 43 (.force 60 20 (.force 52 56 (.fork 22 3 7)))))))),
    (0x2202020222022080, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000000018 : Winning 30 0x200003 0x200000000018 :=
  nodePacked 48 2 false
    [(0x7bde5bde7bde7fc4, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x800180018020, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0x4000000, .force 32 16 (.force 41 61 (.force 42 63 (.force 43 40 (.force 47 37 (.force 35 39 (.force 34 33 (.fork 38 44 46)))))))),
    (0x420002000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 42 63 (.force 60 52 (.fork 40 20 43))))))),
    (0x8000040000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 24 28 (.force 25 27 (.force 9 57 (.force 13 5 (.fork 37 15 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000000024 : Winning 30 0x200003 0x200000000024 :=
  nodePacked 38 3 false
    [(0x7f779bbbfdddeec8, .force 4 55 (.force 12 8 (.force 51 25 (.force 42 63 (.fork 34 17 46))))),
    (0x80000000001110, .force 41 61 (.force 35 44 (.force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.fork 34 33 46))))))),
    (0x8008440402020000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000000028 : Winning 30 0x200003 0x200000000028 :=
  nodePacked 51 2 false
    [(0x7777dbbbddddee04, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x44220211d0, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x8880040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 61 41 (.force 26 15 (.fork 16 31 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000000104 : Winning 30 0x200003 0x200000000104 :=
  nodePacked 37 3 false
    [(0xddddddddddddded8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.force 40 43 (.force 60 20 (.force 52 56 (.fork 22 3 7)))))))),
    (0x2202020222022000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000010004 : Winning 30 0x200003 0x200000010004 :=
  nodePacked 25 3 false
    [(0xdddddddddddcdfd8, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000010008 : Winning 30 0x200003 0x200000010008 :=
  nodePacked 17 2 false
    [(0x77779bbbdddceee4, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x8888444400001110, .force 25 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x22000000, .force 61 41 (.force 51 34 (.force 63 42 (.force 60 62 (.force 57 54 (.fork 49 33 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000020004 : Winning 30 0x200003 0x200000020004 :=
  nodePacked 26 3 false
    [(0x7bdedbde7bdc7bd8, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x8420042000008420, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x1000180010000, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000020008 : Winning 30 0x200003 0x200000020008 :=
  nodePacked 48 2 false
    [(0x7bde5bde7bdc7fd4, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x800180018020, .force 61 41 (.force 63 42 (.force 60 62 (.force 52 56 (.force 53 58 (.force 54 55 (.fork 57 49 51))))))),
    (0x4000000, .force 32 16 (.force 41 61 (.force 42 63 (.force 43 40 (.force 47 37 (.force 35 39 (.force 34 33 (.fork 38 44 46)))))))),
    (0x420002000000000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 63))))))),
    (0x8000040000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 24 28 (.force 25 27 (.force 9 57 (.force 13 5 (.fork 37 15 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000100010 : Winning 30 0x200003 0x200000100010 :=
  nodePacked 37 2 false
    [(0x7fce5bcefbce7bcc, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8001840104018400, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b0800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_70800,
     True.intro⟩

public theorem win_200003_200000100020 : Winning 30 0x200003 0x200000100020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))),
    (0xfff0dff1ffc0ffd0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000110000 : Winning 30 0x200003 0x200000110000 :=
  nodePacked 25 2 false
    [(0xddfdddddccccdddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b4000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_74000,
     True.intro⟩

public theorem win_200003_200000120000 : Winning 30 0x200003 0x200000120000 :=
  nodePacked 15 2 false
    [(0x7fde5bdefbcc7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 48 26 (.fork 32 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8021842104010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000400010 : Winning 30 0x200003 0x200000400010 :=
  nodePacked 37 2 false
    [(0x7bde5bdf7b9e7bcc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8401840084018400, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000400020 : Winning 30 0x200003 0x200000400020 :=
  nodePacked 25 2 false
    [(0x7737dbbbdd9dee0c, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x88c00400000011d0, .force 17 29 (.force 61 41 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x8004400020000, .force 42 63 (.force 59 8 (.force 41 61 (.force 57 9 (.force 43 40 (.force 11 27 (.fork 56 26 58))))))),
    (0x20000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000410000 : Winning 30 0x200003 0x200000410000 :=
  nodePacked 25 2 false
    [(0xdddddddddd9cdddc, .force 41 61 (.force 9 57 (.force 17 29 (.force 13 5 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000420000 : Winning 30 0x200003 0x200000420000 :=
  nodePacked 15 2 false
    [(0x7bdedbde7b9c7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421002184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x40000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200002000004 : Winning 30 0x200003 0x200002000004 :=
  nodePacked 26 3 false
    [(0x7bfe5bde79de7bd8, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x8400842000008420, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x1000180010000, .force 41 61 (.force 11 56 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 15 7 (.fork 10 5 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200010000004 : Winning 30 0x200003 0x200010000004 :=
  nodePacked 25 3 false
    [(0x7777dbbbcdddeee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x8888044400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200010000008 : Winning 30 0x200003 0x200010000008 :=
  nodePacked 25 2 false
    [(0xddddddddcdddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200010100000 : Winning 30 0x200003 0x200010100000 :=
  nodePacked 16 2 false
    [(0x7bde5bde6bce7bdc, .force 63 42 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x8420842000008420, .force 48 32 (.force 3 2 (.force 33 18 (.force 41 61 (.force 26 31 (.force 56 11 (.fork 60 22 52))))))),
    (0x84000000, .force 48 32 (.force 3 2 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x1000100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200010400000 : Winning 30 0x200003 0x200010400000 :=
  nodePacked 25 2 false
    [(0x7737dbbbcd9deeac, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x88c8044400001150, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200020000004 : Winning 30 0x200003 0x200020000004 :=
  nodePacked 5 3 false
    [(0x5bde59dd5bde3b98, .force 61 41 (.force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0xc440, .force 13 9 (.force 37 53 (.force 41 61 (.force 42 63 (.force 40 43 (.force 49 25 (.force 33 17 (.force 60 20 (.force 3 22 (.force 48 18 (.fork 32 16 47))))))))))),
    (0xa400840080010000, .force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.force 15 10 (.fork 48 26 50))))))),
    (0x20204000000, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 42 63 (.force 8 59 (.fork 12 4 14))))))),
    (0x2000000000, .force 10 15 (.force 13 9 (.force 41 61 (.force 42 63 (.force 26 58 (.force 40 43 (.force 56 11 (.force 8 24 (.force 60 20 (.force 48 52 (.fork 16 31 32))))))))))),
    (0x1000000000000, .force 13 9 (.force 61 41 (.force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 53 (.force 25 49 (.force 27 24 (.force 51 39 (.fork 12 14 38))))))))))),
    (0x20000000000000, .force 13 9 (.force 61 41 (.force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 25 49 (.force 27 24 (.force 51 39 (.fork 12 14 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200040000004 : Winning 30 0x200003 0x200040000004 :=
  nodePacked 15 3 false
    [(0x7bfed9dc3bde7bd8, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.force 3 7 (.force 23 43 (.fork 22 20 60)))))))),
    (0x8401060304010000, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))),
    (0x2080000000, .force 5 10 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200040000008 : Winning 30 0x200003 0x200040000008 :=
  nodePacked 15 2 false
    [(0x7fde5bdd3bda7bd4, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x20, .force 61 41 (.force 63 42 (.force 31 47 (.force 16 26 (.force 32 48 (.force 60 62 (.force 40 20 (.force 44 36 (.force 12 28 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 29 17 46))))))))))))),
    (0x400, .force 61 41 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 53 5 (.force 49 57 (.force 25 13 (.fork 17 29 33))))))))),
    (0x8001840204050000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))),
    (0x20002080000000, .force 42 63 (.force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200040008000 : Winning 30 0x200003 0x200040008000 :=
  nodePacked 60 2 false
    [(0x40000c, .force 63 42 (.fork 61 41 62)),
    (0xcfffddffbf9f7ff0, .force 3 2 (.fork 41 22 61)),
    (0x2000020000000000, .force 3 2 (.force 20 40 (.force 23 22 (.fork 63 42 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200040100000 : Winning 30 0x200003 0x200040100000 :=
  nodePacked 15 2 false
    [(0x7fde5bdf3bce7bdc, .force 5 10 (.force 37 53 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8021842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200040400000 : Winning 30 0x200003 0x200040400000 :=
  nodePacked 15 2 false
    [(0x7bde5bdf3b9a7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 41 61 (.force 3 2 (.force 11 7 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421802080010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x40000000000, .force 41 61 (.force 5 10 (.force 13 9 (.force 37 53 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [18, 26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_200040440000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_200044400000,
     True.intro⟩

public theorem win_200003_200100000004 : Winning 30 0x200003 0x200100000004 :=
  nodePacked 38 3 false
    [(0x7f779bbafdddeee8, .force 4 55 (.force 12 8 (.force 51 25 (.force 42 63 (.fork 34 17 46))))),
    (0x80000000001110, .force 42 63 (.force 41 61 (.force 35 44 (.force 40 43 (.force 60 20 (.force 3 22 (.force 51 19 (.fork 34 17 46)))))))),
    (0x8008440002020000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x400000000, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200400000004 : Winning 30 0x200003 0x200400000004 :=
  nodePacked 37 3 false
    [(0xddd9ddd9ddd9dfd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.force 40 43 (.force 60 20 (.force 52 56 (.fork 22 3 7)))))))),
    (0x2202020222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b0000000000800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e0000000000800,
     True.intro⟩

public theorem win_200003_200400000008 : Winning 30 0x200003 0x200400000008 :=
  nodePacked 26 2 false
    [(0x7fde0b9a7bde7bd4, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.fork 37 48 53))))),
    (0x21d06180018020, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58))))))),
    (0x8000040000000400, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 24 28 (.force 25 27 (.force 9 57 (.force 13 5 (.fork 37 15 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200400100000 : Winning 30 0x200003 0x200400100000 :=
  nodePacked 25 2 false
    [(0xddddddd9ddcddddc, .force 41 61 (.force 9 57 (.force 17 29 (.force 13 5 (.fork 49 33 37))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200400400000 : Winning 30 0x200003 0x200400400000 :=
  nodePacked 25 2 false
    [(0xddddddd9dd9ddddc, .force 41 61 (.force 9 57 (.force 17 29 (.force 13 5 (.fork 49 33 37))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_202000000004 : Winning 30 0x200003 0x202000000004 :=
  nodePacked 12 3 false
    [(0x7f759999fdddcee8, .force 4 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x80000000002110, .force 63 42 (.force 41 61 (.force 29 46 (.force 25 17 (.force 9 57 (.force 3 6 (.force 23 43 (.fork 22 20 60)))))))),
    (0x800a440602020000, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x4000000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_e000000100,
     True.intro⟩

public theorem win_200003_220000000010 : Winning 30 0x200003 0x220000000010 :=
  nodePacked 37 2 false
    [(0x7bde59df7bde7bcc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 29 25 (.force 32 16 (.fork 34 35 51))))))))),
    (0x8401840084010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220000000020 : Winning 30 0x200003 0x220000000020 :=
  nodePacked 33 2 false
    [(0x10008000d000c, .force 42 63 (.force 17 49 (.force 25 29 (.force 8 59 (.force 51 34 (.fork 12 4 38)))))),
    (0xfff4ddf1ffd0ffd0, .force 17 49 (.force 3 2 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x2000000020000, .force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 37 (.force 11 7 (.force 8 9 (.force 25 59 (.force 24 27 (.fork 12 4 36)))))))))))),
    (0x8000400000000, .force 17 49 (.force 2 3 (.force 25 29 (.force 42 63 (.force 22 62 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220000000400 : Winning 30 0x200003 0x220000000400 :=
  nodePacked 37 2 false
    [(0x6bded0de3bde7bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x1420090044000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x1000180018000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x8000040000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220000004000 : Winning 30 0x200003 0x220000004000 :=
  nodePacked 37 2 false
    [(0x844c, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x2020000020003ab0, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xdfdfdddfdfdf0100, .force 3 2 (.force 5 53 (.force 9 13 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220000010000 : Winning 30 0x200003 0x220000010000 :=
  nodePacked 37 2 false
    [(0xddd5dd9bdddc00dc, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38))))))),
    (0x20000000000020, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 8 12 (.force 25 59 (.force 49 13 (.fork 17 29 33))))))))))),
    (0x220a004422020300, .force 5 53 (.force 2 3 (.force 10 15 (.force 6 14 (.force 7 4 (.force 22 52 (.fork 42 62 63))))))),
    (0xfc00, .force 42 63 (.force 2 3 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220000020000 : Winning 30 0x200003 0x220000020000 :=
  nodePacked 37 2 false
    [(0x7ede59defbdc73dc, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x20000000000420, .force 2 3 (.force 42 63 (.force 32 47 (.force 48 16 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0x8800, .force 5 53 (.force 13 9 (.force 25 49 (.force 2 3 (.force 42 63 (.force 8 59 (.force 22 62 (.force 7 52 (.fork 4 6 12))))))))),
    (0x8101840104010000, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220010000000 : Winning 30 0x200003 0x220010000000 :=
  nodePacked 37 2 false
    [(0x800c, .force 42 63 (.force 5 53 (.force 13 9 (.force 25 49 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38)))))))),
    (0x2020000020007f70, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xdfdfdddfcfdf0080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220040000000 : Winning 30 0x200003 0x220040000000 :=
  nodePacked 15 2 false
    [(0x7bde59dd3bde7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8421840084010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [33, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_220240000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_222040000000,
     True.intro⟩

public theorem win_200003_220400000000 : Winning 30 0x200003 0x220400000000 :=
  nodePacked 37 2 false
    [(0x7bde59db7bde7bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 2 3 (.force 42 63 (.force 32 47 (.force 48 16 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55)))))))),
    (0x8401840084010000, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_240000000010 : Winning 30 0x200003 0x240000000010 :=
  nodePacked 48 2 false
    [(0x400000000044000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 51 50 (.force 25 13 (.fork 17 29 33))))))))),
    (0xbff0dbf0ff98ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xe000d00030000, .force 41 61 (.force 3 2 (.force 18 33 (.force 22 60 (.force 23 20 (.force 63 43 (.force 53 58 (.force 37 5 (.fork 26 15 30))))))))),
    (0x200000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 51 50 (.force 25 13 (.fork 17 29 34)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_240000000020 : Winning 30 0x200003 0x240000000020 :=
  nodePacked 48 2 false
    [(0x400000020044000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 24 28 (.force 25 27 (.force 57 9 (.force 51 54 (.fork 17 29 34))))))))))),
    (0xbff0dbf0ff98ffd0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xe000d00030000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 53 58 (.force 26 30 (.force 15 37 (.force 47 31 (.fork 11 7 56)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_240000010000 : Winning 30 0x200003 0x240000010000 :=
  nodePacked 37 2 false
    [(0xddddd0dddddcdfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x22020b0222022000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_240000020000 : Winning 30 0x200003 0x240000020000 :=
  nodePacked 37 2 false
    [(0x400000000040000c, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.force 15 10 (.force 26 48 (.force 27 24 (.force 51 39 (.fork 12 14 38))))))))),
    (0x3310, .force 5 53 (.force 3 2 (.force 15 10 (.force 26 48 (.force 11 7 (.fork 41 56 61)))))),
    (0x20000000004460, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 7 52 (.force 63 43 (.force 15 11 (.force 31 47 (.fork 26 16 48))))))))),
    (0x400000004008880, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 41 57 61)))))))),
    (0xbbdfdbdffb9d0000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_240010000000 : Winning 30 0x200003 0x240010000000 :=
  nodePacked 37 2 false
    [(0xddddd0ddcddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x2000, .force 5 53 (.force 15 10 (.force 26 48 (.force 3 2 (.force 11 7 (.fork 41 56 61)))))),
    (0x22020b0222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_240040000000 : Winning 30 0x200003 0x240040000000 :=
  nodePacked 15 2 false
    [(0x400000000040008c, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))),
    (0x400000000001770, .force 3 2 (.force 41 61 (.force 11 7 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x2800, .force 3 2 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.fork 41 60 61))))))))),
    (0xbbffdbffbb9f4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x4000000, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 11 (.force 37 52 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_240400000000 : Winning 30 0x200003 0x240400000000 :=
  nodePacked 38 2 false
    [(0x504400000044020c, .force 4 55 (.force 61 41 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))),
    (0x8db309b3cd93cdf0, .force 41 61 (.force 35 44 (.force 3 2 (.force 51 19 (.force 25 12 (.force 57 9 (.fork 60 22 54))))))),
    (0x2001000, .force 55 4 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 39 (.force 52 37 (.fork 54 6 53)))))))),
    (0x2208d00830082000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))),
    (0x20000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 25 51 (.force 17 29 (.fork 49 13 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280000000010 : Winning 30 0x200003 0x280000000010 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0xfff0d7f0ffd8ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 15 37 (.fork 11 7 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280000000020 : Winning 30 0x200003 0x280000000020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xfff0d7f1ffd0ffd0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280000010000 : Winning 30 0x200003 0x280000010000 :=
  nodePacked 25 2 false
    [(0xddfdd5dddddcdddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280000020000 : Winning 30 0x200003 0x280000020000 :=
  nodePacked 15 2 false
    [(0x7fde50df7bdc7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8021872084010000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
