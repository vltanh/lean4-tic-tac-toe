module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_20000018000 : Winning 30 0x200003 0x20000018000 :=
  nodePacked 25 2 false
    [(0x7777b0bbdddc6fec, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x880494000000010, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 51 34 (.force 48 50 (.fork 63 42 58))))))),
    (0x1000, .force 3 2 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 63 42 (.fork 23 20 43))))))),
    (0x20000, .force 2 3 (.force 42 63 (.force 8 59 (.force 4 12 (.force 55 38 (.force 22 62 (.force 23 20 (.force 7 39 (.force 37 52 (.fork 5 6 53)))))))))),
    (0x420000000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 51 34 (.force 48 50 (.force 63 58 (.force 55 59 (.fork 38 4 12))))))))),
    (0x8000000000000, .force 29 17 (.force 3 2 (.force 63 42 (.force 12 46 (.force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.fork 23 20 43))))))))),
    (0x8000000000000000, .force 17 29 (.force 49 33 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 13 5 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000020020 : Winning 30 0x200003 0x20000020020 :=
  nodePacked 26 2 false
    [(0x7ffed1d00b08ffd0, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 23 20 (.fork 63 42 43))))))),
    (0x202bb0150000, .force 2 3 (.force 42 63 (.force 10 58 (.force 14 6 (.force 38 50 (.force 46 34 (.fork 62 22 30))))))),
    (0x800000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 63 42 (.force 53 58 (.force 37 15 (.force 52 7 (.force 60 56 (.force 61 62 (.force 57 49 (.fork 54 51 55))))))))))))),
    (0x440000000, .force 31 16 (.force 3 2 (.force 63 42 (.force 15 47 (.force 7 11 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))),
    (0xc0000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 37 15 (.force 52 7 (.fork 60 40 56))))))))),
    (0x1000000000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x8000000000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 60 40 (.force 52 56 (.fork 37 7 15)))))))))]
    [2, 3, 22] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000020010002,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000002010002,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000000011002,
     True.intro⟩

