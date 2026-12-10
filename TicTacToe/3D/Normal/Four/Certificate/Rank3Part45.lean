module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_20400000800 : Winning 30 0x200003 0x20400000800 :=
  nodePacked 25 2 false
    [(0x7e77b0bbd9dde6ec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x88094000000110, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x40000001000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 3 2 (.force 15 10 (.force 26 48 (.force 16 31 (.force 24 27 (.force 28 20 (.fork 19 18 22))))))))))),
    (0x400020020000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000000000000000, .force 17 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 51 35 (.force 22 28 (.force 20 23 (.force 60 40 (.force 54 57 (.fork 38 6 12)))))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2008008000008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2000008008008000,
     True.intro⟩

public theorem win_200003_20400001000 : Winning 30 0x200003 0x20400001000 :=
  nodePacked 37 2 false
    [(0x7bde39dadbde6bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x420000000000420, .force 2 3 (.force 42 63 (.force 32 47 (.force 48 16 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0x4008000, .force 5 53 (.force 2 3 (.force 42 63 (.force 47 32 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))))),
    (0x8001c40120010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20400002000 : Winning 30 0x200003 0x20400002000 :=
  nodePacked 37 2 false
    [(0x7bde79db7bde5bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 2 3 (.force 42 63 (.force 32 47 (.force 48 16 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0x4008000, .force 5 53 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0x8401840080010000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20400004000 : Winning 30 0x200003 0x20400004000 :=
  nodePacked 37 2 false
    [(0x888c, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55)))))))),
    (0x24000000043670, .force 2 3 (.force 42 63 (.force 32 47 (.force 48 16 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0xffdbfddbffdb0100, .force 3 2 (.force 5 53 (.force 9 13 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20400008000 : Winning 30 0x200003 0x20400008000 :=
  nodePacked 25 2 false
    [(0x7f77b03bd5dd6eec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x80000000001110, .force 17 29 (.force 33 49 (.force 3 2 (.force 63 42 (.force 18 48 (.force 19 16 (.force 22 28 (.fork 23 20 43)))))))),
    (0x408028020000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8014000000000, .force 17 29 (.force 33 49 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))))),
    (0xc0000000000, .force 17 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 51 35 (.force 22 28 (.force 20 23 (.force 38 12 (.force 54 6 (.fork 60 40 57))))))))))),
    (0x8000000000000000, .force 17 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 51 35 (.force 22 28 (.force 20 23 (.force 60 40 (.force 54 57 (.fork 38 6 12)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20401000000 : Winning 30 0x200003 0x20401000000 :=
  nodePacked 12 2 false
    [(0x400000004ee6c, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xfffbfdfbfedb0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20402000000 : Winning 30 0x200003 0x20402000000 :=
  nodePacked 9 2 false
    [(0x1040000000459dc, .force 42 63 (.force 5 13 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))),
    (0x4008400, .force 2 3 (.force 5 13 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))),
    (0x2000, .force 3 2 (.force 12 6 (.force 8 4 (.force 42 63 (.force 10 11 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37))))))))),
    (0xfefbfdfbf9db0000, .force 3 2 (.force 12 6 (.force 8 4 (.force 10 11 (.fork 5 13 15)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200051_14000400020,
     True.intro⟩

public theorem win_200003_20404000000 : Winning 30 0x200003 0x20404000000 :=
  nodePacked 25 2 false
    [(0x7a77b0bbd9dde2ec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x80000000001110, .force 17 29 (.force 33 49 (.force 3 2 (.force 63 42 (.force 18 48 (.force 19 16 (.force 22 28 (.fork 23 20 43)))))))),
    (0x8000000000400, .force 17 29 (.force 49 33 (.force 37 13 (.force 2 3 (.force 42 63 (.force 32 47 (.force 22 62 (.force 19 28 (.fork 16 18 48))))))))),
    (0x400494020020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x40000000000, .force 17 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 51 35 (.force 22 28 (.force 20 23 (.force 38 12 (.force 54 6 (.fork 60 40 57))))))))))),
    (0x8000000000000000, .force 17 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 51 35 (.force 22 28 (.force 20 23 (.force 60 40 (.force 54 57 (.fork 38 6 12)))))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2008008000008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2008000008008000,
     True.intro⟩

public theorem win_200003_20408000000 : Winning 30 0x200003 0x20408000000 :=
  nodePacked 15 2 false
    [(0x7bde79daf3de7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 3 2 (.force 63 42 (.force 31 47 (.force 7 11 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))),
    (0x8421842104010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20410000000 : Winning 30 0x200003 0x20410000000 :=
  nodePacked 12 2 false
    [(0x7777b9bbcdddeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20420000000 : Winning 30 0x200003 0x20420000000 :=
  nodePacked 15 2 false
    [(0x7bde79db5bde7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8421842080010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20440000000 : Winning 30 0x200003 0x20440000000 :=
  nodePacked 12 2 false
    [(0x7777b9bb9dddeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20480000000 : Winning 30 0x200003 0x20480000000 :=
  nodePacked 37 2 false
    [(0x7bde79da7bde7bdc, .force 5 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x421000104010420, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 8 12 (.force 25 59 (.force 49 13 (.fork 17 29 33))))))))))),
    (0x8000840000008000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 36 39 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20800004000 : Winning 30 0x200003 0x20800004000 :=
  nodePacked 38 2 false
    [(0x7d77b9b3fdddacec, .force 4 55 (.force 12 8 (.force 51 25 (.force 42 63 (.fork 34 17 46))))),
    (0x80000000000010, .force 2 3 (.force 42 63 (.force 34 46 (.force 51 17 (.force 18 50 (.force 22 62 (.force 30 26 (.force 54 6 (.force 60 57 (.fork 20 23 40)))))))))),
    (0x200000402021300, .force 4 55 (.force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 7 5 (.force 52 37 (.fork 20 23 36)))))))),
    (0x8008440000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20810000000 : Winning 30 0x200003 0x20810000000 :=
  nodePacked 38 2 false
    [(0x7777b9b3edddeeec, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x880000002021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8008440400000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20840000000 : Winning 30 0x200003 0x20840000000 :=
  nodePacked 38 2 false
    [(0x7d77b9b3bdddecec, .force 4 55 (.force 12 8 (.force 51 25 (.force 42 63 (.fork 34 17 46))))),
    (0x280000002021310, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8008440400000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_21000004000 : Winning 30 0x200003 0x21000004000 :=
  nodePacked 51 2 false
    [(0x77f7b9abddddaeec, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800440022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x4400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_21010000000 : Winning 30 0x200003 0x21010000000 :=
  nodePacked 51 2 false
    [(0x7f77b9abcdddeeec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080444022000110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400021000, .force 63 42 (.force 59 55 (.force 3 2 (.force 43 23 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_21040000000 : Winning 30 0x200003 0x21040000000 :=
  nodePacked 15 2 false
    [(0x7bde79cebbde7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x1000000000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8420842104010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_22000004000 : Winning 30 0x200003 0x22000004000 :=
  nodePacked 33 2 false
    [(0x51009000d044c, .force 42 63 (.force 17 49 (.force 25 29 (.force 8 59 (.force 51 34 (.fork 12 4 38)))))),
    (0xfff0ed90ffd0bbb0, .force 3 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))),
    (0x2000000020000, .force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 8 9 (.force 25 59 (.force 24 27 (.fork 12 4 36)))))))))))),
    (0x8004400000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 17 49 (.force 25 29 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_22010000000 : Winning 30 0x200003 0x22010000000 :=
  nodePacked 33 2 false
    [(0x51009011d000c, .force 42 63 (.force 17 49 (.force 25 29 (.force 8 59 (.force 51 34 (.fork 12 4 38)))))),
    (0xfff0ed90eec0fff0, .force 3 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))),
    (0x2000000020000, .force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 8 9 (.force 25 59 (.force 24 27 (.fork 12 4 36)))))))))))),
    (0x4400000000, .force 17 49 (.force 3 2 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))))),
    (0x8000000000000, .force 17 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 8 9 (.fork 25 29 59)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_22040000000 : Winning 30 0x200003 0x22040000000 :=
  nodePacked 33 2 false
    [(0x51009044d000c, .force 42 63 (.force 17 49 (.force 25 29 (.force 8 59 (.force 51 34 (.fork 12 4 38)))))),
    (0xfff0ed90bb90fff0, .force 3 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))),
    (0x2000000020000, .force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 8 9 (.force 25 59 (.force 24 27 (.fork 12 4 36)))))))))))),
    (0x8004400000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 17 49 (.force 25 29 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_24000004000 : Winning 30 0x200003 0x24000004000 :=
  nodePacked 26 2 false
    [(0x7bde69967bde0fdc, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842084000000b020, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25)))))))),
    (0x2100010000, .force 3 2 (.force 42 63 (.force 10 58 (.force 5 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))),
    (0x80000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 30 18 (.force 10 58 (.force 15 5 (.force 60 45 (.fork 20 23 40)))))))),
    (0x1000000000000, .force 31 16 (.force 3 2 (.force 63 42 (.force 15 47 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_1208000040000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_1048000040000000,
     True.intro⟩

public theorem win_200003_24010000000 : Winning 30 0x200003 0x24010000000 :=
  nodePacked 37 2 false
    [(0x7bde6996ebde7bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 2 3 (.force 42 63 (.force 8 59 (.force 22 62 (.force 7 52 (.fork 4 6 12))))))))),
    (0x8401840104010000, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8008001008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000009008000,
     True.intro⟩

public theorem win_200003_24040000000 : Winning 30 0x200003 0x24040000000 :=
  nodePacked 37 2 false
    [(0x7bde6996bbde7bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 2 3 (.force 42 63 (.force 8 59 (.force 22 62 (.force 7 52 (.fork 4 6 12))))))))),
    (0x8401840104010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_108008000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_108000008008000,
     True.intro⟩

public theorem win_200003_28000004000 : Winning 30 0x200003 0x28000004000 :=
  nodePacked 51 2 false
    [(0x77f7b93bddddaeec, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800444022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 55 59 (.force 19 35 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_28010000000 : Winning 30 0x200003 0x28010000000 :=
  nodePacked 48 2 false
    [(0x7bfe795e0bde7bdc, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x84008420e4000420, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100018000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_28040000000 : Winning 30 0x200003 0x28040000000 :=
  nodePacked 15 2 false
    [(0x7bde795f3bde7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 63 42 (.force 31 47 (.force 7 11 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))),
    (0x8421842084010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_30000000010 : Winning 30 0x200003 0x30000000010 :=
  nodePacked 17 2 false
    [(0x80000008000d000c, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.fork 51 34 50))))))),
    (0x7bd0f8f1ffd0ffe0, .force 42 63 (.force 3 2 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))),
    (0x423000200000000, .force 42 63 (.force 25 29 (.force 2 3 (.force 22 62 (.force 19 28 (.force 18 16 (.fork 34 50 51))))))),
    (0xc000400000000, .force 2 3 (.force 33 49 (.force 25 29 (.force 42 63 (.force 22 62 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_70000010000,
     True.intro⟩

public theorem win_200003_30000000020 : Winning 30 0x200003 0x30000000020 :=
  nodePacked 17 2 false
    [(0x77f7b8bbddddeecc, .force 42 63 (.force 51 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800404022001110, .force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35))))),
    (0x8000400000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 2 3 (.force 42 63 (.force 32 47 (.force 22 62 (.force 19 28 (.fork 16 18 48)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_70000020000,
     True.intro⟩

public theorem win_200003_30000000400 : Winning 30 0x200003 0x30000000400 :=
  nodePacked 26 2 false
    [(0x7bde60ce7bde7bdc, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x421103100000020, .force 16 31 (.force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 17 19 (.fork 34 50 51))))))),
    (0x800080008000, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 34 50 (.force 17 51 (.force 19 16 (.fork 25 28 29)))))))),
    (0x10000, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 18 30 (.force 34 50 (.force 17 51 (.force 25 29 (.force 49 33 (.force 37 13 (.force 7 52 (.force 55 39 (.fork 38 4 46))))))))))))),
    (0x80000000000, .force 42 63 (.force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))),
    (0x8000000000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8088000080000000,
     True.intro⟩

public theorem win_200003_30000004000 : Winning 30 0x200003 0x30000004000 :=
  nodePacked 5 2 false
    [(0x7bde78de7bde3bdc, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x8400, .force 42 63 (.force 37 53 (.force 47 32 (.force 2 3 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))))),
    (0x8421802184010000, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_70000004000,
     True.intro⟩

public theorem win_200003_30010000000 : Winning 30 0x200003 0x30010000000 :=
  nodePacked 17 2 false
    [(0x3080b0005000c, .force 42 63 (.force 25 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0xfff4f0f0efd8fff0, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x8000400000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_10070000000000,
     True.intro⟩

public theorem win_200003_40000000018 : Winning 30 0x200003 0x40000000018 :=
  nodePacked 17 2 false
    [(0xddfc79dcddd9ddc4, .force 49 33 (.force 25 29 (.force 41 61 (.force 13 37 (.fork 9 5 57))))),
    (0x3002300040020, .force 51 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.force 20 40 (.force 22 23 (.force 28 19 (.fork 12 38 44))))))))),
    (0x200820000000200, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 5 53 (.fork 15 10 26))))))),
    (0x22002000, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 61 41 (.force 57 53 (.force 60 54 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52))))))))))),
    (0x2000000000000000, .force 49 33 (.force 51 34 (.force 25 29 (.force 13 37 (.force 5 9 (.force 15 10 (.fork 12 14 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000000028 : Winning 30 0x200003 0x40000000028 :=
  nodePacked 17 2 false
    [(0x7002b0405c884, .force 51 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.force 20 40 (.force 22 23 (.force 28 19 (.fork 12 38 44))))))))),
    (0xdff09b9059d80750, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0x200000001000, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 61 41 (.force 57 53 (.force 60 54 (.force 52 56 (.force 22 7 (.fork 20 23 40))))))))))),
    (0xa2002000, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 61 41 (.force 57 53 (.force 60 54 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52))))))))))),
    (0x2000000000000000, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.force 54 52 (.force 6 22 (.force 57 60 (.force 41 9 (.force 44 35 (.force 36 40 (.fork 37 13 39))))))))))))))))]
    [34, 38, 46, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_40000020408,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_40004020008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_400040000020008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_40000028008,
     True.intro⟩

public theorem win_200003_40000000030 : Winning 30 0x200003 0x40000000030 :=
  nodePacked 25 2 false
    [(0x4003000b00050004, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))),
    (0xbff4fbf0dd98ff00, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x420020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.force 9 57 (.force 51 35 (.fork 12 6 38))))))),
    (0x8000000000000, .force 17 29 (.force 33 49 (.force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.fork 18 16 48)))))))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8010000000100010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000001000100010,
     True.intro⟩

