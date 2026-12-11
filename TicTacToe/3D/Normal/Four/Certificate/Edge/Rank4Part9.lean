module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1089_84200002 : Winning 29 0x1089 0x84200002 :=
  nodePacked 16 2 false
    [(0xdf7ffdbf7bde6104, .force 6 9 (.force 5 4 (.fork 15 10 11))),
    (0x10, .force 9 6 (.force 11 15 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 10 56))))))),
    (0x80004000008e60, .force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11089_20084200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11089_2000000084200002,
     True.intro⟩

public theorem win_1089_84208000 : Winning 29 0x1089 0x84208000 :=
  nodePacked 16 1 false
    [(0x7ffe7fdf7bde6c06, .force 4 8 (.fork 6 5 9)),
    (0x2000000370, .force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [47, 48, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11089_800084208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11089_1000084208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11089_8000000084208000,
     True.intro⟩

public theorem win_1089_100408010 : Winning 29 0x1089 0x100408010 :=
  nodePacked 63 1 false
    [(0x6000b00040006426, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x1040024000200240, .force 46 29 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0xfbf09be9f9f0900, .force 1 2 (.force 9 6 (.force 13 5 (.force 29 46 (.force 61 45 (.fork 21 41 42)))))),
    (0x440020000000, .force 6 9 (.force 2 1 (.force 14 10 (.force 23 43 (.force 55 39 (.force 51 59 (.force 34 17 (.force 50 18 (.fork 38 25 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_100408020 : Winning 29 0x1089 0x100408020 :=
  nodePacked 38 1 false
    [(0x77773bba7d9d6e46, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x8880800000200110, .force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))),
    (0x440480020000, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x2000000, .force 6 9 (.force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 42 63 (.force 34 46 (.fork 51 17 19))))))))),
    (0x8000000000000, .force 4 8 (.force 9 6 (.force 1 2 (.force 21 55 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_100408040 : Winning 29 0x1089 0x100408040 :=
  nodePacked 38 1 false
    [(0x77777736f51f6e26, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x8080000000200110, .force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))),
    (0x800888808800000, .force 51 25 (.force 34 17 (.force 42 46 (.force 4 8 (.fork 21 55 63))))),
    (0x2000000, .force 1 2 (.force 4 8 (.force 21 55 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 44 28 35)))))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_100408100 : Winning 29 0x1089 0x100408100 :=
  nodePacked 38 1 false
    [(0x4007002a00052006, .force 51 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 4 55 (.fork 6 5 9)))))),
    (0xb7f0fb90fdb04e70, .force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))),
    (0x404000a0000, .force 6 9 (.force 4 5 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59)))))),
    (0x2000000, .force 6 9 (.force 4 5 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 42 63 (.force 34 46 (.fork 51 17 19))))))))),
    (0x808000000000000, .force 6 9 (.force 4 5 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_100408200 : Winning 29 0x1089 0x100408200 :=
  nodePacked 38 1 false
    [(0x77777736f51f6066, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x8880888008a00d10, .force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))),
    (0x8000802000000, .force 1 2 (.force 4 8 (.force 5 6 (.force 21 55 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 36 24 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_200408010 : Winning 29 0x1089 0x200408010 :=
  nodePacked 63 1 false
    [(0x77773330dd1d6f66, .force 46 29 (.force 42 21 (.force 23 43 (.force 38 34 (.force 55 39 (.fork 51 25 59)))))),
    (0x402020000, .force 43 23 (.force 1 2 (.force 9 6 (.force 13 5 (.force 29 46 (.force 61 45 (.fork 21 41 42))))))),
    (0x400020200000, .force 6 9 (.force 2 1 (.force 14 10 (.force 23 43 (.force 55 39 (.force 51 59 (.force 38 25 (.force 50 26 (.fork 34 17 18))))))))),
    (0x888888900800000, .force 9 6 (.force 21 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61)))))),
    (0x44000000000, .force 46 29 (.force 6 9 (.force 2 1 (.force 14 10 (.force 62 30 (.force 60 61 (.force 40 20 (.force 23 43 (.force 55 39 (.force 51 59 (.force 54 57 (.force 58 50 (.fork 53 48 52)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_200408020 : Winning 29 0x1089 0x200408020 :=
  nodePacked 38 1 false
    [(0x77577715f51f6e46, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x80000000000110, .force 9 6 (.force 1 2 (.force 25 51 (.force 41 57 (.force 21 61 (.force 29 17 (.fork 63 42 46))))))),
    (0x200000, .force 8 4 (.force 9 6 (.force 10 11 (.force 2 1 (.force 25 51 (.force 42 59 (.force 34 46 (.force 26 58 (.fork 50 14 18))))))))),
    (0x882088a808800000, .force 4 8 (.force 9 6 (.force 1 2 (.force 21 55 (.force 41 61 (.fork 25 51 57)))))),
    (0x2000000, .force 4 8 (.force 6 9 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28))))))))),
    (0x8000000000000, .force 4 8 (.force 9 6 (.force 1 2 (.force 21 55 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_200408040 : Winning 29 0x1089 0x200408040 :=
  nodePacked 38 1 false
    [(0x77777735f51f6e26, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x880000000000110, .force 1 2 (.force 51 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 41 61 (.fork 35 19 44))))))),
    (0x200000, .force 8 4 (.force 1 2 (.force 25 51 (.force 42 59 (.force 46 34 (.force 63 29 (.force 23 43 (.force 39 55 (.force 37 36 (.force 13 49 (.force 9 5 (.force 32 47 (.force 48 16 (.force 58 53 (.fork 10 11 26))))))))))))))),
    (0x888808800000, .force 4 8 (.force 21 55 (.force 63 42 (.force 29 46 (.fork 25 17 51))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 42 63 (.force 40 43 (.fork 60 20 28)))))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))),
    (0x8000000000000000, .force 1 2 (.force 51 25 (.force 4 8 (.force 21 55 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_200408100 : Winning 29 0x1089 0x200408100 :=
  nodePacked 38 1 false
    [(0x8000000000000002, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 28 (.force 40 20 (.force 42 43 (.force 46 34 (.force 32 36 (.fork 47 37 45)))))))))),
    (0x4000440020020004, .force 6 9 (.force 4 5 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59)))))),
    (0x80000000002e70, .force 1 2 (.force 51 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 41 61 (.fork 35 19 44))))))),
    (0x3777bbbddd9d4000, .force 6 9 (.force 4 5 (.force 21 55 (.force 63 42 (.force 29 46 (.fork 25 17 51)))))),
    (0x200000, .force 9 6 (.force 1 2 (.force 13 5 (.force 25 51 (.force 37 49 (.force 39 36 (.force 41 57 (.force 35 44 (.force 43 47 (.fork 23 55 63)))))))))),
    (0x2000000, .force 6 9 (.force 4 5 (.force 1 2 (.force 21 55 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 44 28 35))))))))),
    (0x808000000000000, .force 6 9 (.force 4 5 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_200408200 : Winning 29 0x1089 0x200408200 :=
  nodePacked 63 1 false
    [(0x7f777335f71f6066, .force 4 8 (.force 23 43 (.force 55 39 (.fork 21 38 42)))),
    (0x110, .force 46 29 (.force 42 21 (.force 38 34 (.force 1 2 (.force 23 43 (.force 55 39 (.fork 51 25 59))))))),
    (0x80088000000c00, .force 46 29 (.force 42 21 (.force 38 34 (.force 8 4 (.fork 25 51 59))))),
    (0x800000, .force 4 8 (.force 21 42 (.force 38 55 (.force 29 46 (.fork 25 17 51))))),
    (0x8800808000000, .force 4 8 (.force 21 42 (.force 23 43 (.fork 55 38 39)))),
    (0x4000000000, .force 42 21 (.force 23 43 (.force 8 4 (.force 55 39 (.fork 59 25 51))))),
    (0x40000000000, .force 4 8 (.force 23 43 (.force 55 39 (.force 38 21 (.fork 51 25 59)))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_9000010200100,
     True.intro⟩

public theorem win_1089_400400810 : Winning 29 0x1089 0x400400810 :=
  nodePacked 13 1 false
    [(0x4, .force 9 6 (.force 5 1 (.fork 15 10 14))),
    (0x40004000000020, .force 2 1 (.force 14 15 (.fork 6 9 10))),
    (0x40, .force 1 2 (.force 5 9 (.fork 15 10 14))),
    (0xffbfffbbffbfc500, .force 9 6 (.fork 1 2 5))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3089_400400812,
     moveForcesPacked 15 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 10 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_912d_8000404612)),
     True.intro⟩

public theorem win_1089_400400820 : Winning 29 0x1089 0x400400820 :=
  nodePacked 21 1 false
    [(0x7f3fb30bff1fe006, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x80000000000110, .force 1 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x40003000000640, .force 63 42 (.force 23 43 (.force 55 39 (.fork 4 8 38)))),
    (0x8000488000800000, .force 1 2 (.force 4 8 (.force 9 6 (.force 38 55 (.force 41 61 (.fork 25 51 57)))))),
    (0x4000000000, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 17 29 (.force 41 57 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_400400840 : Winning 29 0x1089 0x400400840 :=
  nodePacked 38 1 false
    [(0x7777bbbbdd9de026, .force 4 8 (.force 21 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x440020020000, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 44 28 35)))))))),
    (0x8808000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.fork 48 18 24)))))))))))]
    [4, 8, 9, 10, 21, 55] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_2020000830,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_2020000920,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_2020000c20,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_2020000a20,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_6020000820,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_80002020000820,
     True.intro⟩