public theorem win_200003_20000020040 : Winning 30 0x200003 0x20000020040 :=
  nodePacked 37 2 false
    [(0x7fde79de7bd07b9c, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20, .force 2 3 (.force 42 63 (.force 32 47 (.force 16 48 (.force 31 26 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 19 27 (.force 25 28 (.fork 8 12 59))))))))))))),
    (0x20000000000400, .force 2 3 (.force 42 63 (.force 32 47 (.force 48 16 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0x8000, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.fork 23 20 43))))))))),
    (0x18001840d0000, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 2 3 (.force 8 4 (.fork 42 59 63)))))))),
    (0x8000040000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 2 3 (.force 38 51 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000020080 : Winning 30 0x200003 0x20000020080 :=
  nodePacked 5 2 false
    [(0x3b5c, .force 37 53 (.force 42 63 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400, .force 13 9 (.force 37 53 (.force 25 49 (.force 42 63 (.force 8 59 (.force 12 4 (.force 15 14 (.force 32 47 (.fork 48 16 26))))))))),
    (0xfffffdffffdd4000, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x8000, .force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 37 53 (.force 38 55 (.force 39 36 (.force 42 63 (.force 47 32 (.force 35 43 (.fork 51 19 25)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000020100 : Winning 30 0x200003 0x20000020100 :=
  nodePacked 15 2 false
    [(0x3adc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xfffffdffffdd4000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000020200 : Winning 30 0x200003 0x20000020200 :=
  nodePacked 26 2 false
    [(0x79de79de79dc7ddc, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x21802180018020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x40000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 37 15 (.force 52 7 (.fork 60 40 56))))))))),
    (0x8400000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 2 3 (.force 14 6 (.force 12 13 (.force 4 8 (.fork 38 50 55)))))))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_800000008000a,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000800080002,
     True.intro⟩

public theorem win_200003_20000020400 : Winning 30 0x200003 0x20000020400 :=
  nodePacked 37 2 false
    [(0x7bdef0de7bdc7bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x420000000000020, .force 2 3 (.force 42 63 (.force 32 47 (.force 48 16 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0x10004008000, .force 5 53 (.force 13 9 (.force 25 49 (.force 2 3 (.force 42 63 (.force 8 59 (.force 22 62 (.force 7 52 (.fork 4 6 12))))))))),
    (0x1000180010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 63 42 (.force 6 12 (.force 7 4 (.force 22 52 (.fork 23 20 43)))))))),
    (0xc0000000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 15 11 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))))),
    (0x8000000000000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 15 11 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000020800 : Winning 30 0x200003 0x20000020800 :=
  nodePacked 26 2 false
    [(0x7bfe79de7bdc73dc, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x1802180010020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x400040000000400, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 37 15 (.force 52 7 (.fork 60 40 56))))))))),
    (0x8000000000008000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 60 40 (.force 52 56 (.force 36 4 (.fork 24 12 28))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000021000 : Winning 30 0x200003 0x20000021000 :=
  nodePacked 15 2 false
    [(0x7bde39dedbdc6bdc, .force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x421402124010420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))),
    (0x8000840000000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000022000 : Winning 30 0x200003 0x20000022000 :=
  nodePacked 15 2 false
    [(0x7bdef9de7bdc5bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x421002104010420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8000040080000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000024000 : Winning 30 0x200003 0x20000024000 :=
  nodePacked 15 2 false
    [(0x3adc, .force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x20, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xfffffdffffdd0100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11))))),
    (0x400, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000028000 : Winning 30 0x200003 0x20000028000 :=
  nodePacked 37 2 false
    [(0x2bded0d00b087bd0, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.fork 23 20 43))))))))),
    (0x210f74150400, .force 5 53 (.force 13 9 (.force 25 49 (.force 2 3 (.force 42 63 (.force 8 59 (.force 22 62 (.force 7 52 (.fork 4 6 12))))))))),
    (0xc4000c0080400000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 36 39 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60))))))))))),
    (0x1000000000800000, .force 5 53 (.force 13 9 (.force 25 49 (.force 3 2 (.force 42 63 (.force 8 59 (.force 4 12 (.force 7 6 (.force 52 22 (.force 36 20 (.fork 38 39 55))))))))))),
    (0x21000000000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 8 12 (.force 25 59 (.force 13 49 (.fork 5 6 9)))))))))))]
    [2, 3, 5] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20020000008010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_22000008010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20000008012,
     True.intro⟩