public theorem win_200003_40000000050 : Winning 30 0x200003 0x40000000050 :=
  nodePacked 5 2 false
    [(0xddddd9dddddddd8c, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x200222022200, .force 15 10 (.force 37 53 (.force 26 48 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))),
    (0x2000000000, .force 3 2 (.force 9 13 (.force 10 15 (.force 41 61 (.force 22 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 17 29 34))))))))),
    (0x20000000000, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))),
    (0x222000000000000, .force 3 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))))),
    (0x2000000000000000, .force 3 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000000060 : Winning 30 0x200003 0x40000000060 :=
  nodePacked 4 2 false
    [(0x100012001040000c, .force 12 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 36 39 (.force 48 24 (.force 16 32 (.fork 26 15 31)))))))))),
    (0xc77fe9b7ed9fee80, .force 41 61 (.force 12 8 (.force 38 55 (.force 44 35 (.force 60 28 (.fork 3 2 22)))))),
    (0x800004002001100, .force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 37 7 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 48 16 18))))))))))),
    (0x2000000800000000, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 3 2 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44)))))))))),
    (0x80000000000000, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 12 8 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000000090 : Winning 30 0x200003 0x40000000090 :=
  nodePacked 5 2 false
    [(0xd7ddd9ddfddddc4c, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x800000002022300, .force 3 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x220200000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))),
    (0x22002000000000, .force 3 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.fork 25 17 57))))))))),
    (0x2000000000000000, .force 3 2 (.force 13 9 (.force 15 10 (.force 37 53 (.force 49 25 (.force 33 17 (.fork 48 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400000000a0 : Winning 30 0x200003 0x400000000a0 :=
  nodePacked 4 2 false
    [(0x400000000040000c, .force 12 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 33 49 (.force 41 61 (.force 35 44 (.force 32 34 (.force 48 16 (.force 36 24 (.fork 37 39 45))))))))))),
    (0x9040000000000340, .force 3 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29))))))),
    (0x800000002000c00, .force 3 2 (.force 38 55 (.force 41 61 (.force 22 60 (.force 6 54 (.fork 12 8 9)))))),
    (0x1000, .force 3 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x73ff9bffd9fe000, .force 3 2 (.force 12 8 (.force 6 9 (.force 41 61 (.force 22 60 (.fork 38 54 55)))))),
    (0x80004000000000, .force 3 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 22 60 (.force 23 20 (.force 25 57 (.force 29 17 (.fork 63 43 46))))))))),
    (0x2000020000000000, .force 12 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 25 51 (.force 29 17 (.force 22 54 (.force 23 20 (.fork 63 43 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000000104 : Winning 30 0x200003 0x40000000104 :=
  nodePacked 25 3 false
    [(0x9dddd9dddd9dded8, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x22002200000020, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x2000, .force 17 29 (.force 49 33 (.force 61 41 (.force 53 57 (.force 51 34 (.force 38 12 (.force 55 4 (.force 63 59 (.fork 48 50 58))))))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 50 48 (.force 38 12 (.force 4 55 (.force 35 44 (.force 26 14 (.force 16 31 (.fork 19 3 18))))))))))))),
    (0x2200220000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 50 48 (.force 38 12 (.force 4 55 (.force 26 14 (.force 16 31 (.force 24 27 (.force 28 20 (.fork 19 18 22)))))))))))]
    [17, 22, 62] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8020000000800002,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8021000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8420000000800000,
     True.intro⟩

