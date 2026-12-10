module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1009_8000000000000014 : Winning 30 0x1009 0x8000000000000014 :=
  nodePacked 22 1 false
    [(0x6db7edbfedb7eda2, .force 60 41 (.force 6 9 (.force 28 44 (.force 38 54 (.fork 25 19 51))))),
    (0x248000002000240, .force 60 41 (.force 20 40 (.force 21 23 (.force 28 44 (.force 16 24 (.force 26 31 (.force 18 30 (.fork 48 32 33)))))))),
    (0x80000, .force 6 9 (.force 38 54 (.force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.force 37 39 (.force 52 7 (.fork 48 24 56))))))))),
    (0x1000100010000000, .force 6 9 (.force 38 54 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 26 30 (.force 50 14 (.fork 48 33 49))))))))),
    (0x4000000000, .force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.force 21 29 (.force 20 23 (.force 33 48 (.fork 1 49 61))))))))))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 16 24 (.force 21 23 (.force 31 26 (.fork 29 17 30))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000000022 : Winning 30 0x1009 0x8000000000000022 :=
  nodePacked 60 2 false
    [(0x6feeeeeeeeeeccc4, .force 28 44 (.force 20 40 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x11011101110110, .force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.fork 6 9 54))))),
    (0x100010002000, .force 9 6 (.force 41 22 (.force 25 57 (.force 40 20 (.force 42 43 (.fork 8 4 59))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600000_200000d0000,
     True.intro⟩

public theorem win_1009_8000000000000024 : Winning 30 0x1009 0x8000000000000024 :=
  nodePacked 60 1 false
    [(0x6eeeeeefeeeeeec2, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x111011001110110, .force 6 9 (.force 22 41 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x100010000000, .force 40 20 (.force 41 22 (.force 42 43 (.force 9 6 (.force 25 57 (.fork 8 4 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000000042 : Winning 30 0x1009 0x8000000000000042 :=
  nodePacked 60 2 false
    [(0x6eeeeeefeeeeeea4, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x111001000000110, .force 44 28 (.force 40 20 (.force 41 22 (.force 38 35 (.force 42 43 (.force 34 46 (.fork 51 17 25))))))),
    (0x100011010000, .force 8 4 (.force 41 22 (.force 40 20 (.force 42 43 (.force 25 59 (.force 57 9 (.fork 51 38 54))))))),
    (0x10000100000, .force 8 4 (.force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.force 11 10 (.force 26 56 (.force 14 50 (.fork 15 7 13))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000000044 : Winning 30 0x1009 0x8000000000000044 :=
  nodePacked 60 1 false
    [(0x6eeeeeefeeeeaaa2, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x111001000000110, .force 44 28 (.force 40 20 (.force 41 22 (.force 38 35 (.force 42 43 (.force 34 46 (.fork 51 17 25))))))),
    (0x100011010000, .force 40 20 (.force 41 22 (.force 42 43 (.force 8 4 (.force 25 59 (.force 57 9 (.fork 51 38 54))))))),
    (0x10000100000, .force 8 4 (.force 41 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 9 57 (.force 10 11 (.force 5 15 (.force 13 1 (.force 37 49 (.force 33 45 (.force 48 18 (.fork 36 24 39)))))))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2004600000_200000d0000,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2004600000_20000070000,
     True.intro⟩

public theorem win_1009_8000000000000082 : Winning 30 0x1009 0x8000000000000082 :=
  nodePacked 60 2 false
    [(0x6feeeeeeeeeeee64, .force 28 44 (.force 20 40 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x11011101110110, .force 22 41 (.force 28 44 (.force 25 19 (.force 6 9 (.fork 38 51 54))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000000084 : Winning 30 0x1009 0x8000000000000084 :=
  nodePacked 60 1 false
    [(0x6db7edbfedb7ed32, .force 6 9 (.force 22 41 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x248024002480240, .force 4 8 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))),
    (0x100010000000, .force 6 9 (.force 4 8 (.force 22 41 (.force 38 54 (.force 20 40 (.fork 21 23 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000000090 : Winning 30 0x1009 0x8000000000000090 :=
  nodePacked 51 1 false
    [(0x6db7edb7fdb7ed26, .force 6 9 (.force 38 25 (.force 22 54 (.force 35 19 (.fork 41 44 60))))),
    (0x1240124002400200, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x800080000, .force 6 9 (.force 38 25 (.force 22 54 (.force 34 17 (.force 42 46 (.fork 2 1 62))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600000_20000070000,
     True.intro⟩

public theorem win_1009_8000000000000180 : Winning 30 0x1009 0x8000000000000180 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 9 6 (.force 25 38 (.force 41 57 (.force 19 35 (.fork 22 28 60))))),
    (0x7ff0fff1fff0ee70, .force 1 2 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48))))),
    (0x800080000, .force 34 17 (.force 38 25 (.force 42 46 (.force 6 9 (.force 22 54 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000008002 : Winning 30 0x1009 0x8000000000008002 :=
  nodePacked 60 2 false
    [(0x6fee6eee6eee6ee4, .force 28 44 (.force 20 40 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x11011101110110, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600000_20002040200,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2004600000_20042000200,
     True.intro⟩

public theorem win_1009_8000000000010002 : Winning 30 0x1009 0x8000000000010002 :=
  nodePacked 60 2 false
    [(0x6eeeeeeeeeeeeee4, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x111011101100110, .force 9 6 (.force 41 22 (.force 25 57 (.force 38 51 (.fork 44 28 35))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000010004 : Winning 30 0x1009 0x8000000000010004 :=
  nodePacked 60 1 false
    [(0x6db7edbfedb6edb2, .force 6 9 (.force 28 44 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x248024002480240, .force 8 4 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000020002 : Winning 30 0x1009 0x8000000000020002 :=
  nodePacked 60 2 false
    [(0x6eeceeedeeeceee4, .force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001110110, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600000_40000002022,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600000_20400040004,
     True.intro⟩

public theorem win_1009_8000000000020004 : Winning 30 0x1009 0x8000000000020004 :=
  nodePacked 60 1 false
    [(0x6db7edbfedb5edb2, .force 22 41 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x248024002480240, .force 8 4 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000020010 : Winning 30 0x1009 0x8000000000020010 :=
  nodePacked 60 1 false
    [(0x6db7edbfedb5eda6, .force 6 9 (.force 28 44 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x200000002000240, .force 28 44 (.force 20 40 (.force 16 24 (.force 22 41 (.force 21 23 (.force 26 31 (.force 18 30 (.fork 48 32 33)))))))),
    (0x48100010080000, .force 22 41 (.force 2 1 (.force 6 9 (.force 14 10 (.force 62 42 (.force 30 46 (.fork 15 13 45))))))),
    (0x24000400000, .force 1 2 (.force 9 6 (.force 5 13 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 10 11 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000020100 : Winning 30 0x1009 0x8000000000020100 :=
  nodePacked 60 1 false
    [(0x6db7edb7edbdecb6, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x240, .force 28 44 (.force 20 40 (.force 24 16 (.force 22 41 (.force 21 23 (.force 36 48 (.force 4 52 (.force 38 55 (.fork 25 19 51))))))))),
    (0x248024002400000, .force 28 44 (.force 20 40 (.force 24 16 (.force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.force 4 7 (.fork 36 48 52))))))))),
    (0x100810000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000040002 : Winning 30 0x1009 0x8000000000040002 :=
  nodePacked 60 2 false
    [(0x6eeeeeefeeeaeee4, .force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001110110, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000040004 : Winning 30 0x1009 0x8000000000040004 :=
  nodePacked 60 1 false
    [(0x6eeaeeebeeeaeee2, .force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001110110, .force 22 41 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600000_40000002022,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600000_40000002220,
     True.intro⟩

public theorem win_1009_8000000000040010 : Winning 30 0x1009 0x8000000000040010 :=
  nodePacked 60 1 false
    [(0x6db7edbfedb3eda6, .force 6 9 (.force 28 44 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x240000000000240, .force 20 40 (.force 22 41 (.force 21 23 (.force 28 44 (.force 25 19 (.force 17 29 (.fork 51 34 38))))))),
    (0x100010080000, .force 22 41 (.force 2 1 (.force 42 62 (.force 6 9 (.force 38 54 (.force 34 46 (.fork 51 17 25))))))),
    (0x8024002400000, .force 9 6 (.force 1 2 (.force 5 13 (.force 10 15 (.force 8 11 (.force 40 20 (.force 44 28 (.force 36 32 (.fork 24 48 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000040020 : Winning 30 0x1009 0x8000000000040020 :=
  nodePacked 60 1 false
    [(0x6eeeeeefeeeaeec6, .force 20 40 (.force 4 8 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x111011001110110, .force 22 41 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 1 2 (.force 4 8 (.force 6 9 (.fork 38 54 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000040040 : Winning 30 0x1009 0x8000000000040040 :=
  nodePacked 60 1 false
    [(0x6eeeeeefeeeaeea6, .force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x110, .force 20 40 (.force 22 41 (.force 21 23 (.force 28 44 (.force 25 19 (.force 17 29 (.fork 51 34 38))))))),
    (0x111111001110000, .force 2 1 (.force 22 41 (.force 42 62 (.force 8 4 (.force 25 59 (.force 19 28 (.fork 51 35 38))))))),
    (0x10000000, .force 1 2 (.force 4 8 (.force 41 22 (.force 21 61 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000040100 : Winning 30 0x1009 0x8000000000040100 :=
  nodePacked 25 1 false
    [(0x6db7fdb7edb3ecb6, .force 51 38 (.force 9 6 (.force 19 35 (.force 41 57 (.fork 22 28 60))))),
    (0x240, .force 51 38 (.force 17 34 (.force 21 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x1200020810080000, .force 9 6 (.force 1 2 (.force 13 5 (.force 49 37 (.force 51 38 (.fork 17 33 34)))))),
    (0x48004000400000, .force 9 6 (.force 1 2 (.force 13 5 (.force 41 57 (.force 21 61 (.force 17 29 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000040200 : Winning 30 0x1009 0x8000000000040200 :=
  nodePacked 60 1 false
    [(0x6eeeeeeeeeebece6, .force 8 4 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48))))),
    (0x110, .force 28 44 (.force 20 40 (.force 22 41 (.force 21 23 (.force 25 19 (.force 17 29 (.fork 51 34 38))))))),
    (0x111011101100000, .force 28 44 (.force 22 41 (.force 25 19 (.force 8 4 (.force 2 1 (.fork 42 59 62)))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 4 8 (.force 38 55 (.force 54 6 (.fork 51 25 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000040400 : Winning 30 0x1009 0x8000000000040400 :=
  nodePacked 60 1 false
    [(0x6eeeeeeeeeebeae6, .force 8 4 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48))))),
    (0x111011101100110, .force 22 41 (.force 28 44 (.force 25 19 (.force 38 51 (.fork 6 9 54))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 4 8 (.force 38 55 (.force 51 25 (.fork 54 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000048000 : Winning 30 0x1009 0x8000000000048000 :=
  nodePacked 38 1 false
    [(0x6db76dbf6db36db6, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.fork 25 19 51))))),
    (0x240000010400240, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x1008120002080000, .force 4 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 37 52 (.force 39 36 (.fork 55 21 23)))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208009_1000108000001000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208009_1000008010001000,
     True.intro⟩

public theorem win_1009_8000000000080002 : Winning 30 0x1009 0x8000000000080002 :=
  nodePacked 60 2 false
    [(0x6eeeeeefeee6eee4, .force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001110110, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x100010000000, .force 9 6 (.force 8 4 (.force 41 22 (.force 25 57 (.force 42 59 (.fork 40 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000080004 : Winning 30 0x1009 0x8000000000080004 :=
  nodePacked 60 1 false
    [(0x6eeeeeefeee6eee2, .force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001110110, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000080010 : Winning 30 0x1009 0x8000000000080010 :=
  nodePacked 38 1 false
    [(0x6577edb7edb7ed06, .force 9 6 (.force 25 51 (.force 41 57 (.force 60 22 (.fork 44 28 35))))),
    (0x260, .force 2 1 (.force 51 25 (.force 34 17 (.force 18 50 (.force 42 46 (.force 33 48 (.force 35 32 (.force 22 62 (.fork 41 44 60))))))))),
    (0xa88120812000080, .force 6 9 (.force 2 1 (.force 14 10 (.force 22 54 (.force 42 62 (.force 34 46 (.fork 50 18 26))))))),
    (0x1000000000400000, .force 6 9 (.force 2 1 (.force 14 10 (.force 50 26 (.force 18 34 (.force 48 33 (.fork 51 25 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000080100 : Winning 30 0x1009 0x8000000000080100 :=
  nodePacked 25 1 false
    [(0x6db7edb7edb7ecb6, .force 9 6 (.force 41 57 (.force 60 22 (.force 44 28 (.fork 38 35 51))))),
    (0x240, .force 1 2 (.force 51 38 (.force 17 34 (.force 21 29 (.force 49 33 (.force 37 13 (.force 61 41 (.fork 53 5 57)))))))),
    (0x48004000400000, .force 9 6 (.force 41 57 (.force 1 2 (.force 61 21 (.force 13 5 (.force 37 49 (.fork 45 29 33))))))),
    (0x1200120810000000, .force 9 6 (.force 1 2 (.force 13 5 (.force 51 38 (.force 17 34 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000200002 : Winning 30 0x1009 0x8000000000200002 :=
  nodePacked 41 2 false
    [(0x6df7edb7ed07edb4, .force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57))))),
    (0x208004802880240, .force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48)))))),
    (0x1000100010500000, .force 9 6 (.force 8 4 (.force 11 10 (.force 25 57 (.force 26 56 (.force 59 42 (.fork 27 24 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000200004 : Winning 30 0x1009 0x8000000000200004 :=
  nodePacked 60 1 false
    [(0x6eeeeeefeeceeee2, .force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001110110, .force 22 41 (.force 28 44 (.force 25 19 (.force 6 9 (.fork 38 51 54))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 4 8 (.force 6 9 (.force 7 5 (.fork 52 36 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000400002 : Winning 30 0x1009 0x8000000000400002 :=
  nodePacked 51 2 false
    [(0x4800b840d0004, .force 6 9 (.force 17 34 (.force 25 38 (.force 21 29 (.force 4 8 (.force 5 7 (.force 37 53 (.force 13 49 (.fork 15 10 14))))))))),
    (0x7fb229a000906fb0, .force 19 35 (.force 17 34 (.force 16 18 (.force 25 38 (.force 21 29 (.force 26 31 (.force 24 27 (.fork 48 32 36)))))))),
    (0x40521079000040, .force 19 35 (.force 4 8 (.force 38 25 (.force 21 55 (.force 17 34 (.force 16 18 (.force 26 31 (.force 50 14 (.fork 48 32 49))))))))),
    (0x8000, .force 19 35 (.force 17 34 (.force 18 16 (.force 25 38 (.force 21 29 (.force 6 9 (.force 4 8 (.force 5 7 (.force 37 53 (.force 49 13 (.fork 48 33 50))))))))))),
    (0x400020000, .force 19 35 (.force 4 8 (.force 38 25 (.force 21 55 (.force 6 9 (.force 5 7 (.force 37 53 (.force 39 36 (.fork 15 10 27))))))))),
    (0x44000200000, .force 4 8 (.force 6 9 (.force 5 7 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 2 50 (.fork 10 14 15))))))))),
    (0x2000000, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.force 2 14 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))),
    (0x1000000000000, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.force 14 2 (.force 38 25 (.force 26 50 (.force 34 17 (.fork 42 46 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000400010 : Winning 30 0x1009 0x8000000000400010 :=
  nodePacked 17 1 false
    [(0x2, .force 51 34 (.force 25 38 (.force 21 29 (.force 19 35 (.force 16 18 (.force 26 31 (.force 24 27 (.fork 48 32 36)))))))),
    (0x4, .force 51 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 21 29 (.force 33 48 (.force 1 49 (.force 41 61 (.fork 9 6 57))))))))),
    (0x7bd4fff0ffb0efe0, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x423000300010000, .force 1 2 (.force 51 34 (.force 25 38 (.force 21 29 (.force 35 19 (.force 41 61 (.fork 9 6 57))))))),
    (0xc0000, .force 1 2 (.force 49 33 (.force 51 34 (.force 50 48 (.force 25 38 (.force 13 37 (.fork 9 5 6))))))),
    (0x400000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 38 (.force 21 29 (.force 41 61 (.fork 9 6 57))))))))),
    (0x800000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 34 (.force 25 38 (.force 21 29 (.force 41 61 (.fork 9 6 57))))))))),
    (0x8000000000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000400100 : Winning 30 0x1009 0x8000000000400100 :=
  nodePacked 51 1 false
    [(0x2, .force 19 35 (.force 17 34 (.force 16 18 (.force 25 38 (.force 21 29 (.force 26 31 (.force 24 27 (.fork 48 32 36)))))))),
    (0x4, .force 19 35 (.force 17 34 (.force 18 16 (.force 25 38 (.force 21 29 (.force 33 48 (.force 1 49 (.force 41 61 (.fork 9 6 57))))))))),
    (0x7bd4fff0ffb0eef0, .force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x423000300010000, .force 17 34 (.force 1 2 (.force 35 19 (.force 25 38 (.force 21 29 (.force 41 61 (.fork 9 6 57))))))),
    (0x400020000, .force 1 2 (.force 9 6 (.force 13 5 (.force 14 15 (.force 38 25 (.force 50 26 (.force 48 49 (.force 18 33 (.force 24 36 (.force 16 32 (.force 35 19 (.force 28 20 (.fork 44 41 60))))))))))))),
    (0x40000, .force 6 9 (.force 2 1 (.force 10 14 (.force 5 15 (.force 4 7 (.force 38 25 (.force 21 55 (.force 37 53 (.force 39 36 (.force 34 17 (.force 42 46 (.force 47 32 (.fork 35 19 43))))))))))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 1 2 (.force 33 49 (.force 41 61 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000800010 : Winning 30 0x1009 0x8000000000800010 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 6 9 (.force 38 25 (.force 22 54 (.force 41 60 (.fork 35 19 44))))),
    (0x7ff0fff1ff70efe0, .force 1 2 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 9 6 (.force 41 57 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000800100 : Winning 30 0x1009 0x8000000000800100 :=
  nodePacked 51 1 false
    [(0x3000700070006, .force 25 38 (.force 19 35 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x7ff4fff0ff70eef0, .force 19 35 (.force 17 34 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 9 6 (.force 41 57 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000008000002 : Winning 30 0x1009 0x8000000008000002 :=
  nodePacked 60 2 false
    [(0x6eeeeeefe6eeeee4, .force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001110110, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000008000004 : Winning 30 0x1009 0x8000000008000004 :=
  nodePacked 60 1 false
    [(0x6eeeeeefe6eeeee2, .force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001110110, .force 22 41 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000008000010 : Winning 30 0x1009 0x8000000008000010 :=
  nodePacked 51 1 false
    [(0x3000700070006, .force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57))))),
    (0x7ff4fff0f7f0efe0, .force 19 35 (.force 17 34 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 9 6 (.force 41 57 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000008000020 : Winning 30 0x1009 0x8000000008000020 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 25 38 (.force 9 6 (.force 41 57 (.force 19 35 (.fork 22 28 60))))),
    (0x7ff0fff1f7f0efd0, .force 17 34 (.force 1 2 (.force 33 49 (.force 19 35 (.fork 18 16 48))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 4 8 (.force 1 2 (.force 9 6 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000008000040 : Winning 30 0x1009 0x8000000008000040 :=
  nodePacked 51 1 false
    [(0x6, .force 19 35 (.force 17 34 (.force 25 38 (.force 22 28 (.force 21 29 (.force 20 23 (.fork 60 40 41))))))),
    (0x7ff2fff07770efb0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x5000780870000, .force 25 38 (.force 2 1 (.force 19 35 (.force 8 4 (.force 42 59 (.fork 22 28 62)))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 1 2 (.force 41 61 (.force 57 9 (.fork 60 22 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000008000100 : Winning 30 0x1009 0x8000000008000100 :=
  nodePacked 51 1 false
    [(0x6db7fdb7e5b7ecb6, .force 25 38 (.force 9 6 (.force 41 57 (.force 19 35 (.fork 22 28 60))))),
    (0x1240024012400240, .force 19 35 (.force 17 34 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 9 6 (.force 41 57 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000008000200 : Winning 30 0x1009 0x8000000008000200 :=
  nodePacked 51 1 false
    [(0x6, .force 19 35 (.force 17 34 (.force 25 38 (.force 22 28 (.force 21 29 (.force 20 23 (.fork 60 40 41))))))),
    (0x7ff0fff1f7f0edf0, .force 1 2 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0x70006000f0000, .force 4 8 (.force 1 2 (.force 38 25 (.force 21 55 (.force 41 61 (.force 44 35 (.fork 60 22 28))))))),
    (0x800000000, .force 8 4 (.force 25 38 (.force 42 59 (.force 2 1 (.force 22 62 (.force 28 19 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000008000400 : Winning 30 0x1009 0x8000000008000400 :=
  nodePacked 51 1 false
    [(0xdf7edb7e5b7e9b6, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57))))),
    (0x7200124012400240, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 57 9 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000008008000 : Winning 30 0x1009 0x8000000008008000 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 25 38 (.force 9 6 (.force 41 57 (.force 19 35 (.fork 22 28 60))))),
    (0x7ff07ff177f06ff0, .force 17 34 (.force 1 2 (.force 33 49 (.force 19 35 (.fork 18 16 48))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 4 8 (.force 1 2 (.force 9 6 (.fork 41 57 61)))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600000_20002002200,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_2004600000_44400004000,
     True.intro⟩

public theorem win_1009_8000000080000002 : Winning 30 0x1009 0x8000000080000002 :=
  nodePacked 60 2 false
    [(0x6eee6eef6eee6ee4, .force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001110110, .force 9 6 (.force 41 22 (.force 25 57 (.force 38 51 (.fork 44 28 35))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [15, 47] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600000_20002040200,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600000_440400000020,
     True.intro⟩

public theorem win_1009_8000000080000004 : Winning 30 0x1009 0x8000000080000004 :=
  nodePacked 60 1 false
    [(0x6db76dbf6db76db2, .force 22 41 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x248024002480240, .force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [15, 47] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600000_20042000200,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600000_440400000020,
     True.intro⟩

public theorem win_1009_8002000000000002 : Winning 30 0x1009 0x8002000000000002 :=
  nodePacked 60 2 false
    [(0x6eeceeeceeedeee4, .force 8 4 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48))))),
    (0x111011101100110, .force 9 6 (.force 41 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [17, 33] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600000_20400040004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600000_40000002220,
     True.intro⟩

public theorem win_1009_8002000000000004 : Winning 30 0x1009 0x8002000000000004 :=
  nodePacked 60 1 false
    [(0x6feceeeeeeeeeee2, .force 28 44 (.force 20 40 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x11011101110110, .force 22 41 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8008000000000010 : Winning 30 0x1009 0x8008000000000010 :=
  nodePacked 60 1 false
    [(0x6400e0a4c080ece6, .force 22 41 (.force 20 40 (.force 28 44 (.force 16 24 (.force 19 25 (.force 18 17 (.fork 48 32 33))))))),
    (0x177101b391f0000, .force 22 41 (.force 6 9 (.force 2 1 (.force 14 10 (.force 62 42 (.force 30 46 (.fork 15 13 45))))))),
    (0x200040004000300, .force 44 28 (.force 40 20 (.force 36 32 (.force 41 22 (.force 38 35 (.force 37 39 (.force 33 45 (.fork 48 18 24)))))))),
    (0x90002000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 41 22 (.force 21 61 (.force 37 53 (.force 45 33 (.fork 15 30 10)))))))),
    (0x20000600000, .force 44 28 (.force 40 20 (.force 36 32 (.force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 24 48 56))))))))),
    (0x4000000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 10 15 11)))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2004600000_70000100000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600000_70000800000,
     True.intro⟩

public theorem win_1009_8008000000000040 : Winning 30 0x1009 0x8008000000000040 :=
  nodePacked 60 1 false
    [(0x6666eeefeeeeeea6, .force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x10, .force 22 41 (.force 20 40 (.force 28 44 (.force 16 24 (.force 19 25 (.force 18 17 (.fork 48 32 33))))))),
    (0x100, .force 2 1 (.force 22 41 (.force 42 62 (.force 40 20 (.force 44 28 (.force 32 36 (.force 37 47 (.force 52 7 (.fork 48 16 56))))))))),
    (0x111011001110000, .force 2 1 (.force 22 41 (.force 42 62 (.force 28 44 (.force 25 19 (.fork 8 4 59)))))),
    (0x10000000, .force 2 1 (.force 22 41 (.force 42 62 (.force 4 8 (.force 20 40 (.force 52 36 (.force 37 7 (.force 32 47 (.fork 48 16 56))))))))),
    (0x100000000000, .force 40 20 (.force 41 22 (.force 8 4 (.force 56 24 (.force 11 26 (.force 10 9 (.fork 15 5 7)))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2004600000_70000010000,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600000_70000000080,
     True.intro⟩

public theorem win_1009_8008000000008000 : Winning 30 0x1009 0x8008000000008000 :=
  nodePacked 60 1 false
    [(0x2072000066ee20e2, .force 44 28 (.force 40 20 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x47046e6e00004e04, .force 28 44 (.force 20 40 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x1000011110010, .force 6 9 (.force 2 1 (.force 14 10 (.force 22 41 (.force 38 54 (.force 42 62 (.force 34 46 (.fork 50 18 26)))))))),
    (0x111100000100, .force 9 6 (.force 1 2 (.force 13 5 (.force 41 22 (.force 25 57 (.force 21 61 (.force 17 29 (.fork 49 33 37))))))))]
    [27, 39, 31, 47, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600000_60002000100,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2004600000_60002000100,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600000_60002000200,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2004600000_60002000200,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2004600000_70002000000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600000_70002000000,
     True.intro⟩

public theorem win_1009_8020000000000002 : Winning 30 0x1009 0x8020000000000002 :=
  nodePacked 60 2 false
    [(0x6bceeeeeeeeeeee4, .force 28 44 (.force 20 40 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x10011101110110, .force 9 6 (.force 41 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [48, 58] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600000_24800040000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600000_120800040000,
     True.intro⟩

public theorem win_1009_8020000000000004 : Winning 30 0x1009 0x8020000000000004 :=
  nodePacked 60 1 false
    [(0x6bceeeeeeeeeeee2, .force 28 44 (.force 20 40 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x10011101110110, .force 28 44 (.force 22 41 (.force 25 19 (.force 6 9 (.fork 38 51 54))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [48, 58] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600000_24840000000,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2004600000_120800040000,
     True.intro⟩

public theorem win_1009_8040000000000002 : Winning 30 0x1009 0x8040000000000002 :=
  nodePacked 60 2 false
    [(0x6ebeeeeeeeeeeee4, .force 44 28 (.force 40 20 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x101011101110110, .force 44 28 (.force 41 22 (.force 38 35 (.force 9 6 (.fork 25 51 57))))),
    (0x100010000000, .force 40 20 (.force 41 22 (.force 42 43 (.force 8 4 (.force 25 59 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8040000000000004 : Winning 30 0x1009 0x8040000000000004 :=
  nodePacked 60 1 false
    [(0x6eaeeeeeeeefeee2, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x111011101100110, .force 44 28 (.force 41 22 (.force 38 35 (.force 9 6 (.fork 25 51 57))))),
    (0x100010000000, .force 40 20 (.force 41 22 (.force 42 43 (.force 8 4 (.force 25 59 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8080000000000002 : Winning 30 0x1009 0x8080000000000002 :=
  nodePacked 51 2 false
    [(0x6f37edb7edb7cd94, .force 35 19 (.force 6 9 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x40000000002260, .force 38 25 (.force 35 19 (.force 41 44 (.force 34 17 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 6 9 (.force 4 8 (.force 5 7 (.force 37 53 (.force 13 49 (.fork 15 10 14))))))))),
    (0x1000124012400000, .force 4 8 (.force 6 9 (.force 5 7 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 2 50 (.fork 10 14 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8080000000000004 : Winning 30 0x1009 0x8080000000000004 :=
  nodePacked 51 1 false
    [(0x6f37edb7edb7edb2, .force 35 19 (.force 6 9 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x40000000000240, .force 38 25 (.force 35 19 (.force 41 44 (.force 34 17 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))),
    (0x100810080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 9 6 (.force 41 57 (.force 1 61 (.force 13 5 (.fork 49 33 37)))))))),
    (0x1000024000400000, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))))))]
    [25] (by decide +kernel)
    ⟨moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600080_11040000800400),
     True.intro⟩

public theorem win_1009_8080000000000020 : Winning 30 0x1009 0x8080000000000020 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 25 38 (.force 9 6 (.force 41 57 (.force 19 35 (.fork 22 28 60))))),
    (0x7f70fff1fff0efd0, .force 17 34 (.force 1 2 (.force 33 49 (.force 19 35 (.fork 18 16 48))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 4 8 (.force 1 2 (.force 9 6 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8080000000000040 : Winning 30 0x1009 0x8080000000000040 :=
  nodePacked 51 1 false
    [(0x6, .force 17 34 (.force 25 38 (.force 21 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x7f70fff0fff1efb0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x7000700060000, .force 19 35 (.force 25 38 (.force 22 28 (.force 2 1 (.force 42 62 (.fork 8 4 59)))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 1 2 (.force 41 61 (.force 57 9 (.fork 60 22 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8080000000000100 : Winning 30 0x1009 0x8080000000000100 :=
  nodePacked 51 1 false
    [(0x3000700070006, .force 25 38 (.force 19 35 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x7f74fff0fff0eef0, .force 19 35 (.force 17 34 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 9 6 (.force 41 57 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8080000000000200 : Winning 30 0x1009 0x8080000000000200 :=
  nodePacked 51 1 false
    [(0x6, .force 17 34 (.force 25 38 (.force 21 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x7f70fff1fff0edf0, .force 1 2 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0x7000600070000, .force 19 35 (.force 25 38 (.force 22 28 (.force 2 1 (.force 42 62 (.fork 8 4 59)))))),
    (0x800080000, .force 2 1 (.force 38 25 (.force 34 17 (.force 42 46 (.force 22 62 (.force 54 6 (.fork 60 41 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8080000000000400 : Winning 30 0x1009 0x8080000000000400 :=
  nodePacked 51 1 false
    [(0x423000700070006, .force 6 9 (.force 38 25 (.force 35 19 (.force 41 44 (.fork 22 54 60))))),
    (0x7b54fff0fff0ebf0, .force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 57 9 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8080000000008000 : Winning 30 0x1009 0x8080000000008000 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 6 9 (.force 38 25 (.force 35 19 (.force 41 44 (.fork 22 54 60))))),
    (0x7f707ff17ff06ff0, .force 17 34 (.force 1 2 (.force 33 49 (.force 19 35 (.fork 18 16 48))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 4 8 (.force 1 2 (.force 9 6 (.fork 41 57 61)))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600000_20202000200,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004600000_220002000200,
     True.intro⟩

end TicTacToe.Qubic