public theorem win_1089_400400a00 : Winning 29 0x1089 0x400400a00 :=
  nodePacked 10 1 false
    [(0xfffffffbffbf6006, .force 4 8 (.fork 5 6 15)),
    (0x110, .force 2 1 (.force 14 6 (.fork 15 5 13))),
    (0x8000, .force 2 1 (.force 4 8 (.fork 6 5 14)))]
    [5, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1489_400400a20,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1489_400400a40,
     True.intro⟩

public theorem win_1089_400400c00 : Winning 29 0x1089 0x400400c00 :=
  nodePacked 21 1 false
    [(0x337f3033f31fe062, .force 63 42 (.force 23 43 (.force 55 39 (.fork 4 8 38)))),
    (0x4, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 38 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 41 61 (.fork 9 6 57))))))))))),
    (0x880000000000010, .force 1 2 (.force 61 41 (.force 63 42 (.force 62 60 (.force 46 29 (.force 9 6 (.force 14 30 (.fork 13 5 15)))))))),
    (0x100, .force 9 6 (.force 2 1 (.force 63 42 (.force 23 43 (.force 55 39 (.force 38 4 (.fork 51 25 59))))))),
    (0x4000000200, .force 8 4 (.force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28))))))))),
    (0x44008b880c800000, .force 4 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0x440000000000, .force 4 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 17 29 (.force 41 57 (.fork 1 2 61)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_8000000400400c00,
     True.intro⟩

public theorem win_1089_400408010 : Winning 29 0x1089 0x400408010 :=
  nodePacked 41 1 false
    [(0x6026002020062022, .force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.force 42 43 (.force 8 59 (.force 11 10 (.fork 56 24 26)))))))))),
    (0x4, .force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 61 (.force 13 5 (.force 17 29 (.fork 49 33 37)))))))))))),
    (0x40000000004640, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 36 32 (.force 24 48 (.force 8 56 (.force 25 59 (.fork 38 35 51))))))))))),
    (0x9d99f999dd990900, .force 1 2 (.force 21 61 (.force 9 6 (.force 13 5 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))),
    (0x200000, .force 1 2 (.force 9 6 (.force 13 5 (.force 25 57 (.force 37 49 (.force 33 45 (.force 38 51 (.force 35 44 (.force 39 36 (.force 23 55 (.fork 43 47 63))))))))))),
    (0x2000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 21 61 (.force 42 63 (.force 43 40 (.force 37 53 (.force 47 32 (.force 35 39 (.force 45 33 (.fork 44 38 46))))))))))),
    (0x200000200000000, .force 1 2 (.force 9 6 (.force 13 5 (.force 61 21 (.force 29 45 (.force 63 46 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.fork 38 25 44))))))))))),
    (0x4000000000, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 36 32 (.force 24 48 (.force 8 56 (.force 25 59 (.fork 9 6 57)))))))))))]
    [42] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20810d_40000441802),
     True.intro⟩