public theorem win_200003_40000000110 : Winning 30 0x200003 0x40000000110 :=
  nodePacked 25 2 false
    [(0xddfdd9dddddddccc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000000120 : Winning 30 0x200003 0x40000000120 :=
  nodePacked 25 2 false
    [(0x4003000b00050004, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))),
    (0xbff4fbf0dd98fed0, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x420020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x8000000000000, .force 17 29 (.force 33 49 (.force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.fork 18 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000000210 : Winning 30 0x200003 0x40000000210 :=
  nodePacked 17 2 false
    [(0x4009000d0045000c, .force 25 29 (.force 61 41 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0xbff4fbf0ff98fde0, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x2000200000000, .force 3 2 (.force 51 34 (.force 35 19 (.force 41 61 (.force 38 44 (.fork 25 12 29))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000000220 : Winning 30 0x200003 0x40000000220 :=
  nodePacked 25 2 false
    [(0x10004, .force 17 29 (.force 49 33 (.force 61 41 (.force 53 57 (.force 51 34 (.force 38 12 (.force 55 4 (.force 63 59 (.fork 48 50 58))))))))),
    (0x80008, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))),
    (0xfff0fbf0ddd0fdd0, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x3000220060000, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 63 43 (.force 19 28 (.force 51 35 (.force 55 59 (.fork 38 4 12))))))))),
    (0xc000d00000000, .force 17 29 (.force 33 49 (.force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.fork 18 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000000410 : Winning 30 0x200003 0x40000000410 :=
  nodePacked 26 2 false
    [(0x51100000404040cc, .force 41 61 (.force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))))),
    (0x1202200008820, .force 16 31 (.force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30)))))))),
    (0x8eeed9ddbb9f3300, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x2000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000000420 : Winning 30 0x200003 0x40000000420 :=
  nodePacked 26 2 false
    [(0x100000000400804, .force 16 31 (.force 48 32 (.force 37 15 (.force 41 61 (.force 33 45 (.force 17 49 (.fork 18 3 19))))))),
    (0x8, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0xceee79de7b9ef0d0, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.fork 3 2 22)))))),
    (0x10800180010300, .force 3 2 (.force 41 61 (.force 22 60 (.force 18 30 (.force 48 33 (.force 11 56 (.fork 15 7 37))))))),
    (0x1002000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))))),
    (0x1000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 37 15 (.force 49 13 (.fork 51 34 50))))))))),
    (0x2000000000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000000480 : Winning 30 0x200003 0x40000000480 :=
  nodePacked 26 2 false
    [(0x4000000071dc404c, .force 16 31 (.force 48 32 (.force 41 61 (.force 11 56 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x7fff9ff0002ba30, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))))),
    (0xb800020008000100, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25)))))))),
    (0x82010000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 18 30 (.force 48 33 (.force 63 43 (.force 53 58 (.fork 37 5 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000000500 : Winning 30 0x200003 0x40000000500 :=
  nodePacked 25 2 false
    [(0xd9ddf9ddd9ddd0dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2220022000002020, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [9, 11, 26, 58] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8080000000800080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8080008000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8088000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8880000000800000,
     True.intro⟩

public theorem win_200003_40000000600 : Winning 30 0x200003 0x40000000600 :=
  nodePacked 26 2 false
    [(0x100000004000000c, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 53 5 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))))),
    (0x4ffe59dc1bda50f0, .force 16 31 (.force 48 32 (.force 37 15 (.force 41 61 (.force 33 45 (.fork 3 2 18)))))),
    (0x80008001a0052000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x1202200008000, .force 16 31 (.force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30)))))))),
    (0x2000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))]
    [8, 11] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000000080880000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000000088080000,
     True.intro⟩