public theorem win_200003_20000040400 : Winning 30 0x200003 0x20000040400 :=
  nodePacked 25 2 false
    [(0x7777f9bbddd9eaec, .force 42 63 (.force 8 59 (.force 17 29 (.force 12 4 (.fork 51 34 38))))),
    (0x880000000001110, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 51 34 (.force 63 42 (.fork 48 50 58))))))),
    (0x20000, .force 2 3 (.force 42 63 (.force 8 59 (.force 4 12 (.force 55 38 (.force 22 62 (.force 23 20 (.force 19 28 (.force 7 39 (.force 37 52 (.fork 5 6 53))))))))))),
    (0x20000000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8004400000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))))),
    (0x8000040000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 51 34 (.force 48 50 (.force 2 3 (.force 26 15 (.fork 16 31 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000044000 : Winning 30 0x200003 0x20000044000 :=
  nodePacked 12 2 false
    [(0x7f77b0bfddd9aeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0x80884d4022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000080400 : Winning 30 0x200003 0x20000080400 :=
  nodePacked 48 2 false
    [(0x7bde79de73567bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842084208c808020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000084000 : Winning 30 0x200003 0x20000084000 :=
  nodePacked 12 2 false
    [(0x7777f9bbddd5aeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0x8888044422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000100010 : Winning 30 0x200003 0x20000100010 :=
  nodePacked 37 2 false
    [(0x7bce79cefbce7bcc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 3 2 (.force 63 42 (.force 43 23 (.force 53 5 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))),
    (0x8401840104010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38)))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b8000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_78000,
     True.intro⟩

public theorem win_200003_20000100020 : Winning 30 0x200003 0x20000100020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0xfff0fdf1ffc0ffd0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000100400 : Winning 30 0x200003 0x20000100400 :=
  nodePacked 48 2 false
    [(0x7bde79de7bce7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420842084008020, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000104000 : Winning 30 0x200003 0x20000104000 :=
  nodePacked 51 2 false
    [(0x77f7b9bbddcdaeec, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800444022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000400010 : Winning 30 0x200003 0x20000400010 :=
  nodePacked 5 2 false
    [(0x6bde79df7b9e7bc4, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8400, .force 3 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 42 63 (.force 47 32 (.force 51 34 (.force 35 19 (.force 39 43 (.fork 38 12 36))))))))))),
    (0x8401840084010000, .force 13 9 (.force 15 10 (.force 12 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))),
    (0x1020002000000000, .force 3 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 6 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_20000400018,
     True.intro⟩

public theorem win_200003_20000400020 : Winning 30 0x200003 0x20000400020 :=
  nodePacked 25 2 false
    [(0x67f7b9bbdd9deec4, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x9800404000001110, .force 3 2 (.force 17 29 (.force 33 49 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x20000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x400000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 29 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))),
    (0x8000000000000, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 24 27 (.force 12 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))))]
    [3, 17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1002000008010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000000008012,
     True.intro⟩

public theorem win_200003_20000400400 : Winning 30 0x200003 0x20000400400 :=
  nodePacked 17 2 false
    [(0x67f7b9bbdd9deae4, .force 25 29 (.force 51 34 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x8800440022001110, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))))),
    (0x1008004000000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_20400400008,
     True.intro⟩

public theorem win_200003_20000404000 : Winning 30 0x200003 0x20000404000 :=
  nodePacked 17 2 false
    [(0x67f7b9bbdd9daee4, .force 25 29 (.force 51 34 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x9800404022001110, .force 3 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x8000400000000, .force 49 33 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.force 26 48 (.force 27 24 (.force 31 16 (.force 23 19 (.fork 63 42 47)))))))))),
    (0x40000000000, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_4020000400008,
     True.intro⟩

public theorem win_200003_20000800010 : Winning 30 0x200003 0x20000800010 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xfff0fdf0ff58ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 29 25 (.force 63 42 (.force 53 58 (.force 12 46 (.force 9 6 (.fork 5 13 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000800020 : Winning 30 0x200003 0x20000800020 :=
  nodePacked 17 2 false
    [(0x3000a000d000c, .force 25 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0xfff4fdf1ff50ffd0, .force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))))),
    (0x8000000000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 25 29 (.force 26 31 (.force 27 24 (.force 42 63 (.force 59 8 (.force 11 43 (.fork 15 7 37)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000800400 : Winning 30 0x200003 0x20000800400 :=
  nodePacked 48 2 false
    [(0xe000e0006404c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xfff0fdf0ff58bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000804000 : Winning 30 0x200003 0x20000804000 :=
  nodePacked 48 2 false
    [(0xe000e0006044c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xfff0fdf0ff58bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20001000010 : Winning 30 0x200003 0x20001000010 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0xfff0fdf0fed8ffe0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 18 33 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20001000020 : Winning 30 0x200003 0x20001000020 :=
  nodePacked 51 2 false
    [(0x7f77b9bbdcddeecc, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080440022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x4400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20001000400 : Winning 30 0x200003 0x20001000400 :=
  nodePacked 48 2 false
    [(0x7bde79de7ade7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420842084008020, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20001004000 : Winning 30 0x200003 0x20001004000 :=
  nodePacked 12 2 false
    [(0x7777f9bbdcddaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0x8888044422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20001010000 : Winning 30 0x200003 0x20001010000 :=
  nodePacked 25 2 false
    [(0x7777f9bbcccceeec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8880044000001110, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 29 17 (.force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 53 37 (.force 8 4 (.fork 10 11 15)))))))))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b8000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e8000,
     True.intro⟩

public theorem win_200003_20001020000 : Winning 30 0x200003 0x20001020000 :=
  nodePacked 15 2 false
    [(0x7bdef9de7adc7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8421042180010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20002000004 : Winning 30 0x200003 0x20002000004 :=
  nodePacked 9 3 false
    [(0x7bde79de79de59d8, .force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))),
    (0x400000080000000, .force 5 13 (.force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))),
    (0x100000000, .force 5 13 (.force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))]
    [5, 10, 13, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200051_4000400120,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200051_4000400500,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20040080c0_1004000400810),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200051_4000408100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200051_4000410100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200051_4004400100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200051_6000400100,
     moveForcesPacked 5 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2010b1_8020000000008148)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200051_804000400100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200051_1004000400100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200051_20004000400100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200051_8000004000400100,
     True.intro⟩

public theorem win_200003_20002000010 : Winning 30 0x200003 0x20002000010 :=
  nodePacked 37 2 false
    [(0x79de79def9de79cc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x420000004000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x1800100010000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 63 42 (.force 22 52 (.fork 23 20 43))))))),
    (0x40000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))),
    (0x8000000000000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2b000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2d000,
     True.intro⟩

public theorem win_200003_20002000020 : Winning 30 0x200003 0x20002000020 :=
  nodePacked 48 2 false
    [(0xfdf4edb0fdd0fdd0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 42 63 (.force 37 47 (.force 38 46 (.force 39 36 (.force 55 4 (.force 7 23 (.fork 15 11 26)))))))))))),
    (0xa104e000e0000, .force 2 3 (.force 42 63 (.force 22 62 (.force 32 16 (.force 37 47 (.force 52 7 (.force 60 56 (.fork 20 23 40))))))))]
    [2, 3, 9, 32, 57] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_6000100100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_6000101000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_7000100000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_6000100004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e000100000,
     True.intro⟩

public theorem win_200003_20002000400 : Winning 30 0x200003 0x20002000400 :=
  nodePacked 16 2 false
    [(0x79de79de79de79dc, .force 48 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x421002100000020, .force 2 3 (.force 26 31 (.force 42 63 (.force 22 62 (.force 18 30 (.force 17 19 (.fork 34 50 51))))))),
    (0x80008000, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 50 51 (.force 63 42 (.force 43 23 (.force 58 53 (.force 62 54 (.force 60 61 (.force 20 40 (.force 52 56 (.force 36 4 (.fork 24 12 28)))))))))))))),
    (0x4000000, .force 32 48 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 37 47 (.force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53)))))))))),
    (0x40000000000, .force 48 32 (.force 3 2 (.force 18 33 (.force 26 31 (.force 37 15 (.force 53 5 (.force 22 30 (.force 23 20 (.fork 63 43 58))))))))),
    (0x8000800000000000, .force 48 32 (.force 3 2 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.force 60 40 (.force 52 56 (.fork 37 7 15)))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_17000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_1e000000000,
     True.intro⟩

public theorem win_200003_20002004000 : Winning 30 0x200003 0x20002004000 :=
  nodePacked 37 2 false
    [(0x7dde79de79de39dc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8400, .force 5 53 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0x8001840184010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20000000000b000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20000000000d000,
     True.intro⟩

public theorem win_200003_20002010000 : Winning 30 0x200003 0x20002010000 :=
  nodePacked 5 2 false
    [(0x2002000003010, .force 63 42 (.force 15 10 (.force 47 31 (.force 3 2 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))))),
    (0x40, .force 2 3 (.force 9 13 (.force 10 15 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 8 11 (.force 23 20 (.force 55 39 (.fork 4 12 38))))))))))),
    (0xfffdfddffdde4080, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x8d00, .force 37 53 (.force 9 13 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))))]
    [2, 3, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_20002010004,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2010b1_2000028148)),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_10b000,
     True.intro⟩

