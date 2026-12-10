module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_2000000000012000 : Winning 30 0x200003 0x2000000000012000 :=
  nodePacked 12 2 false
    [(0x5f779bbfdddcceec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x80004000000110, .force 3 2 (.force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46)))))))),
    (0x8008440002020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000000810080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80008000010080,
     True.intro⟩

public theorem win_200003_2000000000014000 : Winning 30 0x200003 0x2000000000014000 :=
  nodePacked 12 2 false
    [(0x5f77bbbfdddcaeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 38 54 (.fork 25 17 51)))))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000018000 : Winning 30 0x200003 0x2000000000018000 :=
  nodePacked 25 2 false
    [(0x5f77bbbbddd06eec, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8000000001010, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))))),
    (0x80804400000c0100, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 3 2 (.force 12 6 (.fork 51 34 38))))))),
    (0x4420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 41 57 (.force 40 43 (.fork 60 20 22))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000020020 : Winning 30 0x200003 0x2000000000020020 :=
  nodePacked 26 2 false
    [(0xbbbb1bbfb19bbd0, .force 2 3 (.force 42 63 (.force 62 22 (.force 58 10 (.force 50 54 (.force 38 14 (.fork 34 18 46))))))),
    (0xc4444c4000004400, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))),
    (0x440000, .force 2 3 (.force 16 31 (.force 48 32 (.force 15 37 (.force 42 63 (.force 10 58 (.force 14 6 (.force 12 13 (.force 4 8 (.fork 38 50 55)))))))))),
    (0x400800000, .force 16 31 (.force 3 2 (.force 48 32 (.force 15 37 (.force 11 7 (.force 41 56 (.force 22 60 (.fork 18 30 33)))))))),
    (0x1000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))))]
    [2, 3] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_420010002,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_402010002,
     True.intro⟩