public theorem win_1089_400408020 : Winning 29 0x1089 0x400408020 :=
  nodePacked 21 1 false
    [(0x7f37b30bf71f6e06, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x88000000000110, .force 1 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x804048b008800040, .force 4 8 (.force 38 55 (.force 51 25 (.force 1 2 (.force 41 61 (.fork 35 19 44)))))),
    (0x4000000000, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 17 29 (.force 41 57 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_400408100 : Winning 29 0x1089 0x400408100 :=
  nodePacked 63 1 false
    [(0x37777033f51f6e62, .force 23 43 (.force 55 39 (.force 21 42 (.force 38 4 (.fork 51 25 59))))),
    (0x4000060000000004, .force 46 29 (.force 6 9 (.force 4 5 (.force 23 43 (.force 55 39 (.force 38 21 (.fork 51 25 59))))))),
    (0x880098002800010, .force 1 2 (.force 9 6 (.force 13 5 (.force 29 46 (.force 61 45 (.fork 21 41 42)))))),
    (0x8800808000000, .force 6 9 (.force 4 5 (.force 21 42 (.force 23 43 (.fork 55 38 39))))),
    (0x4000000000, .force 6 9 (.force 46 29 (.force 5 4 (.force 2 1 (.force 21 42 (.force 53 37 (.force 48 58 (.force 36 24 (.force 32 16 (.force 40 44 (.force 23 43 (.force 55 39 (.force 52 54 (.fork 60 20 56))))))))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_9000040200800,
     True.intro⟩

public theorem win_1089_400408200 : Winning 29 0x1089 0x400408200 :=
  nodePacked 21 1 false
    [(0x7f37b30bf71f6026, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x10, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 36 32 (.force 24 48 (.force 8 56 (.force 25 59 (.fork 38 35 51))))))))))),
    (0x40003000000d40, .force 63 42 (.force 23 43 (.force 55 39 (.force 38 4 (.fork 51 25 59))))),
    (0x8000488008800000, .force 1 2 (.force 4 8 (.force 5 6 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))),
    (0x88004000000000, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28))))))))),
    (0x40000000000, .force 4 8 (.force 5 6 (.force 37 53 (.force 38 55 (.force 25 51 (.force 13 49 (.force 29 17 (.force 61 45 (.fork 1 2 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_800408010 : Winning 29 0x1089 0x800408010 :=
  nodePacked 21 1 false
    [(0x2, .force 63 42 (.force 23 43 (.force 39 55 (.force 29 46 (.force 25 17 (.force 38 51 (.force 37 36 (.force 49 13 (.force 9 6 (.force 53 5 (.fork 57 41 61))))))))))),
    (0x9d95d9b3dd9d0920, .force 1 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x6040220000006640, .force 2 1 (.force 63 42 (.force 29 46 (.force 17 25 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32)))))))),
    (0x22a000402020000, .force 1 2 (.force 9 6 (.force 13 5 (.force 61 41 (.force 29 45 (.fork 63 42 46)))))),
    (0x4020000000, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 36 32 (.force 24 48 (.force 8 56 (.force 25 59 (.fork 9 6 57)))))))))))]
    [2, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_800408014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_40800408010,
     True.intro⟩

public theorem win_1089_800408020 : Winning 29 0x1089 0x800408020 :=
  nodePacked 48 1 false
    [(0xeeeeeee6feae6e46, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x1110111001100110, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 18 33 (.force 2 1 (.force 34 50 (.force 24 36 (.force 9 6 (.force 8 4 (.force 11 10 (.force 56 40 (.force 26 41 (.force 25 27 (.fork 51 17 38))))))))))),
    (0x100000000, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_800408040 : Winning 29 0x1089 0x800408040 :=
  nodePacked 38 1 false
    [(0x7777bb37d59d6e26, .force 4 8 (.force 21 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x800000000000100, .force 2 1 (.force 51 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 18 50 (.force 55 4 (.force 39 23 (.force 36 37 (.fork 48 24 33)))))))))),
    (0x80000000020000, .force 8 4 (.force 25 51 (.force 42 59 (.force 63 21 (.fork 46 29 34))))),
    (0x200000, .force 8 4 (.force 2 1 (.force 25 51 (.force 42 59 (.force 34 46 (.force 18 50 (.force 48 33 (.force 36 24 (.force 32 16 (.fork 37 39 47)))))))))),
    (0x802a000000, .force 4 8 (.force 2 1 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 48 33 (.force 16 32 (.fork 17 19 51))))))))),
    (0x8000400000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 51 25 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.fork 48 18 24))))))))))]
    [4, 42, 51] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_2080000038,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20a089_2080401820),
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_8000002080000028,
     True.intro⟩

