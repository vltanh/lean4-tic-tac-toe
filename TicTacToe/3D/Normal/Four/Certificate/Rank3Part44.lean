module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_20010008000 : Winning 30 0x200003 0x20010008000 :=
  nodePacked 25 2 false
    [(0x7f77b0bbcddd6eec, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x80804d4000001110, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x20000, .force 2 3 (.force 42 63 (.force 8 59 (.force 4 12 (.force 55 38 (.force 22 62 (.force 23 20 (.force 7 39 (.force 37 52 (.fork 5 6 53)))))))))),
    (0x20000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 51 38 (.force 17 34 (.force 49 33 (.fork 13 5 37))))))))),
    (0x400000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 51 38 (.force 17 29 (.force 49 33 (.fork 13 5 37))))))))),
    (0x8000000000000, .force 29 17 (.force 3 2 (.force 63 42 (.force 12 46 (.force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.fork 23 20 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010010000 : Winning 30 0x200003 0x20010010000 :=
  nodePacked 25 2 false
    [(0x77f7b9bb0ccceeec, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8800444000001110, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x4e0020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 3 2 (.force 63 42 (.force 43 23 (.force 29 17 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))))]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_78000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e8000,
     True.intro⟩

public theorem win_200003_20010020000 : Winning 30 0x200003 0x20010020000 :=
  nodePacked 15 2 false
    [(0x7bde79deebdc7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8421842104010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010040000 : Winning 30 0x200003 0x20010040000 :=
  nodePacked 12 2 false
    [(0x7f77b0bfcdd9eeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 63 42 (.force 3 2 (.force 6 9 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0x80884d4022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010080000 : Winning 30 0x200003 0x20010080000 :=
  nodePacked 25 2 false
    [(0x800000000000c, .force 63 42 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))))),
    (0xfff4fdf00dd0fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x3000fe0070000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010100000 : Winning 30 0x200003 0x20010100000 :=
  nodePacked 25 2 false
    [(0x800000000000c, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))))),
    (0xfff4fdf00cc8fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x3000fe0060000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [16, 24] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_78000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d8000,
     True.intro⟩

public theorem win_200003_20010400000 : Winning 30 0x200003 0x20010400000 :=
  nodePacked 25 2 false
    [(0x67f7b9bb0d9deee4, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8800444000001110, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x10000004e0020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1002000048000,
     True.intro⟩

public theorem win_200003_20010800000 : Winning 30 0x200003 0x20010800000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xfffffdffef5f0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20011000000 : Winning 30 0x200003 0x20011000000 :=
  nodePacked 25 2 false
    [(0x800000000000c, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))))),
    (0xfff4fdf00cc8fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x3000fe0060000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [16, 20] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e8000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d8000,
     True.intro⟩

public theorem win_200003_20012000000 : Winning 30 0x200003 0x20012000000 :=
  nodePacked 37 2 false
    [(0x79de79dee99679dc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 9 13 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))))),
    (0x8401840104010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [9, 19, 22, 57] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_100b000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001009000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000001009000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_100d000,
     True.intro⟩

public theorem win_200003_20014000000 : Winning 30 0x200003 0x20014000000 :=
  nodePacked 25 2 false
    [(0x76f7b9bb09dde6ec, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8800444000001110, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x4e0020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 29 17 (.force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 53 37 (.force 8 4 (.fork 10 11 15)))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008000048000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000008048000,
     True.intro⟩

public theorem win_200003_20018000000 : Winning 30 0x200003 0x20018000000 :=
  nodePacked 48 2 false
    [(0xe008e0006000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0xfff0fd70e7d87ff0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100018000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020000004 : Winning 30 0x200003 0x20020000004 :=
  nodePacked 5 3 false
    [(0x3fde70df5b9e3b98, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x4000040, .force 13 9 (.force 37 53 (.force 25 49 (.force 42 63 (.force 8 59 (.force 12 4 (.force 32 47 (.force 48 16 (.fork 15 10 14))))))))),
    (0x400, .force 13 9 (.force 37 53 (.force 25 49 (.force 42 63 (.force 8 59 (.force 12 4 (.force 32 47 (.force 48 16 (.fork 15 14 26))))))))),
    (0x4000, .force 13 9 (.force 37 53 (.force 25 49 (.force 42 63 (.force 8 59 (.force 12 4 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))))),
    (0x40008d0080410000, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 26 48 (.force 27 24 (.force 51 39 (.fork 12 14 38)))))))),
    (0x2000000000, .force 10 15 (.force 42 63 (.force 9 13 (.force 8 11 (.force 12 4 (.force 25 59 (.force 26 58 (.force 27 24 (.force 31 16 (.force 19 23 (.force 51 38 (.fork 3 6 35)))))))))))),
    (0x1000000000000, .force 13 9 (.force 15 10 (.force 63 42 (.force 31 47 (.force 14 12 (.force 26 16 (.force 37 53 (.force 38 50 (.force 55 4 (.force 51 59 (.fork 39 27 36))))))))))),
    (0x20000000000000, .force 13 9 (.force 15 10 (.force 63 42 (.force 31 47 (.force 14 12 (.force 26 16 (.force 37 48 (.force 38 50 (.force 55 4 (.force 51 59 (.fork 39 27 36))))))))))),
    (0x8000000000000000, .force 37 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.force 8 59 (.fork 12 4 14)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_20020008004,
     True.intro⟩

public theorem win_200003_20020000010 : Winning 30 0x200003 0x20020000010 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0xfff0fdf0dfd8ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020000020 : Winning 30 0x200003 0x20020000020 :=
  nodePacked 51 2 false
    [(0x3000a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xfff4fdf1dfd0ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020000400 : Winning 30 0x200003 0x20020000400 :=
  nodePacked 51 2 false
    [(0x3000a000d404c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xfff4fdf1dfd0bbb0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020004000 : Winning 30 0x200003 0x20020004000 :=
  nodePacked 51 2 false
    [(0x3000a000d044c, .force 42 63 (.force 34 17 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xfff4fdf1dfd0bbb0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020010000 : Winning 30 0x200003 0x20020010000 :=
  nodePacked 5 2 false
    [(0x20000000084c, .force 37 53 (.force 42 63 (.force 13 9 (.force 25 49 (.force 8 59 (.force 12 4 (.fork 15 10 14))))))),
    (0x2000000000003010, .force 37 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 63 42 (.force 22 52 (.fork 23 20 43))))))),
    (0xdfffddffdfde4080, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x300, .force 37 53 (.force 2 3 (.force 10 15 (.force 6 14 (.force 7 4 (.force 22 52 (.fork 42 62 63))))))),
    (0x8400, .force 37 53 (.force 2 3 (.force 42 63 (.force 47 32 (.force 22 62 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020020000 : Winning 30 0x200003 0x20020020000 :=
  nodePacked 15 2 false
    [(0x7fde70df5bdc7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x80218d2080010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20030000000 : Winning 30 0x200003 0x20030000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 16 32 (.force 37 5 (.fork 26 15 31))))),
    (0xfff0fdf00fd8fff0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 3 2 (.force 63 42 (.force 53 58 (.force 5 37 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))))),
    (0x100000000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.force 31 16 (.fork 23 20 43)))))))))]
    [30, 31] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_222004000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_2022004000000000,
     True.intro⟩

public theorem win_200003_20040000004 : Winning 30 0x200003 0x20040000004 :=
  nodePacked 5 3 false
    [(0x7bde79de3bde7bd8, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80008400, .force 42 63 (.force 37 53 (.force 13 9 (.force 25 49 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34)))))))),
    (0x8401840104010000, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))),
    (0x20002000000000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040000008 : Winning 30 0x200003 0x20040000008 :=
  nodePacked 25 2 false
    [(0x6777e1b39d1deee4, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x88801c4000801110, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 48 50 (.fork 32 16 47))))))))),
    (0x8000c00000000, .force 63 42 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))))))]
    [17, 22, 60] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4002000008002,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_5002000008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4002004008000,
     True.intro⟩

