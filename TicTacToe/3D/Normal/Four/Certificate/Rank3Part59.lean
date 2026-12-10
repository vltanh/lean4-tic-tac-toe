module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_100000000000c000 : Winning 30 0x200003 0x100000000000c000 :=
  nodePacked 12 2 false
    [(0x67779bbbbddd2eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888000000000110, .force 3 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x8000440402020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))),
    (0x4000000000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.force 41 61 (.force 25 57 (.force 17 29 (.force 49 33 (.fork 13 5 37)))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000008008800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8008000008800,
     True.intro⟩

public theorem win_200003_1000000000010010 : Winning 30 0x200003 0x1000000000010010 :=
  nodePacked 5 2 false
    [(0xcfdddddfdd9cddc4, .force 37 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20400008, .force 37 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x2022222002022200, .force 63 42 (.force 3 2 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000010020 : Winning 30 0x200003 0x1000000000010020 :=
  nodePacked 17 2 false
    [(0x6777bbbbdddcefcc, .force 25 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x880000022001010, .force 49 33 (.force 61 41 (.force 51 34 (.force 48 50 (.force 63 42 (.fork 53 57 58)))))),
    (0x440400000000, .force 3 2 (.force 25 29 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))),
    (0x8004000000000, .force 29 25 (.force 33 49 (.force 41 61 (.force 37 45 (.force 3 2 (.force 48 18 (.force 15 26 (.force 7 11 (.force 63 42 (.force 23 43 (.fork 22 20 52))))))))))),
    (0x8000000000000000, .force 25 29 (.force 49 33 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000010040 : Winning 30 0x200003 0x1000000000010040 :=
  nodePacked 25 2 false
    [(0x6777bbbbdddcefac, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x8888444400001010, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 42 59 63)))))),
    (0x20000000, .force 63 42 (.force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000010080 : Winning 30 0x200003 0x1000000000010080 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xefffffffffde0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000010100 : Winning 30 0x200003 0x1000000000010100 :=
  nodePacked 25 2 false
    [(0xcdfddddddddcdcdc, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 51 38 (.force 19 35 (.force 22 28 (.force 63 42 (.fork 23 20 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000010200 : Winning 30 0x200003 0x1000000000010200 :=
  nodePacked 51 2 false
    [(0x6777fbbbdddcecec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044000001110, .force 17 34 (.force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))),
    (0x422020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000010400 : Winning 30 0x200003 0x1000000000010400 :=
  nodePacked 25 2 false
    [(0x67f7bbbbdddceaec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 3 2 (.force 12 6 (.force 14 15 (.force 4 8 (.fork 38 51 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000010800 : Winning 30 0x200003 0x1000000000010800 :=
  nodePacked 25 2 false
    [(0xcdfddddddddcd5dc, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000012000 : Winning 30 0x200003 0x1000000000012000 :=
  nodePacked 51 2 false
    [(0x6777bbbbdddcceec, .force 17 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x880440000000110, .force 17 34 (.force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.fork 25 12 29)))))),
    (0x400021000, .force 3 2 (.force 41 61 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 35 19 44)))))),
    (0x4022000000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59))))))),
    (0x8000000000000000, .force 3 2 (.force 17 34 (.force 19 35 (.force 25 29 (.force 12 38 (.force 9 6 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000014000 : Winning 30 0x200003 0x1000000000014000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xefffffffffde0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000020020 : Winning 30 0x200003 0x1000000000020020 :=
  nodePacked 26 2 false
    [(0x4, .force 16 31 (.force 61 41 (.force 48 32 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.force 37 15 (.force 25 13 (.force 24 27 (.fork 12 36 38))))))))))),
    (0xffe5ddc3bd87fd0, .force 16 31 (.force 3 2 (.force 48 32 (.force 37 15 (.force 41 61 (.fork 33 18 45)))))),
    (0x802180018000, .force 2 3 (.force 42 63 (.force 10 58 (.force 14 6 (.force 38 50 (.force 46 34 (.fork 62 22 30))))))),
    (0xc000200240040000, .force 16 31 (.force 3 2 (.force 48 32 (.force 15 37 (.force 11 7 (.fork 41 56 61)))))),
    (0x2000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 23 20 (.fork 63 42 43))))))),
    (0x1000000000000, .force 31 16 (.force 3 2 (.force 63 42 (.force 15 47 (.force 41 61 (.fork 11 7 56))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_4002010002,
     True.intro⟩

public theorem win_200003_1000000000020040 : Winning 30 0x200003 0x1000000000020040 :=
  nodePacked 15 2 false
    [(0xbfefbde7bdc7b0c, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x4400000000000430, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0x8000040080000080, .force 2 3 (.force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55)))))))),
    (0x2001002104010000, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000020080 : Winning 30 0x200003 0x1000000000020080 :=
  nodePacked 15 2 false
    [(0x6bde7bdf7bdc7b5c, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37)))))))),
    (0x21802080010000, .force 2 3 (.force 5 10 (.force 13 9 (.force 12 14 (.force 63 42 (.force 29 46 (.fork 61 41 45))))))),
    (0x8400040004000000, .force 2 3 (.force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000020100 : Winning 30 0x200003 0x1000000000020100 :=
  nodePacked 15 2 false
    [(0x7adc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xefffffffffdd0000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000020200 : Winning 30 0x200003 0x1000000000020200 :=
  nodePacked 48 2 false
    [(0x6bde7bde7bdc7ddc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x420040000000020, .force 16 32 (.force 3 2 (.force 33 18 (.force 41 61 (.force 26 31 (.fork 37 15 45)))))),
    (0x800180018000, .force 3 2 (.force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45)))))),
    (0x4000000, .force 41 61 (.force 3 2 (.force 63 42 (.force 33 18 (.force 37 45 (.fork 53 5 58)))))),
    (0x2000000000, .force 16 32 (.force 3 2 (.force 18 33 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43))))))),
    (0x8000000000000000, .force 16 32 (.force 3 2 (.force 33 18 (.force 26 31 (.force 15 37 (.force 11 7 (.fork 41 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000020400 : Winning 30 0x200003 0x1000000000020400 :=
  nodePacked 37 2 false
    [(0x6bdedbde3bdc7bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x420040000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x200040018000, .force 5 53 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))),
    (0x184000000, .force 53 5 (.force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.fork 63 42 58)))))),
    (0x1000000000000, .force 5 53 (.force 9 13 (.force 41 61 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 12 (.fork 7 4 52))))))))),
    (0x8000000000000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 15 11 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000020800 : Winning 30 0x200003 0x1000000000020800 :=
  nodePacked 15 2 false
    [(0xbfefbde7bdc73dc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000000000000420, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37)))))))),
    (0x400040180010000, .force 3 2 (.force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 48 18 26)))))),
    (0x1002004000000, .force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 38 55 (.force 42 63 (.force 46 34 (.fork 62 22 30))))))))),
    (0xc000000000000000, .force 3 2 (.force 5 10 (.force 9 13 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000021000 : Winning 30 0x200003 0x1000000000021000 :=
  nodePacked 37 2 false
    [(0x6bde6bdf6bdc6bdc, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x420840000000420, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x80018000, .force 53 5 (.force 41 61 (.force 3 2 (.force 63 42 (.force 48 58 (.fork 33 18 45)))))),
    (0x4000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.fork 63 42 43))))))),
    (0x1000000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.fork 22 20 52))))))),
    (0x8000000000000000, .force 5 53 (.force 13 9 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_7000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e000010,
     True.intro⟩

public theorem win_200003_1000000000022000 : Winning 30 0x200003 0x1000000000022000 :=
  nodePacked 15 2 false
    [(0x6bde7bdf7bdc5bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421002004010420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8000840080000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000024000 : Winning 30 0x200003 0x1000000000024000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0xefffffffffdd0000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000028000 : Winning 30 0x200003 0x1000000000028000 :=
  nodePacked 37 2 false
    [(0x4, .force 5 53 (.force 13 9 (.force 61 41 (.force 45 29 (.force 25 49 (.force 42 63 (.force 8 59 (.force 12 4 (.force 47 32 (.force 46 44 (.fork 38 34 51))))))))))),
    (0x1f0000000107270, .force 2 3 (.force 42 63 (.force 47 32 (.force 62 22 (.force 41 61 (.force 43 40 (.force 35 39 (.force 45 33 (.fork 44 38 46))))))))),
    (0x10d1000c00080, .force 5 53 (.force 9 13 (.force 41 61 (.force 45 33 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.fork 25 51 57))))))))),
    (0x2e0ed0cfbf0d0d00, .force 63 42 (.force 5 53 (.force 9 13 (.force 3 2 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 6 4 12)))))))),
    (0x20000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 3 2 (.force 42 63 (.force 8 59 (.force 4 12 (.force 7 6 (.force 52 22 (.force 36 20 (.fork 38 39 55))))))))))),
    (0xc000000000000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61)))))))))]
    [3, 30, 45] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_22004000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_100020004000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20004000810,
     True.intro⟩