public theorem win_1089_800408100 : Winning 29 0x1089 0x800408100 :=
  nodePacked 48 1 false
    [(0xe0006000e0006, .force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.force 4 52 (.fork 6 5 9)))))),
    (0xfff0fff0ffb06e70, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 9 6 (.force 13 5 (.force 25 37 (.fork 51 38 50)))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_20004040020008,
     True.intro⟩

public theorem win_1089_800408200 : Winning 29 0x1089 0x800408200 :=
  nodePacked 21 1 false
    [(0x77777bb35d9d6c66, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x80800000000010, .force 2 1 (.force 63 42 (.force 29 46 (.force 17 25 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32)))))))),
    (0x800000080000100, .force 2 1 (.force 63 42 (.force 23 43 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 55 4 39))))))),
    (0x8004022020000, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28))))))))),
    (0x40400000000, .force 4 8 (.force 5 6 (.force 37 53 (.force 38 55 (.force 25 51 (.force 13 49 (.force 29 17 (.force 61 45 (.fork 1 2 41))))))))),
    (0x8000000000000000, .force 1 2 (.force 4 8 (.force 5 6 (.force 37 53 (.force 38 55 (.force 36 39 (.force 41 61 (.force 33 45 (.fork 48 18 24)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_1000408010 : Winning 29 0x1089 0x1000408010 :=
  nodePacked 63 1 false
    [(0x77673323dd0d6f66, .force 46 29 (.force 42 21 (.force 38 34 (.force 23 43 (.force 55 39 (.fork 51 25 59)))))),
    (0x402020000, .force 43 23 (.force 1 2 (.force 9 6 (.force 13 5 (.force 29 46 (.force 61 45 (.fork 21 41 42))))))),
    (0x440020200000, .force 6 9 (.force 2 1 (.force 14 10 (.force 23 43 (.force 55 39 (.force 51 59 (.force 34 17 (.force 50 18 (.fork 38 25 26))))))))),
    (0x888888800800000, .force 9 6 (.force 21 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61))))))]
    [20, 38, 52] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_c000000240004,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006c40080_818000048200008)),
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8000400240004,
     True.intro⟩

public theorem win_1089_1000408020 : Winning 29 0x1089 0x1000408020 :=
  nodePacked 51 1 false
    [(0x3000b040d0006, .force 25 38 (.force 8 4 (.force 42 59 (.force 17 34 (.fork 21 29 63))))),
    (0xfff4ffc0fbb06f50, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x2400020000, .force 4 8 (.force 9 6 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_1000408040 : Winning 29 0x1089 0x1000408040 :=
  nodePacked 38 1 false
    [(0x7f77bbabcd956e26, .force 51 25 (.force 34 17 (.force 42 46 (.force 4 8 (.fork 21 55 63))))),
    (0x8080440030200110, .force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x4020a0000, .force 4 8 (.force 21 55 (.force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.force 60 20 (.fork 44 28 35)))))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_1000408100 : Winning 29 0x1089 0x1000408100 :=
  nodePacked 51 1 false
    [(0x800080006, .force 6 9 (.force 5 4 (.force 17 34 (.force 25 38 (.force 21 29 (.force 37 53 (.force 49 13 (.force 48 50 (.force 18 33 (.force 32 16 (.fork 42 47 63))))))))))),
    (0xfff0ffc0fbb16e70, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x7002704060000, .force 6 9 (.force 4 5 (.force 1 2 (.force 38 25 (.force 21 55 (.force 41 61 (.fork 35 19 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_1000408200 : Winning 29 0x1089 0x1000408200 :=
  nodePacked 51 1 false
    [(0x3000b040d0006, .force 17 34 (.force 25 38 (.force 21 29 (.force 42 63 (.fork 8 4 59))))),
    (0xfff4ffc0fbb06d70, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x2400020000, .force 4 8 (.force 1 2 (.force 38 25 (.force 21 55 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_2000408010 : Winning 29 0x1089 0x2000408010 :=
  nodePacked 63 1 false
    [(0x6000800100000006, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x1dbe399ad99d6d20, .force 9 6 (.force 21 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61)))))),
    (0x40460020200240, .force 23 43 (.force 2 1 (.force 55 39 (.force 51 59 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48)))))))),
    (0x200000402020000, .force 43 23 (.force 1 2 (.force 9 6 (.force 13 5 (.force 29 46 (.force 61 45 (.fork 21 41 42)))))))]
    [26, 38, 48] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8008000000240001,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 46 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_60024820a0_12000010208049))),
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8040000240001,
     True.intro⟩

public theorem win_1089_2000408020 : Winning 29 0x1089 0x2000408020 :=
  nodePacked 21 1 false
    [(0x377e701ef91f6e42, .force 4 8 (.force 63 42 (.force 23 43 (.fork 55 38 39)))),
    (0x40000b8100800004, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))),
    (0x8080800000000110, .force 1 2 (.force 41 61 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x800000002000000, .force 63 42 (.force 23 43 (.force 55 39 (.fork 4 8 38)))),
    (0x4000000000, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 17 29 (.force 41 57 (.fork 1 2 61)))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_2004408020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_1002000408020,
     True.intro⟩

public theorem win_1089_2000408040 : Winning 29 0x1089 0x2000408040 :=
  nodePacked 38 1 false
    [(0x77567717f11f6e06, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x88a0888008a00130, .force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))),
    (0x802000000, .force 4 8 (.force 2 1 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 48 33 (.force 16 32 (.fork 17 19 51))))))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_22000400028,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_1000002000400028,
     True.intro⟩

public theorem win_1089_2000408100 : Winning 29 0x1089 0x2000408100 :=
  nodePacked 48 1 false
    [(0xa0406000e0006, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.force 4 52 (.fork 6 5 9)))))),
    (0xbff4fbd0bbb06e70, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 36 24 (.force 6 9 (.force 1 2 (.force 4 5 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 40 44 (.fork 20 52 60)))))))))),
    (0x4000000844000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_20004020001008,
     True.intro⟩

public theorem win_1089_2000408200 : Winning 29 0x1089 0x2000408200 :=
  nodePacked 48 1 false
    [(0xeeeeeecefeae6066, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x1110111001100d10, .force 1 2 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_2004208000 : Winning 29 0x1089 0x2004208000 :=
  nodePacked 48 1 false
    [(0xffdeffdf7bde6c06, .force 4 8 (.fork 6 5 9)),
    (0x80000350, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51)))))]
    [5, 16, 53] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_8004000001011,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_8004000021001,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_8004000001101,
     True.intro⟩