public theorem win_200003_20040000010 : Winning 30 0x200003 0x20040000010 :=
  nodePacked 15 2 false
    [(0x7bde79df3bde7bcc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421002004010420, .force 3 2 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x8000840080000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 51 38 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040000020 : Winning 30 0x200003 0x20040000020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0xfff0fdf1bfd0ffd0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040000040 : Winning 30 0x200003 0x20040000040 :=
  nodePacked 37 2 false
    [(0x7fde79de3bde7b9c, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x80008400, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55)))))))),
    (0x8001840104010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040000080 : Winning 30 0x200003 0x20040000080 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xfffffdffbfdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040000100 : Winning 30 0x200003 0x20040000100 :=
  nodePacked 15 2 false
    [(0x3adc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xfffffdffbfdf4000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040000200 : Winning 30 0x200003 0x20040000200 :=
  nodePacked 25 2 false
    [(0x3f77b0bf9dddacec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc0804d4000005110, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 2 3 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040000400 : Winning 30 0x200003 0x20040000400 :=
  nodePacked 48 2 false
    [(0x6bde59de0bde7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x9420a420b0008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))),
    (0x4000000, .force 16 32 (.force 3 2 (.force 18 33 (.force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040000800 : Winning 30 0x200003 0x20040000800 :=
  nodePacked 26 2 false
    [(0x7bde70de0bde77dc, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x20, .force 16 31 (.force 2 3 (.force 48 32 (.force 42 63 (.force 10 58 (.force 14 6 (.force 50 38 (.force 51 49 (.fork 34 17 18))))))))),
    (0x8000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 17 19 (.force 29 25 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.fork 53 37 58))))))))))),
    (0x8121b0010000, .force 2 3 (.force 42 63 (.force 10 58 (.force 15 5 (.force 14 6 (.force 12 13 (.force 4 8 (.fork 38 50 55)))))))),
    (0x40000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 17 19 (.force 37 15 (.force 5 53 (.force 13 9 (.fork 25 29 49))))))))),
    (0x8420080000000000, .force 16 31 (.force 2 3 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.fork 38 50 55))))))))),
    (0x1000000000000, .force 31 16 (.force 2 3 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.fork 38 50 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040001000 : Winning 30 0x200003 0x20040001000 :=
  nodePacked 15 2 false
    [(0x7bde79cf3ade6bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421003005010420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8000840080000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040002000 : Winning 30 0x200003 0x20040002000 :=
  nodePacked 51 2 false
    [(0x7002a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xfff0fdd1bdd0dff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x402020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040004000 : Winning 30 0x200003 0x20040004000 :=
  nodePacked 37 2 false
    [(0x844c, .force 63 42 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))))),
    (0x20000000003ab0, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xbfdfbddfbfdf0100, .force 3 2 (.force 5 53 (.force 9 13 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b00000000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_700000000008000,
     True.intro⟩

public theorem win_200003_20040008000 : Winning 30 0x200003 0x20040008000 :=
  nodePacked 25 2 false
    [(0x2f77903f95dd2eec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc0804dc008005110, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x20020000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 29 17 (.force 3 2 (.force 63 42 (.force 12 46 (.force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.fork 23 20 43)))))))))]
    [45, 60] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400400000c000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004004008000,
     True.intro⟩

public theorem win_200003_20040010000 : Winning 30 0x200003 0x20040010000 :=
  nodePacked 51 2 false
    [(0x7777b9bb0ddcefec, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x4044b2021010, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47))))))),
    (0x8880040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 5 53 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040020000 : Winning 30 0x200003 0x20040020000 :=
  nodePacked 15 2 false
    [(0x7bde79debbdc7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8421842104010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040040000 : Winning 30 0x200003 0x20040040000 :=
  nodePacked 26 2 false
    [(0x7bdef9de0bda7bdc, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x2180018020, .force 2 3 (.force 42 63 (.force 10 58 (.force 14 6 (.force 38 50 (.force 4 55 (.force 12 8 (.force 51 25 (.fork 34 17 46))))))))),
    (0x40000000400, .force 16 31 (.force 3 2 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 24 27 (.force 12 36 (.force 51 38 (.fork 17 29 34))))))))))),
    (0x421000030000000, .force 63 42 (.force 31 16 (.force 15 47 (.force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))))),
    (0x8000000000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 15 37 (.force 5 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040080000 : Winning 30 0x200003 0x20040080000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xfffffdffbfd70080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040100000 : Winning 30 0x200003 0x20040100000 :=
  nodePacked 15 2 false
    [(0x7adc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xfffffdffbfcf0100, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040400000 : Winning 30 0x200003 0x20040400000 :=
  nodePacked 26 2 false
    [(0x40000000004, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.force 24 27 (.force 12 36 (.force 4 8 (.fork 38 51 55))))))))))),
    (0x1000a00080007a50, .force 3 2 (.force 42 63 (.force 10 58 (.force 15 5 (.force 48 37 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))),
    (0x420, .force 16 31 (.force 3 2 (.force 48 32 (.force 37 15 (.force 33 18 (.force 49 17 (.force 25 13 (.force 24 27 (.force 28 20 (.force 12 36 (.fork 51 38 50))))))))))),
    (0x6bde59ff3b9f0080, .force 3 2 (.force 42 63 (.force 10 58 (.force 5 15 (.force 9 13 (.force 8 11 (.fork 12 4 6))))))),
    (0x8420000000000100, .force 16 31 (.force 3 2 (.force 48 32 (.force 15 37 (.force 5 10 (.force 9 13 (.force 7 11 (.fork 6 4 12)))))))),
    (0x8000, .force 16 31 (.force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 50 51 (.force 38 14 (.force 4 55 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.fork 36 24 39))))))))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.fork 29 17 46)))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000002005000,
     True.intro⟩