public theorem win_200003_1000000000040400 : Winning 30 0x200003 0x1000000000040400 :=
  nodePacked 25 2 false
    [(0x880c444400001114, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x67f3bbbbddd9eae8, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 3 2 (.force 12 6 (.force 14 15 (.force 4 8 (.fork 38 51 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000044000 : Winning 30 0x200003 0x1000000000044000 :=
  nodePacked 12 2 false
    [(0x6d37bbbfddd9aeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 3 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x82c8444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000080400 : Winning 30 0x200003 0x1000000000080400 :=
  nodePacked 48 2 false
    [(0xe000e0006404c, .force 16 32 (.force 26 31 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0xeff0fff0ffd0bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000084000 : Winning 30 0x200003 0x1000000000084000 :=
  nodePacked 48 2 false
    [(0x6bde7bde73563fdc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x842084208c808020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000100020 : Winning 30 0x200003 0x1000000000100020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0xeff0fff1ffc0ffd0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000800010 : Winning 30 0x200003 0x1000000000800010 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xeff4fff0ff50ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 3 2 (.force 33 18 (.fork 37 5 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000800020 : Winning 30 0x200003 0x1000000000800020 :=
  nodePacked 51 2 false
    [(0x6777bbbbdd5defcc, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8880444022001010, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 41 61 (.force 3 2 (.force 63 42 (.force 35 19 (.force 38 44 (.fork 55 4 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000804000 : Winning 30 0x200003 0x1000000000804000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xefffffffff5f0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000001000010 : Winning 30 0x200003 0x1000000001000010 :=
  nodePacked 48 2 false
    [(0x6bde7bde7ade7fcc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 63 42 (.force 53 58 (.fork 37 5 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000001000020 : Winning 30 0x200003 0x1000000001000020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0xeff0fff1fed0ffd0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000001004000 : Winning 30 0x200003 0x1000000001004000 :=
  nodePacked 48 2 false
    [(0x6bde7bde7ade3fdc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 3 2 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000001010000 : Winning 30 0x200003 0x1000000001010000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 3 2 (.force 9 6 (.fork 25 17 57)))))),
    (0xefffffffeece4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000070000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000000d0000,
     True.intro⟩

public theorem win_200003_1000000001020000 : Winning 30 0x200003 0x1000000001020000 :=
  nodePacked 15 2 false
    [(0x6bde7bdf7adc7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 31 47 (.force 41 61 (.fork 26 16 56)))))),
    (0x8421842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000002000004 : Winning 30 0x200003 0x1000000002000004 :=
  nodePacked 37 3 false
    [(0x6ace7bdf79de3b98, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x510000084014460, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 42 47 63)))))),
    (0x840000000000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 15 26 (.fork 5 10 53))))))))),
    (0x1000000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 45 33 (.force 15 10 (.force 63 42 (.force 47 31 (.force 46 44 (.fork 12 14 29)))))))))]
    [15, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20020004001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20000004001004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20040004001000,
     True.intro⟩

public theorem win_200003_1000000002000010 : Winning 30 0x200003 0x1000000002000010 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0xeff4fff0fdd0ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000002000020 : Winning 30 0x200003 0x1000000002000020 :=
  nodePacked 26 2 false
    [(0xc, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.force 41 61 (.force 33 45 (.force 17 49 (.force 51 34 (.force 27 39 (.force 59 55 (.fork 11 43 56))))))))))),
    (0xffaddd879da7fd0, .force 16 31 (.force 3 2 (.force 48 32 (.force 33 18 (.force 41 61 (.fork 37 15 45)))))),
    (0x2180018000, .force 2 3 (.force 42 63 (.force 10 58 (.force 14 6 (.force 38 50 (.force 46 34 (.fork 62 22 30))))))),
    (0xc004200600040000, .force 16 31 (.force 3 2 (.force 48 32 (.force 15 37 (.force 11 7 (.fork 41 56 61)))))),
    (0x2000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 23 20 (.fork 63 42 43))))))),
    (0x1000000000000, .force 31 16 (.force 3 2 (.force 63 42 (.force 15 47 (.force 41 61 (.fork 11 7 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000002000400 : Winning 30 0x200003 0x1000000002000400 :=
  nodePacked 48 2 false
    [(0xa000e000e404c, .force 16 32 (.force 26 31 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0xeff4fff0fdd0bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000002004000 : Winning 30 0x200003 0x1000000002004000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0xeffffffffddf0000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000002010000 : Winning 30 0x200003 0x1000000002010000 :=
  nodePacked 5 2 false
    [(0xdc, .force 37 53 (.force 9 13 (.force 41 61 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))),
    (0x3300, .force 37 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 15 10 (.force 11 7 (.fork 26 48 56))))))),
    (0xcc00, .force 37 53 (.force 61 41 (.force 42 63 (.force 2 3 (.force 22 62 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))))),
    (0xeffffffffdde0000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000002020000 : Winning 30 0x200003 0x1000000002020000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xeffffffffddd4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000004000010 : Winning 30 0x200003 0x1000000004000010 :=
  nodePacked 25 2 false
    [(0xcdddddddd9dddf0c, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x22202220000020e0, .force 63 42 (.force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))),
    (0x2000220020000, .force 41 61 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000004000020 : Winning 30 0x200003 0x1000000004000020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0xeff0fff1fbd0ffd0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000004020000 : Winning 30 0x200003 0x1000000004020000 :=
  nodePacked 12 2 false
    [(0x114, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 15 14 (.fork 5 9 10)))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 63 42 (.force 46 29 (.force 45 47 (.force 37 33 (.force 5 53 (.force 9 13 (.fork 25 51 57))))))))))),
    (0xee60, .force 4 8 (.force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0xeffffffffbdd0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000008000010 : Winning 30 0x200003 0x1000000008000010 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0xeff0fff0f7d8ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 3 2 (.force 33 18 (.fork 37 5 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000008000020 : Winning 30 0x200003 0x1000000008000020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))),
    (0xeff0fff1f7d0ffd0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000008004000 : Winning 30 0x200003 0x1000000008004000 :=
  nodePacked 51 2 false
    [(0x6777f3bbd5dda6ec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x88800c4022001910, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000008010000 : Winning 30 0x200003 0x1000000008010000 :=
  nodePacked 25 2 false
    [(0x67f7bbbbd5dceeec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000008020000 : Winning 30 0x200003 0x1000000008020000 :=
  nodePacked 15 2 false
    [(0x6bde7bdf73dc7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.fork 16 31 32)))))),
    (0x8421842084010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000010000008 : Winning 30 0x200003 0x1000000010000008 :=
  nodePacked 37 2 false
    [(0xcdddcddfcd9dcd94, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x400020, .force 41 61 (.force 63 42 (.force 33 45 (.force 17 49 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29)))))))),
    (0x2202200022022240, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000000000, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.force 5 9 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))))))]
    [12, 41, 44] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2007000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2005008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_200d000000,
     True.intro⟩