public theorem win_1089_2004408000 : Winning 29 0x1089 0x2004408000 :=
  nodePacked 48 1 false
    [(0xfffeffdfbbbb6c06, .force 4 8 (.fork 6 5 9)),
    (0x40000370, .force 18 33 (.force 16 32 (.force 17 19 (.force 2 1 (.fork 34 50 51)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_8004000081008,
     True.intro⟩

public theorem win_1089_4000008012 : Winning 29 0x1089 0x4000008012 :=
  nodePacked 21 2 false
    [(0x6da790ab9d0d6d24, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46))))))),
    (0x240000000000240, .force 63 42 (.force 23 43 (.force 22 20 (.force 55 39 (.force 51 59 (.force 35 19 (.force 46 29 (.force 41 60 (.force 34 17 (.force 33 32 (.fork 37 45 52))))))))))),
    (0x20020000, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 55 39 59))))))))),
    (0x400000000, .force 9 6 (.force 63 42 (.force 46 29 (.force 23 43 (.force 55 39 (.force 51 59 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 19 28 35)))))))))),
    (0x1000000000, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 52 37 (.force 39 55 (.force 41 60 (.force 25 57 (.fork 29 17 46))))))))),
    (0x1010200000000000, .force 63 42 (.force 23 43 (.force 46 29 (.force 6 9 (.force 55 39 (.force 51 59 (.force 34 17 (.force 35 19 (.force 33 32 (.force 18 48 (.force 2 50 (.force 14 10 (.force 30 62 (.fork 22 20 26))))))))))))))]
    [20, 22, 23, 25, 30, 40, 41, 42, 43, 46, 51, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_4000108012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_4000408012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_4000808012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_4002008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_4040008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_14000008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_24000008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_44000008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_84000008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_404000008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_8004000008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_8000004000008012,
     True.intro⟩

public theorem win_1089_4000008022 : Winning 29 0x1089 0x4000008022 :=
  nodePacked 60 2 false
    [(0xeefeee8eeaee4c44, .force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56))))),
    (0x10000102110, .force 9 6 (.force 22 41 (.force 52 37 (.force 48 56 (.force 32 16 (.force 33 18 (.force 35 34 (.force 28 44 (.fork 19 25 51))))))))),
    (0x101102115010000, .force 41 22 (.force 40 20 (.force 42 43 (.force 8 4 (.force 25 59 (.fork 9 6 57)))))),
    (0x1000000000, .force 8 4 (.force 22 41 (.force 20 40 (.force 21 23 (.force 42 63 (.force 25 59 (.fork 28 19 44)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005600000_d2000001,
     True.intro⟩

public theorem win_1089_4000008042 : Winning 29 0x1089 0x4000008042 :=
  nodePacked 22 2 false
    [(0xceefe087fe8f6e24, .force 4 8 (.force 60 41 (.force 20 40 (.fork 52 36 37)))),
    (0x10000100110, .force 52 37 (.force 60 41 (.force 48 56 (.force 33 18 (.force 32 16 (.force 35 34 (.force 19 51 (.fork 28 25 44)))))))),
    (0x20001c0800200000, .force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.fork 60 41 56))))),
    (0x110003001000000, .force 8 4 (.force 60 41 (.force 20 40 (.force 21 23 (.force 42 63 (.force 25 59 (.fork 28 19 44)))))))]
    [41, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_42000001024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_8000002000001024,
     True.intro⟩

public theorem win_1089_4000008102 : Winning 29 0x1089 0x4000008102 :=
  nodePacked 22 2 false
    [(0xce6ec085fa8f6e64, .force 60 41 (.force 20 40 (.force 52 37 (.force 36 4 (.fork 48 24 56))))),
    (0x800c1000300010, .force 37 52 (.force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.force 49 13 (.force 48 50 (.fork 33 18 45))))))))),
    (0x3101330a05000000, .force 6 9 (.force 5 4 (.force 37 52 (.force 21 53 (.force 63 42 (.fork 23 20 43)))))),
    (0x10002000000000, .force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.force 17 34 (.force 21 29 (.force 23 20 (.fork 63 42 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_4000008202 : Winning 29 0x1089 0x4000008202 :=
  nodePacked 60 2 false
    [(0xeefeee8eeaee4c44, .force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56))))),
    (0x110, .force 44 28 (.force 40 20 (.force 36 32 (.force 22 41 (.force 52 37 (.fork 48 24 56)))))),
    (0x10110010000, .force 4 8 (.force 22 41 (.force 52 37 (.force 36 20 (.fork 48 24 56))))),
    (0x100000, .force 4 8 (.force 22 41 (.force 52 37 (.force 48 56 (.force 32 16 (.force 33 18 (.force 35 34 (.force 28 44 (.fork 19 25 51))))))))),
    (0x101001005000000, .force 22 41 (.force 37 52 (.force 4 8 (.force 5 6 (.force 21 53 (.fork 20 23 40)))))),
    (0x102000000000, .force 40 20 (.force 41 22 (.force 42 43 (.force 8 4 (.force 56 24 (.force 59 25 (.force 58 57 (.fork 26 10 11))))))))]
    [5, 13] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005600000_d2000001,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005600000_e2000001,
     True.intro⟩