public theorem win_200003_40000000810 : Winning 30 0x200003 0x40000000810 :=
  nodePacked 25 2 false
    [(0xddfdd9ddddddd5cc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000000820 : Winning 30 0x200003 0x40000000820 :=
  nodePacked 17 2 false
    [(0x4003000b00050004, .force 25 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 25 29 (.force 37 13 (.force 38 12 (.force 39 36 (.fork 15 26 27))))))))),
    (0xbff4fbf0ff98f7d0, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x8000400000000, .force 33 49 (.force 25 29 (.force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.fork 18 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000000c00 : Winning 30 0x200003 0x40000000c00 :=
  nodePacked 26 2 false
    [(0x5800000059dc4044, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 53 5 (.force 49 57 (.force 17 33 (.fork 25 13 29)))))))),
    (0x7fff9ff2000b0b0, .force 16 31 (.force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30)))))))),
    (0x82030000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 18 30 (.force 48 33 (.force 63 43 (.force 53 58 (.fork 37 5 15))))))))),
    (0xa000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))]
    [3, 8, 9] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_800000008a000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000000088800000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000000088080000,
     True.intro⟩

public theorem win_200003_40000001010 : Winning 30 0x200003 0x40000001010 :=
  nodePacked 25 2 false
    [(0xdfddd0dfddddcdcc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20202b2000002220, .force 17 29 (.force 51 34 (.force 33 49 (.force 3 2 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 28 19 (.force 20 23 (.force 16 24 (.force 48 32 (.force 18 33 (.fork 26 30 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000001020 : Winning 30 0x200003 0x40000001020 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 24 8 (.force 25 27 (.force 17 29 (.force 33 49 (.fork 37 15 45))))))))))),
    (0xbff4fbf0ff90efd0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 33 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400a000e000e0000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000002004 : Winning 30 0x200003 0x40000002004 :=
  nodePacked 22 3 false
    [(0xcffff8ffff0fdff0, .force 20 23 (.force 60 40 (.fork 41 3 61)))]
    [3, 20, 23, 40, 41, 60, 61] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_221001_8000000022040000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_221001_8000000020040010,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_221001_8000000020040100,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_221001_8080000020040000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_221001_8008000020040000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_221001_8000004020040000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_221001_8000000420040000,
     True.intro⟩

public theorem win_200003_40000002010 : Winning 30 0x200003 0x40000002010 :=
  nodePacked 48 2 false
    [(0x400000000040000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0xbff4fbf0ff90dfe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0xa000e000e0000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 3 2 (.fork 60 22 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000002020 : Winning 30 0x200003 0x40000002020 :=
  nodePacked 51 2 false
    [(0x400000000048000c, .force 17 34 (.force 49 33 (.force 25 29 (.force 38 12 (.force 55 4 (.force 61 41 (.force 53 57 (.force 63 59 (.fork 48 50 58))))))))),
    (0xbff4bbb0ff90dfd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3404700070000, .force 3 2 (.force 19 35 (.force 41 61 (.force 22 60 (.force 23 20 (.force 27 31 (.force 39 15 (.force 55 7 (.fork 63 43 59))))))))),
    (0x800000000, .force 41 61 (.force 17 34 (.force 33 49 (.force 25 29 (.force 45 37 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000002400 : Winning 30 0x200003 0x40000002400 :=
  nodePacked 26 2 false
    [(0x110020002040080c, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 53 5 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0xceee59de5b9ed0f0, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.fork 3 2 22)))))),
    (0x10800180010300, .force 3 2 (.force 41 61 (.force 22 60 (.force 18 30 (.force 11 56 (.force 48 33 (.fork 15 7 37))))))),
    (0x1002000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 27 (.force 30 18 (.fork 28 25 29)))))))),
    (0x2000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000004010 : Winning 30 0x200003 0x40000004010 :=
  nodePacked 25 2 false
    [(0xddfdd9dddddd9dcc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000004020 : Winning 30 0x200003 0x40000004020 :=
  nodePacked 25 2 false
    [(0x8000c, .force 61 41 (.force 17 29 (.force 49 33 (.force 53 57 (.force 51 34 (.force 38 12 (.force 55 4 (.force 63 59 (.fork 48 50 58))))))))),
    (0xfff0fbf0ddd0bfd0, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x3000320070000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57))))))),
    (0xc000c00000000, .force 17 29 (.force 33 49 (.force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.fork 18 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000004080 : Winning 30 0x200003 0x40000004080 :=
  nodePacked 25 2 false
    [(0xddfdd9dddddd9d5c, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000004100 : Winning 30 0x200003 0x40000004100 :=
  nodePacked 25 2 false
    [(0xddddf9dddddd9cdc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2220022000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000004200 : Winning 30 0x200003 0x40000004200 :=
  nodePacked 25 2 false
    [(0xddddd9dddddd0ddc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x222022200000b020, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 28 (.force 51 35 (.force 63 43 (.force 55 59 (.fork 38 4 12)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
