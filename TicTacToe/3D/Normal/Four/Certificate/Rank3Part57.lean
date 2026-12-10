module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_10000080400000 : Winning 30 0x200003 0x10000080400000 :=
  nodePacked 37 2 false
    [(0xcdcdfddd5d9ddfd4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x3202020222022008, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20000000000020, .force 42 63 (.force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 32 16 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10020010000000 : Winning 30 0x200003 0x10020010000000 :=
  nodePacked 15 2 false
    [(0x7b0e79deebde7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x84e1842104010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10020020000000 : Winning 30 0x200003 0x10020020000000 :=
  nodePacked 15 2 false
    [(0x7fce70de5bde7bdc, .force 63 42 (.force 31 47 (.force 5 10 (.force 26 16 (.fork 37 48 53))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x80218d2180010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10020040000000 : Winning 30 0x200003 0x10020040000000 :=
  nodePacked 15 2 false
    [(0x7adc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xffeffdffbfdf0100, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10020080000000 : Winning 30 0x200003 0x10020080000000 :=
  nodePacked 51 2 false
    [(0x7100a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xffe0edb17fd0fff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x4400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10040010000000 : Winning 30 0x200003 0x10040010000000 :=
  nodePacked 15 2 false
    [(0x40000000004058dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x400000004002620, .force 3 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47))))))))),
    (0xbbeffbffeb9f0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10040020000000 : Winning 30 0x200003 0x10040020000000 :=
  nodePacked 48 2 false
    [(0x400000000040000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))))),
    (0xbfe4fbf0df90fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0xa000e000e0000, .force 41 61 (.force 16 32 (.force 26 31 (.force 11 56 (.force 3 2 (.fork 15 7 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10040040000000 : Winning 30 0x200003 0x10040040000000 :=
  nodePacked 12 2 false
    [(0x400000000040064c, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 36 39 (.force 53 5 (.fork 61 41 57))))))))),
    (0x100010a9b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0xbfeffbefbf8f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10040080000000 : Winning 30 0x200003 0x10040080000000 :=
  nodePacked 12 2 false
    [(0x400000000040464c, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 36 39 (.force 53 5 (.fork 61 41 57))))))))),
    (0x800080000000a930, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x3fef7bff7f9f0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10080010000000 : Winning 30 0x200003 0x10080010000000 :=
  nodePacked 25 2 false
    [(0xdfcdd0dfcddddddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022232000002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x40020020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10080020000000 : Winning 30 0x200003 0x10080020000000 :=
  nodePacked 37 2 false
    [(0xdf0dd5dddddddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0xe0000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10080040000000 : Winning 30 0x200003 0x10080040000000 :=
  nodePacked 37 2 false
    [(0xdf0dd5ddbddddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x20c2220202022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10080080000000 : Winning 30 0x200003 0x10080080000000 :=
  nodePacked 37 2 false
    [(0xdfcdd5dd5ddddddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10100000000004 : Winning 30 0x200003 0x10100000000004 :=
  nodePacked 25 3 false
    [(0xddcdedddddddddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10100000000008 : Winning 30 0x200003 0x10100000000008 :=
  nodePacked 25 2 false
    [(0xddcdedddddddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10100000100000 : Winning 30 0x200003 0x10100000100000 :=
  nodePacked 4 2 false
    [(0x7f07abbfddcdeeec, .force 12 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x68000022021100, .force 3 2 (.force 63 42 (.force 23 43 (.force 55 38 (.force 7 39 (.force 15 11 (.fork 5 6 10))))))),
    (0x8080444000000000, .force 3 2 (.force 12 8 (.force 9 6 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10100000400000 : Winning 30 0x200003 0x10100000400000 :=
  nodePacked 37 2 false
    [(0xc401040184018004, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x3bceebde7b9e7fd8, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10120000000000 : Winning 30 0x200003 0x10120000000000 :=
  nodePacked 38 2 false
    [(0x7767e0abddcdeeec, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x808011022121110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0xc0400000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 9 6 (.fork 13 5 37)))))))),
    (0x80000000000000, .force 2 3 (.force 42 63 (.force 34 46 (.force 50 18 (.force 22 62 (.force 14 26 (.fork 6 10 54))))))),
    (0x8000000000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 51 25 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10140000000000 : Winning 30 0x200003 0x10140000000000 :=
  nodePacked 48 2 false
    [(0x400400060044000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 24 27 (.force 29 17 (.fork 61 41 45))))))))),
    (0xbfe0ebf0ff98fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xa000900030000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10180000000000 : Winning 30 0x200003 0x10180000000000 :=
  nodePacked 37 2 false
    [(0xdf0dc5ddfddddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0xe0000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10200000000008 : Winning 30 0x200003 0x10200000000008 :=
  nodePacked 51 2 false
    [(0x7767dbabddcdeee4, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880045000101110, .force 41 61 (.force 17 34 (.force 49 33 (.force 25 29 (.force 13 37 (.fork 9 5 57)))))),
    (0x422020000, .force 61 41 (.force 63 42 (.force 60 62 (.force 57 54 (.force 53 49 (.force 59 55 (.fork 58 48 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10220000000000 : Winning 30 0x200003 0x10220000000000 :=
  nodePacked 37 2 false
    [(0x800c, .force 63 42 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))))),
    (0x30e0000060003f70, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xcf0fdddf9fdf4080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10280000000000 : Winning 30 0x200003 0x10280000000000 :=
  nodePacked 15 2 false
    [(0x2000000020003adc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xdfefd7ffdfdf4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10400000000004 : Winning 30 0x200003 0x10400000000004 :=
  nodePacked 37 3 false
    [(0xddcdbddddddddfd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 40 43 (.force 44 36 (.force 35 38 (.fork 33 34 45))))))),
    (0x2202020222022000, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10400000000008 : Winning 30 0x200003 0x10400000000008 :=
  nodePacked 25 2 false
    [(0x77e7b3bbdd5deee4, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x88080c4400801110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 42 63 (.force 8 59 (.fork 10 11 15)))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10400000100000 : Winning 30 0x200003 0x10400000100000 :=
  nodePacked 4 2 false
    [(0x444c, .force 12 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37)))))))),
    (0xddc59dbbddcd88a0, .force 3 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38))))))),
    (0x1300, .force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.force 19 51 (.force 63 42 (.force 23 43 (.force 31 27 (.force 16 26 (.force 18 17 (.fork 48 32 33))))))))))),
    (0x22a200420022000, .force 12 8 (.force 3 2 (.force 9 6 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55))))))),
    (0x2000024002000000, .force 12 8 (.force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10400000400000 : Winning 30 0x200003 0x10400000400000 :=
  nodePacked 37 2 false
    [(0xcdcdbddddd9ddfd4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x3202020222022008, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10420000000000 : Winning 30 0x200003 0x10420000000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 42 63 (.force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xffefbdffffdf0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10440000000000 : Winning 30 0x200003 0x10440000000000 :=
  nodePacked 38 2 false
    [(0x40000c, .force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))))),
    (0x18e0000010000110, .force 41 61 (.force 35 44 (.force 3 2 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))),
    (0xc70fa9b7ed9feee0, .force 41 61 (.force 4 55 (.force 12 8 (.force 44 35 (.force 60 28 (.fork 3 2 22)))))),
    (0x1000, .force 55 4 (.force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 63 59 (.force 23 43 (.fork 22 20 60)))))))),
    (0x100802000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 6 54 (.force 12 9 (.fork 4 8 55)))))),
    (0x2000020000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 5 7 (.force 25 51 (.force 17 29 (.force 49 33 (.fork 37 13 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10480000000000 : Winning 30 0x200003 0x10480000000000 :=
  nodePacked 37 2 false
    [(0xddcdb0dddddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20040000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202030222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10800000000004 : Winning 30 0x200003 0x10800000000004 :=
  nodePacked 25 3 false
    [(0xddcd7ddddddddfd8, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10800000000008 : Winning 30 0x200003 0x10800000000008 :=
  nodePacked 25 2 false
    [(0xddcd7dddddddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10800000100000 : Winning 30 0x200003 0x10800000100000 :=
  nodePacked 4 2 false
    [(0x77073bbfddcdeeec, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x20001100, .force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))),
    (0x8e8004002020000, .force 3 2 (.force 12 8 (.force 9 6 (.force 13 5 (.force 61 41 (.force 29 45 (.fork 63 42 46))))))),
    (0x8000440000000000, .force 12 8 (.force 3 2 (.force 9 6 (.force 5 13 (.force 41 61 (.force 25 57 (.fork 38 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10800000400000 : Winning 30 0x200003 0x10800000400000 :=
  nodePacked 37 2 false
    [(0xc401040184018004, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x3bce7bde7b9e7fd8, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10820000000000 : Winning 30 0x200003 0x10820000000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xffe07df0ffd8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10840000000000 : Winning 30 0x200003 0x10840000000000 :=
  nodePacked 37 2 false
    [(0xddcd70dddddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2000, .force 5 53 (.force 15 10 (.force 26 48 (.force 3 2 (.force 11 7 (.fork 41 56 61)))))),
    (0x22020b0222020000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10880000000000 : Winning 30 0x200003 0x10880000000000 :=
  nodePacked 35 2 false
    [(0x570701b3fdddeeec, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))))),
    (0x88a0544000001110, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))),
    (0x8000402020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 38 44 (.force 4 55 (.force 12 8 (.fork 6 9 54))))))),
    (0x2040220000000000, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000020000004 : Winning 30 0x200003 0x20000020000004 :=
  nodePacked 26 3 false
    [(0x7bde7bde0bde7bd8, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x18021d0018020, .force 41 61 (.force 56 11 (.force 42 63 (.force 58 10 (.force 40 43 (.force 8 24 (.fork 59 25 57))))))),
    (0x8400040000000400, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 22 3 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000040000004 : Winning 30 0x200003 0x20000040000004 :=
  nodePacked 25 3 false
    [(0xddddfddd0dddddd8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022290002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000040000008 : Winning 30 0x200003 0x20000040000008 :=
  nodePacked 25 2 false
    [(0x77d7bbbb0dddeee4, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0xb0020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000040100000 : Winning 30 0x200003 0x20000040100000 :=
  nodePacked 25 2 false
    [(0xddddfddd0dcddddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022290002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000040400000 : Winning 30 0x200003 0x20000040400000 :=
  nodePacked 26 2 false
    [(0x7bde7bde0b9e7bdc, .force 16 31 (.force 48 32 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8400000000000420, .force 3 2 (.force 41 61 (.force 11 56 (.force 16 31 (.force 48 32 (.fork 15 7 37)))))),
    (0x8000, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 63))))))),
    (0x18001b0010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))),
    (0x2000000000, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 42 63 (.force 40 43 (.fork 60 20 52))))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 41 61 (.force 56 11 (.force 60 52 (.force 33 45 (.fork 3 2 18))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000080000004 : Winning 30 0x200003 0x20000080000004 :=
  nodePacked 25 3 false
    [(0xddddfddd0dddddd8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022250002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020040000000 : Winning 30 0x200003 0x20020040000000 :=
  nodePacked 51 2 false
    [(0x7757f0bb9dddeeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0x88800d0022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x4400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040040000000 : Winning 30 0x200003 0x20040040000000 :=
  nodePacked 12 2 false
    [(0x400000000040000c, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37)))))))),
    (0x110, .force 41 61 (.force 3 2 (.force 6 9 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0xee60, .force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.force 3 2 (.fork 51 19 25)))))),
    (0xbfdffbffbf9f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080040000000 : Winning 30 0x200003 0x20080040000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xffdff7ffbfdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100000000004 : Winning 30 0x200003 0x20100000000004 :=
  nodePacked 25 3 false
    [(0xddddedddddddddd8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20200000000004 : Winning 30 0x200003 0x20200000000004 :=
  nodePacked 25 3 false
    [(0xddddddddddddddd8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20400000000004 : Winning 30 0x200003 0x20400000000004 :=
  nodePacked 26 3 false
    [(0x7bde3bde7bde7bd8, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8400842000008420, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x1000180010000, .force 42 63 (.force 58 10 (.force 41 61 (.force 40 43 (.force 56 11 (.force 8 24 (.fork 59 25 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20800000000004 : Winning 30 0x200003 0x20800000000004 :=
  nodePacked 25 3 false
    [(0xdddd5dddddddddd8, .force 17 29 (.force 49 33 (.force 41 61 (.force 9 57 (.fork 13 5 37))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000040000004 : Winning 30 0x200003 0x40000040000004 :=
  nodePacked 25 3 false
    [(0xddbdfddd0dddddd8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022290002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000040000008 : Winning 30 0x200003 0x40000040000008 :=
  nodePacked 25 2 false
    [(0xcf9ddddf9d9d5dd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x302222200040a220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000040100000 : Winning 30 0x200003 0x40000040100000 :=
  nodePacked 25 2 false
    [(0xddbdfddd0dcddddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022290002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000040400000 : Winning 30 0x200003 0x40000040400000 :=
  nodePacked 26 2 false
    [(0x4000040000000004, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))))),
    (0x3f9e7b9f3b9e7b98, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x21000000000420, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x2000008000, .force 16 31 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x8000800080010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))]
    [6, 38] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_100010005000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_1000100000005000,
     True.intro⟩

public theorem win_200003_40000080000004 : Winning 30 0x200003 0x40000080000004 :=
  nodePacked 25 3 false
    [(0xdf9ddddf5dddddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000080000008 : Winning 30 0x200003 0x40000080000008 :=
  nodePacked 25 2 false
    [(0x7f37bbbb5dddeee4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444400001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000080100000 : Winning 30 0x200003 0x40000080100000 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 17 34 (.force 25 29 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0xffb0fff17fc0fff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000080400000 : Winning 30 0x200003 0x40000080400000 :=
  nodePacked 38 2 false
    [(0x4000040000000004, .force 4 55 (.force 61 41 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))),
    (0x3737fbbb5d9defe8, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x8880000000000010, .force 41 61 (.force 35 44 (.force 3 2 (.force 51 19 (.force 25 12 (.fork 17 29 34)))))),
    (0x420021000, .force 55 4 (.force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 63 42 59)))))),
    (0x8000002000000, .force 4 55 (.force 3 2 (.force 61 41 (.force 12 8 (.force 9 6 (.force 13 5 (.force 29 45 (.fork 63 42 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020040000000 : Winning 30 0x200003 0x40020040000000 :=
  nodePacked 15 2 false
    [(0x7adc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xffbffdffbfdf0100, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020080000000 : Winning 30 0x200003 0x40020080000000 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xffb0fdf17fd0fff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40040040000000 : Winning 30 0x200003 0x40040040000000 :=
  nodePacked 25 2 false
    [(0xdd9dd9dd0ddddfdc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2022b0022020, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x2220020000000000, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))))),
    (0x2000000000000, .force 17 29 (.force 51 34 (.force 38 12 (.force 3 2 (.force 35 19 (.fork 41 44 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40040080000000 : Winning 30 0x200003 0x40040080000000 :=
  nodePacked 25 2 false
    [(0xdf9dd0df5ddddddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20202b2000002220, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x2000000000000, .force 17 29 (.force 51 34 (.force 38 12 (.force 3 2 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080040000000 : Winning 30 0x200003 0x40080040000000 :=
  nodePacked 25 2 false
    [(0xddbdf5dd0ddddddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022290002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080080000000 : Winning 30 0x200003 0x40080080000000 :=
  nodePacked 25 2 false
    [(0xdf9dd0df5ddddddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022232000002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x40020020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