public theorem win_1089_400000a010 : Winning 29 0x1089 0x400000a010 :=
  nodePacked 21 1 false
    [(0x6000800080000006, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46))))))),
    (0xfff50bf5f8f4f60, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x1000200020500000, .force 2 1 (.force 63 42 (.force 23 43 (.force 55 39 (.force 51 59 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))),
    (0x10000000000, .force 1 2 (.force 9 6 (.force 41 61 (.force 22 60 (.force 23 20 (.force 25 57 (.force 29 17 (.fork 63 42 43)))))))),
    (0x20000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 52 37 (.force 60 40 (.force 48 56 (.force 16 32 (.fork 24 28 36))))))))),
    (0x40000000000, .force 1 2 (.force 9 6 (.force 41 61 (.force 22 60 (.force 23 20 (.force 25 57 (.force 29 17 (.fork 63 43 46)))))))),
    (0x80000000000, .force 1 2 (.force 9 6 (.force 41 61 (.force 22 60 (.force 23 20 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 44 28 (.force 36 32 (.force 24 48 (.force 8 56 (.force 25 59 (.fork 9 6 57)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_400000a020 : Winning 29 0x1089 0x400000a020 :=
  nodePacked 60 1 false
    [(0x10000100002, .force 9 6 (.force 22 41 (.force 52 37 (.force 48 56 (.force 32 16 (.force 33 18 (.force 35 34 (.force 28 44 (.fork 19 25 51))))))))),
    (0xa0400e0000e00044, .force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56))))),
    (0x4fbff0bfff0f4f10, .force 1 2 (.force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_400000a040 : Winning 29 0x1089 0x400000a040 :=
  nodePacked 22 1 false
    [(0xefeccc05f9af4e26, .force 4 8 (.force 52 37 (.force 60 41 (.fork 20 36 40)))),
    (0x1310ba06100110, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x230000000000, .force 2 1 (.force 4 8 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 52 36 37)))))),
    (0x1000000000000000, .force 2 1 (.force 42 62 (.force 63 21 (.force 23 43 (.force 55 39 (.force 8 4 (.fork 59 25 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_400000a100 : Winning 29 0x1089 0x400000a100 :=
  nodePacked 60 1 false
    [(0xa040000000800046, .force 22 41 (.force 52 37 (.force 20 40 (.force 36 4 (.fork 48 24 56))))),
    (0x4fbff0bfff0f4e30, .force 40 20 (.force 41 22 (.force 42 43 (.force 1 2 (.fork 21 61 63))))),
    (0x10000100000, .force 6 9 (.force 2 1 (.force 5 4 (.force 22 41 (.force 42 62 (.force 21 63 (.fork 37 52 53))))))),
    (0xe0000600000, .force 6 9 (.force 4 5 (.force 1 2 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_400000a200 : Winning 29 0x1089 0x400000a200 :=
  nodePacked 60 1 false
    [(0xa0400e0000e00044, .force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56))))),
    (0x4fbff0bfff0f4d30, .force 1 2 (.force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x10000100000, .force 4 8 (.force 2 1 (.force 5 6 (.force 22 41 (.force 42 62 (.force 37 52 (.fork 21 53 63)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005600000_e2000001,
     True.intro⟩

public theorem win_1089_400000c010 : Winning 29 0x1089 0x400000c010 :=
  nodePacked 21 1 false
    [(0x6, .force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 55 39 (.force 51 59 (.force 34 17 (.force 35 19 (.force 33 32 (.fork 37 45 52))))))))))),
    (0x4fbb70bf7b8f2b20, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x3040000000500440, .force 2 1 (.force 63 42 (.force 23 43 (.force 55 39 (.force 51 59 (.force 34 17 (.force 35 19 (.force 33 32 (.fork 18 48 50))))))))),
    (0x8d0080000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 37 52 (.force 5 53 (.fork 9 6 13))))))),
    (0x20000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 52 37 (.force 60 40 (.force 48 56 (.force 16 32 (.fork 24 28 36))))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 44 28 (.force 36 32 (.force 24 48 (.force 8 56 (.force 25 59 (.fork 9 6 57)))))))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_400400c010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_400400000c010,
     True.intro⟩

public theorem win_1089_400000c020 : Winning 29 0x1089 0x400000c020 :=
  nodePacked 48 1 false
    [(0x8008f080e0006, .force 4 8 (.force 36 24 (.force 52 20 (.force 22 37 (.fork 60 41 56))))),
    (0xfff2ff30f3f02f50, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60)))))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_800c000008010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_c008008010,
     True.intro⟩

public theorem win_1089_400000c100 : Winning 29 0x1089 0x400000c100 :=
  nodePacked 48 1 false
    [(0x2, .force 18 33 (.force 32 16 (.force 6 9 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 5 52))))))),
    (0x8000f000e0004, .force 6 9 (.force 4 5 (.force 36 24 (.force 52 20 (.force 22 37 (.fork 60 41 56)))))),
    (0xfff2ffb0fbf02e70, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0x10000, .force 6 9 (.force 4 5 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_2800c000008000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_2000c008008000,
     True.intro⟩

public theorem win_1089_400000c200 : Winning 29 0x1089 0x400000c200 :=
  nodePacked 48 1 false
    [(0x8000f000e2026, .force 4 8 (.force 36 24 (.force 52 20 (.force 22 37 (.fork 60 41 56))))),
    (0xfff2ffb0fbf00d50, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60)))))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1800c000008000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1000c008008000,
     True.intro⟩

public theorem win_1089_4002008010 : Winning 29 0x1089 0x4002008010 :=
  nodePacked 21 1 false
    [(0x4, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 5 13 (.fork 37 52 53)))))))),
    (0xfff78bf7d0f6f60, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xc000850080900000, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.fork 22 52 60)))))),
    (0x3000020000000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))))]
    [1, 22] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_4002008012,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010c9_4002408210),
     True.intro⟩