public theorem win_200003_20004000010 : Winning 30 0x200003 0x20004000010 :=
  nodePacked 37 2 false
    [(0x8005800bc045000c, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38))))))),
    (0x7ef079d03b9877e0, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 63 42 (.force 55 59 (.force 22 28 (.fork 23 20 43))))))))))),
    (0x20000, .force 5 53 (.force 13 9 (.force 25 49 (.force 3 2 (.force 15 10 (.force 11 7 (.force 42 63 (.force 59 8 (.force 27 43 (.force 51 39 (.fork 12 14 38))))))))))),
    (0x8000400000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.force 15 10 (.force 12 14 (.fork 63 42 46))))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 3 2 (.force 51 34 (.force 38 12 (.force 39 36 (.fork 15 10 27))))))))),
    (0x2000000000000, .force 5 53 (.force 13 9 (.force 15 10 (.force 12 14 (.force 42 63 (.force 32 47 (.force 48 16 (.force 36 24 (.force 38 39 (.force 34 46 (.fork 51 17 25)))))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000200000028000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000000040028000,
     True.intro⟩

public theorem win_200003_20004000020 : Winning 30 0x200003 0x20004000020 :=
  nodePacked 25 2 false
    [(0x76f7b9bbd9dde6cc, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8800444000001110, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x420020000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 2 3 (.force 42 63 (.force 32 47 (.force 22 62 (.force 19 28 (.fork 16 18 48)))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008000008010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000008008010,
     True.intro⟩

public theorem win_200003_20004004000 : Winning 30 0x200003 0x20004004000 :=
  nodePacked 38 2 false
    [(0x7677b9bfd9dda6ec, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80000002000110, .force 3 2 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 32 33 (.force 37 47 (.force 5 53 (.force 39 36 (.fork 15 10 27)))))))))),
    (0x1000, .force 55 4 (.force 3 2 (.force 63 42 (.force 51 59 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))))),
    (0x8808440020020000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_1208200000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_1048200000000000,
     True.intro⟩

public theorem win_200003_20004010000 : Winning 30 0x200003 0x20004010000 :=
  nodePacked 25 2 false
    [(0x7677b9bbd9dce7ec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x880000000001010, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 51 34 (.force 48 50 (.fork 63 42 58))))))),
    (0x404420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 51 34 (.force 38 12 (.force 39 36 (.fork 15 10 27)))))))),
    (0x8000000000000, .force 29 17 (.force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 53 37 (.force 8 4 (.fork 10 11 15))))))))),
    (0x8000000000000000, .force 17 29 (.force 49 33 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 13 5 37)))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008000028000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000008028000,
     True.intro⟩

