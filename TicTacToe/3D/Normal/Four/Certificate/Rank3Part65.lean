module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_2000000400000800 : Winning 30 0x200003 0x2000000400000800 :=
  nodePacked 25 2 false
    [(0x5f77bbbbdddde6ec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080444000001110, .force 17 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))),
    (0x20020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 38 12 (.fork 55 4 59)))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 3 2 (.force 12 6 (.force 42 63 (.fork 8 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000400001000 : Winning 30 0x200003 0x2000000400001000 :=
  nodePacked 15 2 false
    [(0x5fde3b9a7bde6bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x20002000000420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8001c44184010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000400002000 : Winning 30 0x200003 0x2000000400002000 :=
  nodePacked 48 2 false
    [(0xfde5bdadbde5bdc, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0x1020802000008420, .force 3 2 (.force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.fork 16 31 32))))))),
    (0x100010000, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 53 58 (.force 37 5 (.fork 33 18 45)))))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 18 33 (.force 42 63 (.force 37 47 (.force 5 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))))))),
    (0x40000000000, .force 16 32 (.force 3 2 (.force 26 31 (.force 37 15 (.force 53 5 (.force 63 58 (.force 23 43 (.force 22 20 (.fork 18 30 33))))))))),
    (0x4000000000000000, .force 16 32 (.force 3 2 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58)))))),
    (0x8000000000000000, .force 16 32 (.force 2 3 (.force 26 31 (.force 15 37 (.force 10 5 (.force 14 6 (.force 38 50 (.force 4 55 (.force 12 8 (.force 24 36 (.fork 25 27 51)))))))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000000000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d0000000000400,
     True.intro⟩

public theorem win_200003_2000000400004000 : Winning 30 0x200003 0x2000000400004000 :=
  nodePacked 12 2 false
    [(0x5f77bbbbddddaeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 38 54 (.fork 25 17 51)))))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000400008000 : Winning 30 0x200003 0x2000000400008000 :=
  nodePacked 25 2 false
    [(0x5f77bb3bd5dd6eec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x88004000001010, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))))),
    (0x20020100, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 55 59 (.fork 38 4 12)))))))),
    (0x8000448008000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000401000000 : Winning 30 0x200003 0x2000000401000000 :=
  nodePacked 15 2 false
    [(0xbfefbda7ade7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xd401042184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000402000000 : Winning 30 0x200003 0x2000000402000000 :=
  nodePacked 15 2 false
    [(0x4000000043bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdffbfffbfddb4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000404000000 : Winning 30 0x200003 0x2000000404000000 :=
  nodePacked 25 2 false
    [(0x5b77bbbbd9ddeaec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x88000000001510, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))))),
    (0x400404020020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))),
    (0x8000040000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000408000000 : Winning 30 0x200003 0x2000000408000000 :=
  nodePacked 15 2 false
    [(0xbfefbda73de7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))),
    (0xd401042184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000410000000 : Winning 30 0x200003 0x2000000410000000 :=
  nodePacked 15 2 false
    [(0xbfefbda6bde7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xd401042184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000420000000 : Winning 30 0x200003 0x2000000420000000 :=
  nodePacked 48 2 false
    [(0x5bde9b9a5bde5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0x420002000008420, .force 3 2 (.force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.fork 16 31 32))))))),
    (0x180010000, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 53 58 (.force 37 5 (.fork 33 18 45)))))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 42 63 (.force 37 47 (.force 5 53 (.force 13 9 (.force 49 25 (.fork 33 17 18)))))))),
    (0x444000000000, .force 16 32 (.force 3 2 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.fork 33 17 18)))))))),
    (0x8000000000000000, .force 16 32 (.force 3 2 (.force 26 31 (.force 15 37 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000000000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000000000400,
     True.intro⟩

public theorem win_200003_2000000440000000 : Winning 30 0x200003 0x2000000440000000 :=
  nodePacked 15 2 false
    [(0xbfefbda3bde7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xd401042184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000480000000 : Winning 30 0x200003 0x2000000480000000 :=
  nodePacked 12 2 false
    [(0x5f77bbbb5dddeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 6 9 (.force 29 46 (.force 38 54 (.fork 25 17 51)))))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000800004000 : Winning 30 0x200003 0x2000000800004000 :=
  nodePacked 12 2 false
    [(0x5777bbb3fdddaeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 6 9 (.force 22 54 (.fork 23 20 43)))))))),
    (0x8888444402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000810000000 : Winning 30 0x200003 0x2000000810000000 :=
  nodePacked 12 2 false
    [(0x5777bbb7cdddeeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 6 9 (.force 22 54 (.fork 23 20 43)))))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000840000000 : Winning 30 0x200003 0x2000000840000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdffffff7bfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000001000004000 : Winning 30 0x200003 0x2000001000004000 :=
  nodePacked 51 2 false
    [(0x3000b000d044c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xdff4ffe0ffd0bbb0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000001010000000 : Winning 30 0x200003 0x2000001010000000 :=
  nodePacked 51 2 false
    [(0x227000a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xddd0ffe1efd0fff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 63 42 (.force 55 59 (.force 3 2 (.force 23 43 (.force 39 7 (.force 27 15 (.fork 19 31 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000001040000000 : Winning 30 0x200003 0x2000001040000000 :=
  nodePacked 15 2 false
    [(0x5fde7bce3bde7bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8021842184010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000002000004000 : Winning 30 0x200003 0x2000002000004000 :=
  nodePacked 51 2 false
    [(0x3000b000d044c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xdff4ffd0ffd0bbb0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 55 59 (.force 27 31 (.fork 39 7 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000002010000000 : Winning 30 0x200003 0x2000002010000000 :=
  nodePacked 51 2 false
    [(0xf77bb9bcdddeeec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xd080444022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 55 59 (.force 27 31 (.fork 39 7 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000002040000000 : Winning 30 0x200003 0x2000002040000000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xdff4ffd0bfd0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 55 59 (.force 27 31 (.fork 39 7 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000004000004000 : Winning 30 0x200003 0x2000004000004000 :=
  nodePacked 26 2 false
    [(0x5bde7b9e7bde0fdc, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842084200000b020, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))),
    (0x180010000, .force 3 2 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 41 56 (.force 40 43 (.fork 60 20 22)))))))),
    (0x1000000000000, .force 31 16 (.force 3 2 (.force 63 42 (.force 23 43 (.force 19 27 (.force 22 20 (.force 28 25 (.fork 30 18 29))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000004010000000 : Winning 30 0x200003 0x2000004010000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdfffffbfefdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000004040000000 : Winning 30 0x200003 0x2000004040000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdfffffbfbfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000008000004000 : Winning 30 0x200003 0x2000008000004000 :=
  nodePacked 51 2 false
    [(0x5777fb3bddddaeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000008010000000 : Winning 30 0x200003 0x2000008010000000 :=
  nodePacked 12 2 false
    [(0x5f77bb3bcdddeeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 23 43 (.force 22 20 (.fork 6 9 54)))))))),
    (0x8088444422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000008040000000 : Winning 30 0x200003 0x2000008040000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))),
    (0xdfffff7fbfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010000000010 : Winning 30 0x200003 0x2000010000000010 :=
  nodePacked 15 2 false
    [(0x59dc7adefbde7bcc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x623002104010420, .force 3 2 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x8000840000000000, .force 3 2 (.force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.fork 48 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010000000020 : Winning 30 0x200003 0x2000010000000020 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xdff4fef0ffd0ffd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 59 55 (.force 3 2 (.force 43 23 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010000000400 : Winning 30 0x200003 0x2000010000000400 :=
  nodePacked 48 2 false
    [(0xa000e000e404c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xdff4fef0ffd0bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010000004000 : Winning 30 0x200003 0x2000010000004000 :=
  nodePacked 51 2 false
    [(0x3000b000d044c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xdff4fef0ffd0bbb0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010010000000 : Winning 30 0x200003 0x2000010010000000 :=
  nodePacked 51 2 false
    [(0xf77babbcdddeeec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xd080444022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 63 42 (.force 59 55 (.force 3 2 (.force 43 23 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010040000000 : Winning 30 0x200003 0x2000010040000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xdffffeffbfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000020000000010 : Winning 30 0x200003 0x2000020000000010 :=
  nodePacked 26 2 false
    [(0x5bdef0de7bde7fcc, .force 16 31 (.force 48 32 (.force 63 42 (.force 37 15 (.fork 53 5 58))))),
    (0x84200c0000000020, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25)))))))),
    (0x12180018000, .force 2 3 (.force 42 63 (.force 10 58 (.force 14 6 (.force 38 50 (.force 46 34 (.fork 62 22 30))))))),
    (0x1000000000000, .force 31 16 (.force 3 2 (.force 63 42 (.force 15 47 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 23 20 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000020000000020 : Winning 30 0x200003 0x2000020000000020 :=
  nodePacked 51 2 false
    [(0xf77b9bbddddeecc, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xd080440022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x4400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000020000000400 : Winning 30 0x200003 0x2000020000000400 :=
  nodePacked 48 2 false
    [(0x5bde79de7bde7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000020000004000 : Winning 30 0x200003 0x2000020000004000 :=
  nodePacked 51 2 false
    [(0x5777f0bbddddaeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x88800d4022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000020010000000 : Winning 30 0x200003 0x2000020010000000 :=
  nodePacked 51 2 false
    [(0x227000a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xddd0fdf1efd0fff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000020040000000 : Winning 30 0x200003 0x2000020040000000 :=
  nodePacked 15 2 false
    [(0x59dc79df3bde7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8623842080010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000040000000010 : Winning 30 0x200003 0x2000040000000010 :=
  nodePacked 17 2 false
    [(0x2250000000d000c, .force 49 33 (.force 51 34 (.force 25 29 (.force 13 37 (.force 5 9 (.force 15 10 (.fork 12 14 38))))))),
    (0xddd0fbf0ffd0ffe0, .force 34 51 (.force 33 49 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x2000300000000, .force 3 2 (.force 51 34 (.force 35 19 (.force 25 29 (.force 38 12 (.force 41 44 (.force 57 9 (.fork 60 22 54)))))))),
    (0xc00000000, .force 33 49 (.force 3 2 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 41 45 (.force 56 11 (.fork 60 22 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000040000000020 : Winning 30 0x200003 0x2000040000000020 :=
  nodePacked 17 2 false
    [(0x200000000000004, .force 25 29 (.force 49 33 (.force 13 37 (.force 51 34 (.force 38 12 (.force 50 48 (.force 26 14 (.force 24 27 (.force 16 31 (.force 28 20 (.fork 19 18 22))))))))))),
    (0x8, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.force 54 52 (.force 6 22 (.force 57 60 (.force 41 9 (.force 44 35 (.force 36 40 (.fork 37 13 39)))))))))))))))),
    (0x9dd4fbf0ff98ffd0, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x23000200010000, .force 3 2 (.force 51 34 (.force 35 19 (.force 25 29 (.force 38 12 (.force 4 55 (.force 41 44 (.force 57 9 (.fork 60 22 54))))))))),
    (0x40000, .force 3 2 (.force 49 33 (.force 51 34 (.force 50 48 (.force 35 19 (.force 25 29 (.force 38 12 (.force 4 55 (.force 41 44 (.force 57 9 (.fork 60 22 54))))))))))),
    (0x4000000000400000, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0xd00000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 41 45 (.force 56 11 (.fork 60 22 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000040000000400 : Winning 30 0x200003 0x2000040000000400 :=
  nodePacked 17 2 false
    [(0x4, .force 49 33 (.force 51 34 (.force 50 48 (.force 25 29 (.force 38 12 (.force 4 55 (.force 13 37 (.force 5 9 (.force 6 7 (.force 22 54 (.force 19 28 (.force 18 16 (.fork 26 14 30))))))))))))),
    (0x8, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 38 12 (.force 4 55 (.force 13 37 (.force 5 9 (.force 6 7 (.force 22 54 (.force 19 28 (.fork 16 18 32)))))))))))),
    (0xd9d0fbf0fbd0fbf0, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x23000200010000, .force 3 2 (.force 51 34 (.force 35 19 (.force 25 29 (.force 38 12 (.force 4 55 (.force 41 44 (.force 57 9 (.fork 60 22 54))))))))),
    (0x200000000040000, .force 3 2 (.force 49 33 (.force 51 34 (.force 50 48 (.force 35 19 (.force 25 29 (.force 13 37 (.force 9 5 (.fork 12 6 38))))))))),
    (0x4000000080000, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0xd00000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 41 45 (.force 56 11 (.fork 60 22 52)))))))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_2000044400000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_2000440400000000,
     True.intro⟩

public theorem win_200003_2000040000004000 : Winning 30 0x200003 0x2000040000004000 :=
  nodePacked 17 2 false
    [(0x20400000004000c, .force 49 33 (.force 51 34 (.force 25 29 (.force 38 12 (.force 4 55 (.force 13 37 (.force 5 9 (.force 6 7 (.force 22 54 (.force 19 28 (.force 23 20 (.force 15 10 (.fork 27 31 39))))))))))))),
    (0xddd0fbf0ffd0bff0, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x23000300010000, .force 3 2 (.force 51 34 (.force 35 19 (.force 25 29 (.force 38 12 (.force 41 44 (.force 57 9 (.fork 60 22 54)))))))),
    (0x8000000080000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 41 45 (.force 56 11 (.fork 60 22 52))))))))),
    (0xc00000000, .force 3 2 (.force 33 49 (.force 25 29 (.force 18 48 (.force 19 16 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000040010000000 : Winning 30 0x200003 0x2000040010000000 :=
  nodePacked 17 2 false
    [(0x422100000045000c, .force 49 33 (.force 51 34 (.force 25 29 (.force 13 37 (.force 5 9 (.force 15 10 (.fork 12 14 38))))))),
    (0x9dd4fbf0ef98fff0, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x2000300000000, .force 3 2 (.force 51 34 (.force 35 19 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 23 43 (.force 7 39 (.force 22 20 (.fork 41 44 60))))))))))),
    (0xc00000000, .force 3 2 (.force 49 33 (.force 25 29 (.force 13 37 (.force 9 5 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))))),
    (0x8000000000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 41 45 (.force 56 11 (.fork 60 22 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000040040000000 : Winning 30 0x200003 0x2000040040000000 :=
  nodePacked 5 2 false
    [(0x10002000200050dc, .force 13 9 (.force 15 10 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50))))))),
    (0xd00, .force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))),
    (0x2200, .force 3 2 (.force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.fork 7 11 52))))))))),
    (0x8000, .force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))))),
    (0xcfffdbff9fdf0000, .force 10 15 (.force 9 13 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000080000000010 : Winning 30 0x200003 0x2000080000000010 :=
  nodePacked 48 2 false
    [(0x5bdef0de7bde7fcc, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8420072084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000080000000020 : Winning 30 0x200003 0x2000080000000020 :=
  nodePacked 51 2 false
    [(0x3808b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xdff47770ffd0ffd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 55 59 (.force 38 4 (.force 41 44 (.force 22 60 (.force 6 54 (.fork 12 9 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000080000000400 : Winning 30 0x200003 0x2000080000000400 :=
  nodePacked 48 2 false
    [(0x5bde73de7bde7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420042084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000080000004000 : Winning 30 0x200003 0x2000080000004000 :=
  nodePacked 48 2 false
    [(0x5bde73de7bde0fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842004208400b020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000080010000000 : Winning 30 0x200003 0x2000080010000000 :=
  nodePacked 48 2 false
    [(0x5bdef0de6bde7bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0x8420072084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000080040000000 : Winning 30 0x200003 0x2000080040000000 :=
  nodePacked 12 2 false
    [(0x5777b3bbbdddeeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x8888444402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100000000010 : Winning 30 0x200003 0x2000100000000010 :=
  nodePacked 15 2 false
    [(0x5ddc6bdf7bde7bcc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x223002004010420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8000840080000000, .force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100000000020 : Winning 30 0x200003 0x2000100000000020 :=
  nodePacked 51 2 false
    [(0x227000a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xddd0eff1ffd0ffd0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100000000400 : Winning 30 0x200003 0x2000100000000400 :=
  nodePacked 48 2 false
    [(0x5bdeeace7bde7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8420053084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 18 33 (.force 53 58 (.force 26 30 (.fork 37 5 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100000004000 : Winning 30 0x200003 0x2000100000004000 :=
  nodePacked 51 2 false
    [(0x5777ebbbddddaeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100000010000 : Winning 30 0x200003 0x2000100000010000 :=
  nodePacked 12 2 false
    [(0x5f77abbfdddceeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 3 2 (.force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 9 6 57)))))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100000020000 : Winning 30 0x200003 0x2000100000020000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 63 42 (.force 47 31 (.force 3 2 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xdfffefffffdd4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100010000000 : Winning 30 0x200003 0x2000100010000000 :=
  nodePacked 12 2 false
    [(0x5f77abbfcdddeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 23 43 (.force 22 20 (.fork 6 9 54)))))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100040000000 : Winning 30 0x200003 0x2000100040000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdfffefffbfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100400000000 : Winning 30 0x200003 0x2000100400000000 :=
  nodePacked 15 2 false
    [(0xbfeebda7bde7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xd401042184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000200000000010 : Winning 30 0x200003 0x2000200000000010 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0xdff4dff0dfd0dfe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 23 43 (.force 18 33 (.fork 22 20 30))))))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d0000000010000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000000010000,
     True.intro⟩

public theorem win_200003_2000200000000020 : Winning 30 0x200003 0x2000200000000020 :=
  nodePacked 29 2 false
    [(0x5f770bbfddddeecc, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080d44000001110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000200000000400 : Winning 30 0x200003 0x2000200000000400 :=
  nodePacked 29 2 false
    [(0x5b770bbfd9ddeaec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8480d44004001110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