public theorem win_1089_4002008020 : Winning 29 0x1089 0x4002008020 :=
  nodePacked 48 1 false
    [(0xe002e00062006, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0xfff0ff90fdf84f50, .force 1 2 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x10000, .force 24 36 (.force 9 6 (.force 8 4 (.force 11 10 (.force 56 40 (.force 41 26 (.fork 60 22 52))))))),
    (0x100000000, .force 4 8 (.force 36 24 (.force 52 20 (.force 22 37 (.fork 60 41 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_4002008040 : Winning 29 0x1089 0x4002008040 :=
  nodePacked 22 1 false
    [(0xe0002c0040800006, .force 8 4 (.force 60 41 (.force 40 20 (.force 56 24 (.fork 52 37 48))))),
    (0xfffd0bfbd1f6f30, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x1000000000200000, .force 2 1 (.force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.force 18 33 (.force 16 32 (.force 17 19 (.fork 34 50 51))))))))),
    (0x30000000000, .force 2 1 (.force 4 8 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 52 36 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_4002008100 : Winning 29 0x1089 0x4002008100 :=
  nodePacked 42 1 false
    [(0x4000000000000006, .force 6 9 (.force 5 4 (.force 21 63 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0xfff78bf7d0f6e70, .force 2 1 (.force 22 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 21 63 (.force 2 1 (.force 22 62 (.force 37 52 (.force 5 53 (.fork 6 4 9)))))),
    (0x200000, .force 2 1 (.force 22 62 (.force 37 52 (.force 32 47 (.force 41 60 (.force 48 16 (.fork 33 18 45))))))),
    (0x400000, .force 1 2 (.force 6 9 (.force 5 4 (.force 21 63 (.force 41 61 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 32 16 47))))))))),
    (0x3000800080000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 4 (.force 22 62 (.force 37 52 (.fork 21 53 63))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 37 52 (.force 60 41 (.force 40 20 (.force 44 28 (.fork 32 36 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_4002008200 : Winning 29 0x1089 0x4002008200 :=
  nodePacked 41 1 false
    [(0xe0002c0040a00006, .force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52)))))),
    (0xfffd1bfbd0f6d70, .force 1 2 (.force 21 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x100000, .force 1 2 (.force 4 8 (.force 5 6 (.force 21 61 (.force 37 53 (.fork 22 52 60)))))),
    (0x400000, .force 1 2 (.force 8 4 (.force 21 61 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28))))))))),
    (0x1000000000000000, .force 1 2 (.force 4 8 (.force 5 6 (.force 21 61 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_4004008010 : Winning 29 0x1089 0x4004008010 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46))))))),
    (0xffa789f7b0f2f60, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x500000, .force 2 1 (.force 63 42 (.force 23 43 (.force 55 39 (.force 51 59 (.force 34 17 (.force 35 19 (.force 33 32 (.fork 18 48 50))))))))),
    (0xc000850080800000, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 22 52 (.fork 41 60 61)))))),
    (0x1000020000000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))))]
    [14, 37, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_400400c010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_6004008010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_1004004008010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_4004004008010,
     True.intro⟩

public theorem win_1089_4004008020 : Winning 29 0x1089 0x4004008020 :=
  nodePacked 48 1 false
    [(0x8000f000e2206, .force 4 8 (.force 36 24 (.force 52 20 (.force 22 37 (.fork 60 41 56))))),
    (0xfff2ffb0fbf00d50, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60)))))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_800c000008010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_8004008008010,
     True.intro⟩