public theorem win_200003_20004020000 : Winning 30 0x200003 0x20004020000 :=
  nodePacked 5 2 false
    [(0x4c, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 42 63 (.force 8 59 (.fork 12 4 14))))))),
    (0x10, .force 2 3 (.force 13 9 (.force 15 10 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.force 36 39 (.force 42 63 (.force 32 47 (.fork 48 16 24))))))))))),
    (0xfefffdfffbdd0080, .force 3 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x3300, .force 2 3 (.force 10 15 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.fork 6 4 14))))))),
    (0xc400, .force 2 3 (.force 9 13 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_20004020800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_100020004020000,
     True.intro⟩

public theorem win_200003_20008000010 : Winning 30 0x200003 0x20008000010 :=
  nodePacked 26 2 false
    [(0x7fde70df73de7bcc, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x21812080018020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x80000c0000000400, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008000020 : Winning 30 0x200003 0x20008000020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xfff0fdf1f7d0ffd0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008000400 : Winning 30 0x200003 0x20008000400 :=
  nodePacked 51 2 false
    [(0x7f77b9bbd5ddeaec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080444022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 55 59 (.force 19 35 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008004000 : Winning 30 0x200003 0x20008004000 :=
  nodePacked 51 2 false
    [(0x77f7b1bbd5dda6ec, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x88004c4022001910, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 55 59 (.force 19 35 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008010000 : Winning 30 0x200003 0x20008010000 :=
  nodePacked 25 2 false
    [(0x7777b9bbd5dcefec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 29 17 (.force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 53 37 (.force 8 4 (.fork 10 11 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008020000 : Winning 30 0x200003 0x20008020000 :=
  nodePacked 15 2 false
    [(0x7adc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))),
    (0xfffffdfff7dd0100, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010000004 : Winning 30 0x200003 0x20010000004 :=
  nodePacked 5 3 false
    [(0x7bde79deebde3b98, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x20002000000040, .force 10 15 (.force 9 13 (.force 8 11 (.force 12 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))))),
    (0xc400, .force 63 42 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59)))))))),
    (0x8401840104010000, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010000008 : Winning 30 0x200003 0x20010000008 :=
  nodePacked 37 2 false
    [(0x6bde71deeb1e7bd4, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x8400, .force 63 42 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))))),
    (0x84018c0104810000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38))))))),
    (0x20000000000000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 5 10 (.force 13 9 (.force 25 49 (.force 12 14 (.fork 8 4 59)))))))))]
    [5, 22, 60] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2001008002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1002001008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2005008000,
     True.intro⟩