public theorem win_200003_20040800000 : Winning 30 0x200003 0x20040800000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xfffffdffbf5f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20041000000 : Winning 30 0x200003 0x20041000000 :=
  nodePacked 15 2 false
    [(0x7bde79debade7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8421842100010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20042000000 : Winning 30 0x200003 0x20042000000 :=
  nodePacked 9 2 false
    [(0x1000000000059dc, .force 42 63 (.force 5 13 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))),
    (0x2020, .force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 32 33 (.force 37 47 (.force 36 39 (.fork 48 16 24)))))))))))),
    (0x4008400, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 5 13 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))))),
    (0xfefffdffb9df0000, .force 3 2 (.force 12 6 (.force 8 4 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20044000000 : Winning 30 0x200003 0x20044000000 :=
  nodePacked 25 2 false
    [(0x7677f9bb0999e6ec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8880044000001110, .force 3 2 (.force 17 29 (.force 33 49 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x4b0020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 3 2 (.force 63 42 (.force 43 23 (.force 29 17 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))))]
    [11, 18, 22, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_c008000008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e000000008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d000000008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_c000008008000,
     True.intro⟩

public theorem win_200003_20048000000 : Winning 30 0x200003 0x20048000000 :=
  nodePacked 15 2 false
    [(0x7bde79deb3de7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 3 2 (.force 63 42 (.force 31 47 (.force 7 11 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))),
    (0x8421842104010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20050000000 : Winning 30 0x200003 0x20050000000 :=
  nodePacked 29 2 false
    [(0x3f77b0bf8dddaeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc0804d4000005110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20060000000 : Winning 30 0x200003 0x20060000000 :=
  nodePacked 48 2 false
    [(0x7bdef0de0bde7bdc, .force 63 42 (.force 53 58 (.force 16 32 (.force 37 5 (.fork 26 15 31))))),
    (0x84200d2000008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x10000, .force 3 2 (.force 63 42 (.force 53 58 (.force 5 37 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))))),
    (0x4000000, .force 32 16 (.force 2 3 (.force 42 63 (.force 37 47 (.force 5 53 (.force 22 62 (.force 7 52 (.force 6 4 (.fork 10 14 15))))))))),
    (0x100000000, .force 3 2 (.force 33 18 (.force 49 17 (.force 63 42 (.force 53 58 (.force 37 5 (.force 25 13 (.force 26 15 (.force 24 27 (.force 12 36 (.fork 51 38 50)))))))))))]
    [28, 31] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_222004000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_2220004000000000,
     True.intro⟩

public theorem win_200003_20080000010 : Winning 30 0x200003 0x20080000010 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xfff0fdf07fd8ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 18 33 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080000020 : Winning 30 0x200003 0x20080000020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xfff0fdf17fd0ffd0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080000400 : Winning 30 0x200003 0x20080000400 :=
  nodePacked 51 2 false
    [(0x7000a000d404c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xfff0fdf17fd0bbb0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080004000 : Winning 30 0x200003 0x20080004000 :=
  nodePacked 51 2 false
    [(0x7777f0bb5dddaeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x88800d4022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080010000 : Winning 30 0x200003 0x20080010000 :=
  nodePacked 51 2 false
    [(0x7777f0bb5ddceeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0x88800d4000001110, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 5 53 (.fork 15 10 26))))))),
    (0x422020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080020000 : Winning 30 0x200003 0x20080020000 :=
  nodePacked 5 2 false
    [(0x3adc, .force 37 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0xfffffdff7fdd4100, .force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11))))),
    (0x8400, .force 2 3 (.force 37 53 (.force 42 63 (.force 47 32 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20090000000 : Winning 30 0x200003 0x20090000000 :=
  nodePacked 29 2 false
    [(0x7f77b0bf4dddeeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x80804d4000001110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200c0000000 : Winning 30 0x200003 0x200c0000000 :=
  nodePacked 29 2 false
    [(0x3f77b0bf1dddaeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc0804d4000005110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100000400 : Winning 30 0x200003 0x20100000400 :=
  nodePacked 17 2 false
    [(0x3000a000d404c, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))),
    (0xfff4fdf0ffd0bbb0, .force 3 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x8000400000000, .force 2 3 (.force 25 29 (.force 42 63 (.force 22 62 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100004000 : Winning 30 0x200003 0x20100004000 :=
  nodePacked 51 2 false
    [(0x3000a000d044c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xfff4fdf0ffd0bbb0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20110000000 : Winning 30 0x200003 0x20110000000 :=
  nodePacked 51 2 false
    [(0x3000a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xfff4fdf0efd0fff0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20140000000 : Winning 30 0x200003 0x20140000000 :=
  nodePacked 15 2 false
    [(0x7bde79de3bde7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8421842084010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20200000400 : Winning 30 0x200003 0x20200000400 :=
  nodePacked 37 2 false
    [(0x7bdef0dc7bde7bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x420000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 2 3 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0x10d0084018000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 3 2 (.force 51 34 (.force 38 12 (.force 4 55 (.force 36 39 (.force 52 20 (.fork 7 6 22))))))))))),
    (0x8000000100000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 15 11 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20200004000 : Winning 30 0x200003 0x20200004000 :=
  nodePacked 37 2 false
    [(0x888c, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x20000000003670, .force 42 63 (.force 32 47 (.force 48 16 (.force 2 3 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0xffdffdddffdf0100, .force 3 2 (.force 5 53 (.force 9 13 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20210000000 : Winning 30 0x200003 0x20210000000 :=
  nodePacked 37 2 false
    [(0x880c, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x20000000003770, .force 42 63 (.force 32 47 (.force 48 16 (.force 2 3 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0xffdffdddefdf4080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20240000000 : Winning 30 0x200003 0x20240000000 :=
  nodePacked 37 2 false
    [(0xc80c, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x20000000003770, .force 42 63 (.force 32 47 (.force 48 16 (.force 2 3 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0xffdffdddbfdf0080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20400000400 : Winning 30 0x200003 0x20400000400 :=
  nodePacked 25 2 false
    [(0x7b77b0bbd9ddeaec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x488414000001110, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 19 28 (.force 31 27 (.force 16 26 (.fork 17 18 29)))))))),
    (0x24020000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x40000000000, .force 17 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 51 35 (.force 22 28 (.force 38 12 (.force 55 4 (.force 63 59 (.fork 23 20 43))))))))))),
    (0x80000000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 29 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x8000000000000000, .force 17 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 51 35 (.force 22 28 (.force 20 23 (.force 60 40 (.force 54 57 (.fork 38 6 12)))))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