public theorem win_200003_2000000000020040 : Winning 30 0x200003 0x2000000000020040 :=
  nodePacked 15 2 false
    [(0x5fde7bde7bd07b9c, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x21002104050020, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x400, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 13 9 (.force 3 2 (.force 14 12 (.force 23 43 (.force 22 20 (.fork 7 11 52))))))))))),
    (0x8000800080080000, .force 2 3 (.force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.fork 4 8 55))))))))),
    (0x40000000000, .force 5 10 (.force 13 9 (.force 3 2 (.force 14 12 (.force 11 7 (.force 37 53 (.force 26 48 (.force 16 31 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000020080 : Winning 30 0x200003 0x2000000000020080 :=
  nodePacked 15 2 false
    [(0x5ddc7bdf7bdc7b5c, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x22000000000420, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37)))))))),
    (0x201800084010000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.fork 37 49 53))))))),
    (0x2000000000, .force 3 2 (.force 5 10 (.force 9 13 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 31 27 47)))))))))),
    (0x40000000000, .force 3 2 (.force 5 10 (.force 13 9 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 19 27 (.force 22 20 (.fork 25 28 49))))))))))),
    (0x8000000000000000, .force 2 3 (.force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.fork 4 8 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000020100 : Winning 30 0x200003 0x2000000000020100 :=
  nodePacked 15 2 false
    [(0xbfefbde7bdc7adc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xd401042184010000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000020200 : Winning 30 0x200003 0x2000000000020200 :=
  nodePacked 26 2 false
    [(0x5bdefbde7bdc7ddc, .force 16 31 (.force 48 32 (.force 63 42 (.force 37 15 (.fork 53 5 58))))),
    (0x21002180018020, .force 2 3 (.force 42 63 (.force 62 22 (.force 58 10 (.force 50 54 (.force 38 14 (.fork 34 18 46))))))),
    (0x8400040000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000020400 : Winning 30 0x200003 0x2000000000020400 :=
  nodePacked 37 2 false
    [(0x5bdefbde7bdc7bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000008020, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 7 52 (.force 55 39 (.force 51 59 (.force 35 19 (.fork 38 4 44)))))))))),
    (0x8401040184010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 15 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000020800 : Winning 30 0x200003 0x2000000000020800 :=
  nodePacked 26 2 false
    [(0x5bfe7bde7bdc73dc, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8400842000008420, .force 3 2 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))),
    (0x1000180010000, .force 2 3 (.force 42 63 (.force 62 22 (.force 58 10 (.force 50 54 (.force 38 14 (.fork 34 18 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000021000 : Winning 30 0x200003 0x2000000000021000 :=
  nodePacked 26 2 false
    [(0x5bfe7bde7bdc6bdc, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8400842000008420, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))),
    (0x1000180010000, .force 2 3 (.force 42 63 (.force 62 22 (.force 58 10 (.force 50 54 (.force 38 14 (.fork 34 18 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000022000 : Winning 30 0x200003 0x2000000000022000 :=
  nodePacked 48 2 false
    [(0x5bdedbde5bdc5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042000008420, .force 16 32 (.force 3 2 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))),
    (0x180010000, .force 3 2 (.force 63 42 (.force 53 58 (.force 23 43 (.force 22 20 (.force 41 60 (.force 37 5 (.fork 33 18 45)))))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 18 33 (.force 42 63 (.force 37 47 (.force 5 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000000000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d0000000000020,
     True.intro⟩

public theorem win_200003_2000000000024000 : Winning 30 0x200003 0x2000000000024000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x20, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x400, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11))))))))),
    (0xdfffffffffdd0000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000040400 : Winning 30 0x200003 0x2000000000040400 :=
  nodePacked 25 2 false
    [(0x5b77bbbfd9d0eaec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8004000001010, .force 3 2 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))))),
    (0x8480440000090100, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 3 2 (.force 12 6 (.force 14 15 (.fork 51 34 38)))))))),
    (0x24020000, .force 42 63 (.force 8 59 (.force 3 2 (.force 12 4 (.force 51 38 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000044000 : Winning 30 0x200003 0x2000000000044000 :=
  nodePacked 12 2 false
    [(0x5f77bbbfddd9aeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 38 54 (.fork 25 17 51)))))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000080400 : Winning 30 0x200003 0x2000000000080400 :=
  nodePacked 48 2 false
    [(0x5bdefbde73567bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x840004208c808020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x20000100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 30 (.force 11 56 (.fork 15 7 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000084000 : Winning 30 0x200003 0x2000000000084000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 29 46 (.fork 25 17 51)))))))),
    (0xdfffffffffd70000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000100010 : Winning 30 0x200003 0x2000000000100010 :=
  nodePacked 37 2 false
    [(0x5bcefbce7bce7f0c, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000004000060, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x8400040180010080, .force 3 2 (.force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 15 10 (.fork 48 18 26))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x1000000000000, .force 5 53 (.force 13 9 (.force 15 10 (.force 12 14 (.force 63 42 (.force 29 46 (.fork 25 17 49)))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b0400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_70400,
     True.intro⟩

public theorem win_200003_2000000000100020 : Winning 30 0x200003 0x2000000000100020 :=
  nodePacked 51 2 false
    [(0x5777dbbbddcdcfcc, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0x8880244022003010, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000100400 : Winning 30 0x200003 0x2000000000100400 :=
  nodePacked 48 2 false
    [(0x5bdefbde7bce7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8420042084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000104000 : Winning 30 0x200003 0x2000000000104000 :=
  nodePacked 51 2 false
    [(0xf77bbbbbdcdaeec, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xd080444042001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 55 59 (.fork 39 7 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000400010 : Winning 30 0x200003 0x2000000000400010 :=
  nodePacked 37 2 false
    [(0xfde7bde3b9a7bcc, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x4008000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0xd0008400c0010000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x1000100040000, .force 5 53 (.force 13 9 (.force 15 10 (.force 12 14 (.force 63 42 (.force 29 46 (.fork 25 17 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000400020 : Winning 30 0x200003 0x2000000000400020 :=
  nodePacked 17 2 false
    [(0x227000b000d000c, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xddd0fff0ff90ffd0, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))))),
    (0x8000000000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.force 42 63 (.force 37 47 (.force 41 45 (.force 40 43 (.force 44 36 (.fork 35 34 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000400400 : Winning 30 0x200003 0x2000000000400400 :=
  nodePacked 48 2 false
    [(0x5bde7bde7b9e7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420802080008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 42 63 (.force 37 47 (.force 5 53 (.force 13 9 (.force 49 25 (.fork 33 17 18)))))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000404000 : Winning 30 0x200003 0x2000000000404000 :=
  nodePacked 25 2 false
    [(0x733fbbbd99daeac, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0xd8c0044004001150, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x4000420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))),
    (0x8000000000000, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000800010 : Winning 30 0x200003 0x2000000000800010 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xdff4fff0ff50ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 18 33 (.force 22 30 (.force 60 41 (.fork 52 7 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000800020 : Winning 30 0x200003 0x2000000000800020 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xdff4fff0ff50ffd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.force 60 41 (.fork 54 6 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000800400 : Winning 30 0x200003 0x2000000000800400 :=
  nodePacked 48 2 false
    [(0x5bdefbde73567bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x842004208c008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100090000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000804000 : Winning 30 0x200003 0x2000000000804000 :=
  nodePacked 48 2 false
    [(0x5bde7bde73563fdc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x842084208c008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100090000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000001000010 : Winning 30 0x200003 0x2000000001000010 :=
  nodePacked 48 2 false
    [(0x5bdefbde7ade7fcc, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8420042084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 33 18 (.force 41 45 (.fork 22 20 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000001000020 : Winning 30 0x200003 0x2000000001000020 :=
  nodePacked 51 2 false
    [(0x57779bbbdcddcfcc, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8880644022003010, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000001000400 : Winning 30 0x200003 0x2000000001000400 :=
  nodePacked 51 2 false
    [(0x57f79bbbdcddcaec, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8800644022003110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000001004000 : Winning 30 0x200003 0x2000000001004000 :=
  nodePacked 51 2 false
    [(0x5777fbbbdcddaeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 55 59 (.fork 39 7 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000001010000 : Winning 30 0x200003 0x2000000001010000 :=
  nodePacked 25 2 false
    [(0x5f77bbbfccc0eeec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080440000080110, .force 3 2 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 51 34 (.fork 12 6 38))))))),
    (0x8000000001000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 63 42 (.force 23 43 (.fork 22 20 60))))))))),
    (0x4020060000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0400,
     True.intro⟩

public theorem win_200003_2000000001020000 : Winning 30 0x200003 0x2000000001020000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdffffffffedd4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000002000004 : Winning 30 0x200003 0x2000000002000004 :=
  nodePacked 15 3 false
    [(0xbdefbde79de7bd8, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x400, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 13 9 (.force 14 12 (.force 38 50 (.force 4 55 (.force 36 39 (.force 52 20 (.fork 7 6 22)))))))))))),
    (0x4000040180010000, .force 5 10 (.force 13 9 (.force 14 12 (.force 37 53 (.force 26 48 (.force 38 50 (.force 4 55 (.force 36 39 (.force 52 20 (.fork 7 6 22)))))))))),
    (0x1000000000000, .force 5 10 (.force 13 9 (.force 14 12 (.force 37 53 (.force 63 42 (.force 31 47 (.force 26 16 (.force 38 50 (.force 4 55 (.force 36 39 (.force 52 20 (.fork 7 6 22)))))))))))),
    (0x20000000000000, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 10 (.force 13 9 (.force 14 12 (.force 38 50 (.force 4 55 (.force 36 39 (.force 52 20 (.fork 7 6 22)))))))))))),
    (0x1400000000000000, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53)))))]
    [5, 26, 37, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_2000000002000024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_2000000006000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_2000002002000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_a000000002000004,
     True.intro⟩

public theorem win_200003_2000000002000010 : Winning 30 0x200003 0x2000000002000010 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xdff4fff0fdd0ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 18 33 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000002000400 : Winning 30 0x200003 0x2000000002000400 :=
  nodePacked 48 2 false
    [(0x5bde7bde79de7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 53 58 (.force 26 30 (.fork 37 5 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000002004000 : Winning 30 0x200003 0x2000000002004000 :=
  nodePacked 48 2 false
    [(0x53de7bde79de3edc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8c20842084008120, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 33 18 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000002010000 : Winning 30 0x200003 0x2000000002010000 :=
  nodePacked 5 2 false
    [(0x4, .force 37 53 (.force 13 9 (.force 15 10 (.force 63 42 (.force 14 12 (.force 26 48 (.force 38 50 (.force 4 55 (.force 36 39 (.force 52 20 (.fork 7 6 22))))))))))),
    (0x10, .force 37 53 (.force 3 2 (.force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 7 11 52))))))),
    (0x3240, .force 37 53 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11))))))),
    (0x4080, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x100, .force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.fork 6 4 12))))),
    (0x8c00, .force 37 53 (.force 13 9 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))))),
    (0xdffffffffdde0000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_2000101400,
     True.intro⟩

public theorem win_200003_2000000004000010 : Winning 30 0x200003 0x2000000004000010 :=
  nodePacked 5 2 false
    [(0x1d0010000d04dcc, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 42 63 (.force 32 47 (.fork 48 16 50)))))))),
    (0x1200020000000200, .force 53 37 (.force 3 2 (.force 63 42 (.force 48 58 (.force 10 15 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))),
    (0xc80df8dffb0f3000, .force 37 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0x22002000008000, .force 9 13 (.force 3 2 (.force 12 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.fork 41 57 60))))))))),
    (0x400040000000000, .force 3 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 22 60 (.force 7 52 (.fork 15 10 11)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000004000020 : Winning 30 0x200003 0x2000000004000020 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xdff4fff0fbd0ffd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 55 59 (.force 27 31 (.fork 39 7 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000004000400 : Winning 30 0x200003 0x2000000004000400 :=
  nodePacked 17 2 false
    [(0x53779bbbd9ddcbec, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880604022003010, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x408000400000000, .force 42 63 (.force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 40 43 (.force 60 20 (.fork 3 2 22)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_2000044400000000,
     True.intro⟩

public theorem win_200003_2000000004004000 : Winning 30 0x200003 0x2000000004004000 :=
  nodePacked 38 2 false
    [(0x5777bbbfd9ddaeec, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80000000000110, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 12 9 (.force 29 46 (.fork 25 17 51)))))))),
    (0x1000, .force 55 4 (.force 3 2 (.force 63 42 (.force 23 43 (.force 7 39 (.force 22 20 (.force 52 37 (.fork 54 6 53)))))))),
    (0x8808440022020000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000004010000 : Winning 30 0x200003 0x2000000004010000 :=
  nodePacked 51 2 false
    [(0x57779bbbd9dccfec, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x604422023010, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59))))))),
    (0x8880040000000000, .force 17 34 (.force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 3 2 (.fork 12 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000004020000 : Winning 30 0x200003 0x2000000004020000 :=
  nodePacked 5 2 false
    [(0x4, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 3 6 (.force 42 63 (.force 25 59 (.force 41 57 (.force 60 22 (.fork 40 20 43)))))))))),
    (0x8, .force 37 53 (.force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 42 63 (.fork 25 49 59))))))),
    (0x10, .force 37 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0x200020007340, .force 37 53 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11))))))),
    (0xdfffdfffdbdd0080, .force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0xc00, .force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x8000, .force 37 53 (.force 13 9 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008000010 : Winning 30 0x200003 0x2000000008000010 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xdff4fff0f7d0ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 33 18 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008000020 : Winning 30 0x200003 0x2000000008000020 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xdff4fff0f7d0ffd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008000400 : Winning 30 0x200003 0x2000000008000400 :=
  nodePacked 51 2 false
    [(0x3000b000d404c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xdff4fff0f7d0bbb0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008004000 : Winning 30 0x200003 0x2000000008004000 :=
  nodePacked 51 2 false
    [(0x3000b000d044c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xdff4fff0f7d0bbb0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008010000 : Winning 30 0x200003 0x2000000008010000 :=
  nodePacked 25 2 false
    [(0x5777dbbbd5dccfec, .force 17 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0x8880040000000010, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.fork 51 34 38))))))),
    (0x8004000001000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))))),
    (0x200420022000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 41 57 (.force 60 22 (.fork 40 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008020000 : Winning 30 0x200003 0x2000000008020000 :=
  nodePacked 15 2 false
    [(0x5ddc7bdf73dc7bdc, .force 5 10 (.force 37 53 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))),
    (0x8223842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010000004 : Winning 30 0x200003 0x2000000010000004 :=
  nodePacked 17 3 false
    [(0x1773bbbbcd99eee8, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0xc880440000400010, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 51 34 (.fork 12 14 38))))))),
    (0x4022041100, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53)))))))),
    (0xc000400000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 12 6 (.fork 8 4 59)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010000008 : Winning 30 0x200003 0x2000000010000008 :=
  nodePacked 5 2 false
    [(0x59dc7bdf6bde7bd4, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x4008400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x8400840080010000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x223002000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010000010 : Winning 30 0x200003 0x2000000010000010 :=
  nodePacked 48 2 false
    [(0x5bdefbde0bde7fcc, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x84200420e4008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 23 43 (.force 53 58 (.force 37 5 (.force 33 18 (.force 41 45 (.fork 22 20 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010000020 : Winning 30 0x200003 0x2000000010000020 :=
  nodePacked 51 2 false
    [(0xf77bbbbcdddeecc, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xd080444022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010000040 : Winning 30 0x200003 0x2000000010000040 :=
  nodePacked 48 2 false
    [(0x5bdefbde0bde7f9c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x84200420e4008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 23 43 (.force 18 33 (.fork 22 20 30))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010000080 : Winning 30 0x200003 0x2000000010000080 :=
  nodePacked 12 2 false
    [(0x20002000ee6c, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 23 43 (.force 6 9 (.fork 22 20 54)))))))),
    (0xdfffdfffcfdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010000100 : Winning 30 0x200003 0x2000000010000100 :=
  nodePacked 15 2 false
    [(0xbfefbde6bde7adc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xd401042184010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010000200 : Winning 30 0x200003 0x2000000010000200 :=
  nodePacked 51 2 false
    [(0x5777fbbbcdddecec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 55 59 (.force 3 2 (.force 23 43 (.force 39 7 (.force 27 15 (.fork 19 31 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010000400 : Winning 30 0x200003 0x2000000010000400 :=
  nodePacked 51 2 false
    [(0xf77bbbbcdddeaec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xd080444022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 55 59 (.force 39 7 (.force 27 15 (.fork 19 31 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010000800 : Winning 30 0x200003 0x2000000010000800 :=
  nodePacked 48 2 false
    [(0x5bdefbde6bde73dc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010001000 : Winning 30 0x200003 0x2000000010001000 :=
  nodePacked 15 2 false
    [(0xbfeabde4bde6bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000000420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xc4014401a4010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_2000100010001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_3000000010001000,
     True.intro⟩

public theorem win_200003_2000000010002000 : Winning 30 0x200003 0x2000000010002000 :=
  nodePacked 29 2 false
    [(0x5f77bbbfcdddceec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080444000001110, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