public theorem win_200003_20010000010 : Winning 30 0x200003 0x20010000010 :=
  nodePacked 15 2 false
    [(0x7bde79deebde7bcc, .force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x421002104010420, .force 3 2 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x8000840000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010000020 : Winning 30 0x200003 0x20010000020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xfff0fdf1efd0ffd0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010000040 : Winning 30 0x200003 0x20010000040 :=
  nodePacked 51 2 false
    [(0x7f77b9bbcdddeeac, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080444022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010000080 : Winning 30 0x200003 0x20010000080 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0xfff0fdf0efd8ff70, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010000100 : Winning 30 0x200003 0x20010000100 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xfff0fdf1efd0fef0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010000200 : Winning 30 0x200003 0x20010000200 :=
  nodePacked 25 2 false
    [(0x7f77b0bfcdddecec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x80804d4000001110, .force 17 29 (.force 33 49 (.force 51 34 (.force 3 2 (.force 18 48 (.fork 19 16 35)))))),
    (0x20000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x8000000000000, .force 63 42 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_48082,
     True.intro⟩

public theorem win_200003_20010000400 : Winning 30 0x200003 0x20010000400 :=
  nodePacked 48 2 false
    [(0x7bde79de0bde7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x84208420e4008020, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010000800 : Winning 30 0x200003 0x20010000800 :=
  nodePacked 26 2 false
    [(0x7fde70df6ace73dc, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x21812001110020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x8400, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 17 19 (.force 29 25 (.force 22 30 (.force 23 20 (.fork 63 42 43))))))))),
    (0x80000000, .force 2 3 (.force 42 63 (.force 10 58 (.force 14 6 (.force 22 62 (.force 50 38 (.fork 18 30 34))))))),
    (0xc0000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 33 18 (.fork 49 17 25)))))))),
    (0x8000000000000000, .force 16 31 (.force 2 3 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.fork 38 50 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010001000 : Winning 30 0x200003 0x20010001000 :=
  nodePacked 37 2 false
    [(0x6bdee0de6bde6bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x420090004000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 2 3 (.force 42 63 (.force 47 32 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))))),
    (0x1000180010000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 63 42 (.force 22 52 (.fork 23 20 43))))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.force 27 39 (.fork 26 24 48)))))))),
    (0x8000000000000000, .force 5 53 (.force 13 9 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_7008000,
     True.intro⟩

public theorem win_200003_20010002000 : Winning 30 0x200003 0x20010002000 :=
  nodePacked 51 2 false
    [(0x7f77b9bbcdddceec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080444020001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x402020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010004000 : Winning 30 0x200003 0x20010004000 :=
  nodePacked 51 2 false
    [(0x7000a000d044c, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0xfff0fdf1efd0bbb0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