public theorem win_1089_4004008100 : Winning 29 0x1089 0x4004008100 :=
  nodePacked 37 1 false
    [(0x1000020000000006, .force 6 9 (.force 5 4 (.force 21 53 (.force 63 42 (.force 22 52 (.fork 23 20 43)))))),
    (0xede9fd9ff9bf0810, .force 22 52 (.force 9 6 (.force 1 2 (.force 13 5 (.force 25 49 (.fork 41 57 60)))))),
    (0x202000002002660, .force 2 1 (.force 22 52 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41)))))),
    (0x400000, .force 1 2 (.force 6 9 (.force 5 4 (.force 21 53 (.force 41 61 (.force 45 33 (.force 42 63 (.force 47 32 (.force 44 46 (.force 40 43 (.fork 60 20 28))))))))))),
    (0x10000000000000, .force 1 2 (.force 6 9 (.force 5 4 (.force 21 53 (.force 41 61 (.force 45 33 (.force 42 63 (.force 47 32 (.force 44 46 (.force 40 43 (.fork 60 20 22)))))))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_40002004101,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_800040002004001,
     True.intro⟩

public theorem win_1089_4004008200 : Winning 29 0x1089 0x4004008200 :=
  nodePacked 48 1 false
    [(0x8000f000e2026, .force 4 8 (.force 36 24 (.force 52 20 (.force 22 37 (.fork 60 41 56))))),
    (0xfff2ffb0fbf00d50, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60)))))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1800c000008000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_18004008008000,
     True.intro⟩

public theorem win_1089_400400c000 : Winning 29 0x1089 0x400400c000 :=
  nodePacked 50 1 false
    [(0xfffaff9ffbff2c06, .force 6 9 (.fork 4 5 8)),
    (0x360, .force 2 1 (.force 18 34 (.force 48 33 (.force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.force 52 4 (.force 22 37 (.force 21 23 (.fork 42 62 63)))))))))))]
    [4, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206300000_1000001440008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206300000_1001000000440008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206300000_1020000440008,
     True.intro⟩

public theorem win_1089_4004400200 : Winning 29 0x1089 0x4004400200 :=
  nodePacked 18 1 false
    [(0x400a442c000a8006, .force 4 8 (.force 48 33 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))),
    (0xbfb0bb91fbb02d30, .force 1 2 (.force 33 48 (.force 17 49 (.force 51 34 (.fork 19 16 35))))),
    (0x1000000010000, .force 2 1 (.force 8 4 (.force 15 11 (.force 5 10 (.force 14 13 (.force 34 50 (.force 51 17 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63)))))))))))]
    [6, 14, 33, 50, 54] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_2002200420,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_2002202400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_2402200400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_2002002200400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_20002002200400,
     True.intro⟩

public theorem win_1089_6004008000 : Winning 29 0x1089 0x6004008000 :=
  nodePacked 48 1 false
    [(0xfffaff8ff0ff2c06, .force 36 24 (.force 6 9 (.fork 4 5 8))),
    (0xb000370, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51)))))]
    [14, 36, 50] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_800c000009000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_800400000b000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_8004008009000,
     True.intro⟩

end TicTacToe.Qubic