public theorem win_200003_1000000010000010 : Winning 30 0x200003 0x1000000010000010 :=
  nodePacked 12 2 false
    [(0x400000000000000c, .force 63 42 (.force 29 46 (.force 25 17 (.force 41 61 (.force 9 57 (.force 5 13 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))))))),
    (0x20000200000046e0, .force 3 2 (.force 63 42 (.force 43 23 (.force 29 46 (.force 17 25 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))))),
    (0xfff90bbcf9f8900, .force 61 41 (.force 3 2 (.force 9 6 (.force 63 42 (.force 29 46 (.fork 13 5 45)))))),
    (0x6d0000002000, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x4420400000, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 37 53 (.force 42 63 (.force 25 59 (.fork 41 57 61))))))))),
    (0x8000000000000000, .force 3 2 (.force 9 6 (.force 5 13 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.force 16 32 (.force 24 36 (.force 26 31 (.force 25 27 (.fork 51 38 50)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000010000020 : Winning 30 0x200003 0x1000000010000020 :=
  nodePacked 12 2 false
    [(0x6f77bbbbcdddeecc, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x88000000000110, .force 3 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x440420020000, .force 4 8 (.force 3 2 (.force 9 6 (.force 41 61 (.force 38 55 (.fork 25 51 57)))))),
    (0x2000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))),
    (0x4000000000, .force 41 61 (.force 3 2 (.force 63 42 (.force 9 6 (.force 25 57 (.fork 29 17 46)))))),
    (0x8000000000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000010000040 : Winning 30 0x200003 0x1000000010000040 :=
  nodePacked 12 2 false
    [(0x6f77bbbbcdddeeac, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x88000002020110, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 15 14 (.fork 5 9 10)))))),
    (0x440420000000, .force 4 8 (.force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0x4000000000, .force 8 4 (.force 2 3 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))))),
    (0x8000000000000000, .force 4 8 (.force 3 2 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000010000080 : Winning 30 0x200003 0x1000000010000080 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xefffffffefdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000010000100 : Winning 30 0x200003 0x1000000010000100 :=
  nodePacked 12 2 false
    [(0x4000000000000044, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 25 17 (.force 37 49 (.fork 5 9 53))))))),
    (0x8, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 57 (.force 5 13 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))))))),
    (0x5ffb9bbcd9decb0, .force 3 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x200, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 25 17 (.force 37 49 (.force 5 53 (.fork 15 10 14)))))))),
    (0x200024422420000, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x800440000000000, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x2000000000000000, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 23 43 (.force 6 9 (.fork 22 20 54)))))))),
    (0x8000000000000000, .force 3 2 (.force 9 6 (.force 13 5 (.force 61 41 (.force 29 45 (.force 17 25 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000010000200 : Winning 30 0x200003 0x1000000010000200 :=
  nodePacked 12 2 false
    [(0x7f7fbbbcdddecec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x8000000000110, .force 3 2 (.force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 15 14 (.force 25 17 (.force 37 49 (.fork 5 10 53))))))))),
    (0x800040420020000, .force 4 8 (.force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0x2000000, .force 4 8 (.force 2 3 (.force 38 55 (.force 42 63 (.force 34 46 (.force 50 18 (.force 14 26 (.force 10 6 (.fork 15 5 13))))))))),
    (0x4000000000, .force 8 4 (.force 2 3 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))))))),
    (0xe000000000000000, .force 4 8 (.force 2 3 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 18 (.force 14 26 (.force 10 6 (.fork 15 5 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000010000400 : Winning 30 0x200003 0x1000000010000400 :=
  nodePacked 12 2 false
    [(0x7f7fbbbcdddeaec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x4808000002020110, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 9 5 (.fork 3 2 6)))))),
    (0x40420000000, .force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.force 3 2 (.fork 51 19 25)))))),
    (0x4000000000, .force 8 4 (.force 2 3 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))))))),
    (0xa000000000000000, .force 4 8 (.force 3 2 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000010000800 : Winning 30 0x200003 0x1000000010000800 :=
  nodePacked 12 2 false
    [(0x6d37bbbbcddde6ec, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x2c8000002020110, .force 61 41 (.force 3 2 (.force 63 42 (.force 29 46 (.force 13 45 (.fork 9 5 6)))))),
    (0x404420000000, .force 8 4 (.force 3 2 (.force 9 6 (.force 42 63 (.force 25 59 (.fork 41 57 61)))))),
    (0x8000040000000000, .force 4 8 (.force 3 2 (.force 9 6 (.force 13 5 (.force 38 55 (.force 61 41 (.force 29 45 (.fork 25 17 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000010001000 : Winning 30 0x200003 0x1000000010001000 :=
  nodePacked 44 2 false
    [(0x4000c88008c8880c, .force 41 61 (.force 63 42 (.force 38 35 (.force 55 4 (.force 51 59 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))))))),
    (0x7772133e5176770, .force 41 61 (.force 35 38 (.force 63 42 (.force 3 2 (.force 51 19 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47))))))))),
    (0x80040000000080, .force 41 61 (.force 3 2 (.force 35 38 (.force 51 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 5 53 (.force 13 9 (.force 15 10 (.fork 48 18 26))))))))))),
    (0x808000402000000, .force 41 61 (.force 38 35 (.force 3 2 (.force 55 4 (.force 63 42 (.force 23 43 (.force 22 20 (.force 54 6 (.force 52 53 (.fork 7 37 39))))))))))]
    [35, 38, 41, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210801_100000000008088,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210801_20000008088,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210801_4008088,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210801_80008088,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210801_8000000000008088,
     True.intro⟩

public theorem win_200003_1000000010002000 : Winning 30 0x200003 0x1000000010002000 :=
  nodePacked 12 2 false
    [(0x6777bbbfcdddceec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x888000000000110, .force 63 42 (.force 3 2 (.force 9 6 (.force 41 61 (.force 29 46 (.fork 25 17 57)))))),
    (0x404020020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 42 63 (.force 25 59 (.fork 41 57 61)))))),
    (0x8000040002000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000010004000 : Winning 30 0x200003 0x1000000010004000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 3 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0xefffffffefdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000010010000 : Winning 30 0x200003 0x1000000010010000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 3 2 (.force 9 6 (.fork 25 17 57)))))),
    (0xefffffffeece0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000000b0000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000000d0000,
     True.intro⟩

public theorem win_200003_1000000010020000 : Winning 30 0x200003 0x1000000010020000 :=
  nodePacked 12 2 false
    [(0x114, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 15 14 (.fork 5 9 10)))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 63 42 (.force 46 29 (.force 45 47 (.force 37 33 (.force 5 53 (.force 9 13 (.fork 25 51 57))))))))))),
    (0xee60, .force 4 8 (.force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0xefffffffefdd0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
