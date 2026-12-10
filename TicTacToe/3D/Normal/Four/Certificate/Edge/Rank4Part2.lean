module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100b_22200000004 : Winning 29 0x100b 0x22200000004 :=
  nodePacked 45 4 false
    [(0x8080, .force 9 6 (.force 4 8 (.force 13 5 (.force 29 61 (.force 63 46 (.force 21 42 (.force 25 17 (.fork 38 51 55)))))))),
    (0x100000004000900, .force 9 6 (.force 13 5 (.force 29 61 (.force 46 63 (.force 44 47 (.force 60 28 (.fork 15 14 30))))))),
    (0xfeffddddfbff4000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))]
    [4, 5, 6, 9, 10, 13] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2b008_22204080,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2b008_22204020,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2b008_22204040,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2b008_22204200,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2b008_22204400,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2b808_22204082),
     True.intro⟩

public theorem win_100b_42000000014 : Winning 29 0x100b 0x42000000014 :=
  nodePacked 22 5 false
    [(0xedb7699eedb7eda0, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0x240000000000240, .force 41 60 (.force 21 61 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))),
    (0x80000, .force 6 9 (.force 38 54 (.force 41 60 (.force 21 61 (.force 23 20 (.force 35 44 (.force 51 25 (.force 17 34 (.force 49 33 (.force 50 48 (.force 14 26 (.force 15 13 (.force 7 11 (.fork 39 27 55)))))))))))))),
    (0x2000000, .force 6 9 (.force 38 54 (.force 41 60 (.force 21 61 (.force 23 20 (.force 35 44 (.force 51 19 (.force 17 34 (.force 49 33 (.force 50 48 (.force 14 26 (.force 15 13 (.force 7 11 (.fork 39 27 55)))))))))))))),
    (0x1000100010000000, .force 6 9 (.force 38 54 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))),
    (0x8004000000000, .force 9 6 (.force 5 13 (.force 10 15 (.force 11 8 (.force 41 60 (.force 21 61 (.force 23 20 (.force 26 56 (.force 31 16 (.force 27 19 (.fork 43 59 63)))))))))))]
    [32, 41, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20800d_24800000082,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20800d_64000000082,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20800d_124000000082,
     True.intro⟩

public theorem win_100b_42000008004 : Winning 29 0x100b 0x42000008004 :=
  nodePacked 22 4 false
    [(0xedb6691ee1b76db0, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0x24800c00a080240, .force 8 4 (.force 60 41 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48)))))),
    (0x1000100010000000, .force 6 9 (.force 38 54 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))),
    (0x20000000000, .force 6 9 (.force 4 8 (.force 38 54 (.force 21 55 (.force 20 23 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))))]
    [26, 32, 47, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20800d_24002001002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20800d_24800001002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20800d_124000001002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20800d_8024000001002,
     True.intro⟩

public theorem win_100b_a0000000024 : Winning 29 0x100b 0xa0000000024 :=
  nodePacked 42 4 false
    [(0x80000000000110, .force 6 9 (.force 63 21 (.force 46 29 (.force 38 34 (.force 25 51 (.force 22 54 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 26 27 (.force 18 30 (.fork 48 33 36))))))))))))),
    (0x7d77b1bbfdddecc0, .force 4 8 (.force 21 63 (.force 38 55 (.force 51 25 (.fork 34 17 46))))),
    (0x8200400000000200, .force 8 4 (.force 25 59 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))),
    (0x20000, .force 9 6 (.force 4 8 (.force 21 63 (.force 38 55 (.force 34 46 (.force 51 25 (.force 35 19 (.force 32 33 (.force 37 47 (.force 36 39 (.fork 48 16 24))))))))))),
    (0x200000, .force 8 4 (.force 6 9 (.force 25 59 (.force 38 51 (.force 34 46 (.force 22 54 (.force 28 19 (.force 60 44 (.force 40 20 (.force 24 56 (.force 36 48 (.force 37 39 (.force 49 13 (.force 33 17 (.fork 32 35 47))))))))))))))),
    (0x2000000, .force 9 6 (.force 4 8 (.force 21 63 (.force 38 55 (.force 34 46 (.force 51 17 (.force 35 19 (.force 32 33 (.force 37 47 (.force 36 39 (.fork 48 16 24))))))))))),
    (0x400000000, .force 8 4 (.force 6 9 (.force 25 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 35 38))))))))),
    (0x4000000000, .force 8 4 (.force 6 9 (.force 25 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))),
    (0x8000000000000, .force 8 4 (.force 6 9 (.force 25 59 (.force 63 21 (.force 46 29 (.force 38 34 (.force 22 54 (.force 28 19 (.force 60 44 (.force 40 20 (.force 24 56 (.force 36 48 (.force 62 61 (.force 14 30 (.fork 26 27 50)))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_a0000000404 : Winning 29 0x100b 0xa0000000404 :=
  nodePacked 42 4 false
    [(0x10, .force 6 9 (.force 63 21 (.force 46 29 (.force 38 34 (.force 25 51 (.force 22 54 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 26 27 (.force 18 30 (.fork 48 33 36))))))))))))),
    (0x77f7b1bbd5dfa2a0, .force 8 4 (.force 25 59 (.force 38 51 (.force 63 21 (.fork 46 29 34))))),
    (0x800000008000900, .force 63 21 (.force 46 29 (.force 34 38 (.force 17 51 (.force 33 49 (.force 48 18 (.fork 32 16 35))))))),
    (0x4000004000, .force 6 9 (.force 8 4 (.force 25 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))),
    (0x200000, .force 8 4 (.force 6 9 (.force 25 59 (.force 38 51 (.force 34 46 (.force 22 54 (.force 28 19 (.force 60 44 (.force 40 20 (.force 24 56 (.force 36 48 (.force 37 39 (.force 49 13 (.force 33 17 (.fork 32 35 47))))))))))))))),
    (0x2000000, .force 4 8 (.force 21 63 (.force 38 55 (.force 34 46 (.force 51 17 (.force 35 19 (.force 32 33 (.force 37 47 (.force 5 53 (.fork 9 6 13)))))))))),
    (0x8000400020000000, .force 8 4 (.force 25 59 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))),
    (0x400000000, .force 6 9 (.force 8 4 (.force 25 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 35 38))))))))),
    (0x8000000000000, .force 8 4 (.force 6 9 (.force 25 59 (.force 63 21 (.force 46 29 (.force 38 34 (.force 22 54 (.force 28 19 (.force 60 44 (.force 40 20 (.force 24 56 (.force 36 48 (.force 62 61 (.force 14 30 (.fork 26 27 50)))))))))))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20100d_c00222,
     True.intro⟩

public theorem win_100b_a0000002004 : Winning 29 0x100b 0xa0000002004 :=
  nodePacked 42 4 false
    [(0x110, .force 6 9 (.force 63 21 (.force 46 29 (.force 38 34 (.force 25 51 (.force 22 54 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 26 27 (.force 18 30 (.fork 48 33 36))))))))))))),
    (0x7d75b19bfdddcce0, .force 4 8 (.force 21 63 (.force 38 55 (.force 51 25 (.fork 34 17 46))))),
    (0x8200402000000200, .force 8 4 (.force 25 59 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))),
    (0x8a004402020000, .force 8 4 (.force 9 6 (.force 10 11 (.force 26 58 (.force 21 63 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))))),
    (0x200000, .force 8 4 (.force 9 6 (.force 10 11 (.force 59 25 (.force 58 26 (.force 56 57 (.force 24 40 (.force 48 36 (.force 33 18 (.force 63 53 (.force 29 46 (.force 49 17 (.fork 51 50 55)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_a0000008004 : Winning 29 0x100b 0xa0000008004 :=
  nodePacked 42 4 false
    [(0x800000000000110, .force 6 9 (.force 63 21 (.force 46 29 (.force 38 34 (.force 25 51 (.force 22 54 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 62 61 (.force 14 30 (.fork 26 27 50))))))))))))),
    (0x777731bb7ddd6ee0, .force 4 8 (.force 21 63 (.force 38 55 (.force 34 46 (.fork 51 17 25))))),
    (0x88c04480020000, .force 8 4 (.force 9 6 (.force 10 11 (.force 59 25 (.force 58 26 (.force 56 57 (.force 24 40 (.force 48 36 (.fork 63 21 53))))))))),
    (0x8000000000200000, .force 8 4 (.force 9 6 (.force 10 11 (.force 59 25 (.force 58 26 (.force 56 57 (.force 24 40 (.force 48 36 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))))))),
    (0x2000000, .force 9 6 (.force 4 8 (.force 5 13 (.force 21 63 (.force 38 55 (.force 37 53 (.force 36 39 (.force 48 24 (.fork 32 16 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_222000000004 : Winning 29 0x100b 0x222000000004 :=
  nodePacked 33 4 false
    [(0x10000000400aff0, .force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))),
    (0xfeffddddfbff4000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_400000200104 : Winning 29 0x100b 0x400000200104 :=
  nodePacked 22 4 false
    [(0xefb7adbfed97e0b0, .force 6 9 (.force 38 54 (.force 25 51 (.force 60 41 (.fork 28 19 44))))),
    (0x48000000000e40, .force 60 41 (.force 28 44 (.force 20 40 (.force 24 16 (.force 25 19 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))),
    (0x104010080000, .force 9 6 (.force 13 5 (.force 41 60 (.force 25 57 (.force 37 49 (.force 7 52 (.fork 15 11 14))))))),
    (0x2000000, .force 60 41 (.force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.force 52 4 (.force 37 7 (.force 38 39 (.fork 6 9 54))))))))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 26 27 (.force 14 50 (.force 15 13 (.fork 30 18 45))))))))))),
    (0x1000000000000000, .force 6 9 (.force 38 54 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000200014 : Winning 29 0x100b 0x2000000200014 :=
  nodePacked 38 5 false
    [(0xefb5ed97dd95cda0, .force 6 9 (.force 22 54 (.force 41 60 (.force 51 25 (.fork 35 19 44))))),
    (0x400020200a2000, .force 9 6 (.force 25 51 (.force 41 57 (.force 60 22 (.fork 44 28 35))))),
    (0x400000, .force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 25 51 (.force 42 59 (.force 46 34 (.force 63 29 (.force 58 26 (.force 41 57 (.fork 43 23 40))))))))))),
    (0x8000800000000, .force 6 9 (.force 22 54 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 52 7 (.fork 48 24 56))))))))),
    (0x20000000000, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))))),
    (0x100000000000, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 41 (.force 20 40 (.force 24 16 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))))),
    (0x1000000000000000, .force 6 9 (.force 22 54 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.force 26 30 (.force 14 50 (.force 15 13 (.force 37 48 (.fork 7 11 52)))))))))))]
    [6, 9, 25] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_8000200000000a2,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_800020000000482,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_800060000000082,
     True.intro⟩

public theorem win_100b_2000000200024 : Winning 29 0x100b 0x2000000200024 :=
  nodePacked 60 4 false
    [(0x111011001110110, .force 28 44 (.force 22 41 (.force 25 19 (.force 6 9 (.fork 38 51 54))))),
    (0xeecceecfeeceeec0, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 20 40 (.force 4 8 (.force 36 52 (.force 38 51 (.force 37 39 (.force 33 45 (.fork 48 18 24))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20000000001211,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20000000000311,
     True.intro⟩

public theorem win_100b_2000000200044 : Winning 29 0x100b 0x2000000200044 :=
  nodePacked 60 4 false
    [(0x11000000000010, .force 20 40 (.force 28 44 (.force 16 24 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35))))))),
    (0xeeeceeefeeceaaa0, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x100, .force 20 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))),
    (0x100011001010000, .force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.force 5 13 (.force 10 15 (.fork 8 4 11))))))))]
    [10, 14, 20, 28, 44] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_b0000000000201,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_70000000000201,
     moveForcesPacked 22 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004648000_10004c0000088),
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004700020_30000000840201),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_30000040000201,
     True.intro⟩

public theorem win_100b_2000000200104 : Winning 29 0x100b 0x2000000200104 :=
  nodePacked 22 4 false
    [(0x22a8000000004650, .force 60 41 (.force 28 44 (.force 20 40 (.force 24 16 (.force 25 19 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))),
    (0xcd55fdb7ed97a8a0, .force 9 6 (.force 41 60 (.force 25 57 (.force 51 38 (.fork 19 28 35))))),
    (0x2080000, .force 60 41 (.force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 52 4 (.force 37 7 (.force 38 39 (.fork 6 9 54))))))))),
    (0x1000000010000000, .force 6 9 (.force 38 54 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.force 26 30 (.force 14 50 (.force 15 13 (.force 37 48 (.fork 7 11 52))))))))))),
    (0x800000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0x4000000000, .force 9 6 (.force 5 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.force 26 30 (.force 11 56 (.fork 15 7 10))))))))))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 26 27 (.force 18 30 (.fork 48 33 36))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000200204 : Winning 29 0x100b 0x2000000200204 :=
  nodePacked 60 4 false
    [(0x110000000000d10, .force 20 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))),
    (0xeeeceeefeecee0e0, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x1000010010000, .force 20 40 (.force 4 8 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))),
    (0x100000, .force 28 44 (.force 4 8 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.force 7 5 (.force 37 52 (.force 36 39 (.force 48 24 (.fork 15 11 26))))))))))),
    (0x11001000000, .force 41 22 (.force 8 4 (.force 44 28 (.force 38 35 (.force 25 51 (.force 42 59 (.force 46 34 (.force 45 47 (.force 15 30 (.force 13 14 (.fork 29 61 63)))))))))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20000040000281,
     True.intro⟩

public theorem win_100b_2000000200404 : Winning 29 0x100b 0x2000000200404 :=
  nodePacked 60 4 false
    [(0xefb5edb7ed97e0b0, .force 6 9 (.force 28 44 (.force 22 41 (.force 25 19 (.fork 38 51 54))))),
    (0x100, .force 22 41 (.force 28 44 (.force 25 19 (.force 38 51 (.fork 6 9 54))))),
    (0x40024802480a00, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x8000010000000, .force 20 40 (.force 22 41 (.force 4 8 (.force 52 36 (.force 7 37 (.fork 6 5 9)))))),
    (0x100000000000, .force 20 40 (.force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 24 16 (.force 26 27 (.force 18 30 (.fork 48 33 36))))))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_b0000000000201,
     True.intro⟩

public theorem win_100b_2000000200804 : Winning 29 0x100b 0x2000000200804 :=
  nodePacked 60 4 false
    [(0x10011181110110, .force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.fork 6 9 54))))),
    (0xefe0eeee6acee6e0, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0xd100014000000, .force 8 4 (.force 41 22 (.force 9 6 (.force 25 57 (.force 5 13 (.force 42 59 (.fork 40 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000202004 : Winning 29 0x100b 0x2000000202004 :=
  nodePacked 25 4 false
    [(0xefb0edbfed97cdb0, .force 6 9 (.force 38 51 (.force 22 54 (.force 60 41 (.fork 28 19 44))))),
    (0x240, .force 51 38 (.force 17 34 (.force 19 35 (.force 18 16 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))),
    (0x104d100010480000, .force 8 4 (.force 9 6 (.force 41 57 (.force 42 59 (.force 40 43 (.force 56 24 (.fork 11 10 26))))))),
    (0x4000000000, .force 4 8 (.force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))))),
    (0x20000000000, .force 4 8 (.force 6 9 (.force 7 5 (.force 38 51 (.force 22 54 (.force 28 19 (.force 60 44 (.force 20 40 (.fork 52 36 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000208004 : Winning 29 0x100b 0x2000000208004 :=
  nodePacked 60 4 false
    [(0x111011001110110, .force 22 41 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0xeeeceeefeece6ee0, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x100010000000, .force 20 40 (.force 4 8 (.force 6 9 (.force 7 5 (.force 22 41 (.fork 52 36 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_4000400200004 : Winning 29 0x100b 0x4000400200004 :=
  nodePacked 18 4 false
    [(0x10, .force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 48 33 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32))))))))),
    (0xee60, .force 4 8 (.force 48 33 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))),
    (0xfffbfffbffdb0080, .force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2800d_2000200400802,
     True.intro⟩

public theorem win_100b_8000002000014 : Winning 29 0x100b 0x8000002000014 :=
  nodePacked 21 5 false
    [(0x7f7f1fffd0feee0, .force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60)))),
    (0x70000a0000d00100, .force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))),
    (0x40000000000, .force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))),
    (0x8800000000000000, .force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8000002000024 : Winning 29 0x100b 0x8000002000024 :=
  nodePacked 60 4 false
    [(0x4ff7f0ffed07efd0, .force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63)))),
    (0xa0000e0000e80000, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x10000100000, .force 41 22 (.force 21 61 (.force 4 8 (.force 38 55 (.fork 44 28 35))))),
    (0x10000000, .force 22 41 (.force 20 40 (.force 21 23 (.force 4 8 (.force 38 55 (.fork 6 9 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8000002000044 : Winning 29 0x100b 0x8000002000044 :=
  nodePacked 60 4 false
    [(0x4fb7f0bfed07abb0, .force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63)))),
    (0xa0400e4000e80000, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x10000100000, .force 41 22 (.force 21 61 (.force 4 8 (.force 38 55 (.fork 44 28 35))))),
    (0x10000000, .force 4 8 (.force 22 41 (.force 20 40 (.force 21 23 (.force 52 36 (.force 37 7 (.force 53 5 (.fork 55 38 54))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_b0020000000008,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_70020000000008,
     True.intro⟩

public theorem win_100b_8000002000104 : Winning 29 0x100b 0x8000002000104 :=
  nodePacked 42 4 false
    [(0x777f0fffd8feef0, .force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))),
    (0x70000b0000500000, .force 9 6 (.force 21 63 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))),
    (0x880000000000000, .force 9 6 (.force 63 21 (.force 43 23 (.force 40 41 (.force 29 46 (.force 13 5 (.force 61 45 (.fork 60 20 62))))))))]
    [21, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20100d_8044000000012,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20100d_8008004000000012,
     True.intro⟩

public theorem win_100b_8000002000204 : Winning 29 0x100b 0x8000002000204 :=
  nodePacked 41 4 false
    [(0x4777f0ffed87edf0, .force 21 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))),
    (0x880010010080000, .force 21 61 (.force 8 4 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x100000, .force 8 4 (.force 21 61 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 22 28)))))))),
    (0xa000080000200000, .force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.force 4 8 (.fork 36 48 52)))))),
    (0x400000, .force 8 4 (.force 21 61 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28))))))))]
    [42, 60] (by decide +kernel)
    ⟨moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 21 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_100400700d088_100c003008402840))))),
     moveForcesPacked 21 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 22 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_100400700d088_100c003008402840))))),
     True.intro⟩

public theorem win_100b_8000002000404 : Winning 29 0x100b 0x8000002000404 :=
  nodePacked 60 4 false
    [(0x4ff7f0ffed07abb0, .force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63)))),
    (0x4000, .force 6 9 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0xa0000e0000e80000, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x10000100000, .force 41 22 (.force 21 61 (.force 4 8 (.force 38 55 (.fork 44 28 35))))),
    (0x10000000, .force 20 40 (.force 4 8 (.force 22 41 (.force 52 36 (.force 7 37 (.fork 6 5 9))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_b0020000000008,
     True.intro⟩

public theorem win_100b_8000002000804 : Winning 29 0x100b 0x8000002000804 :=
  nodePacked 60 4 false
    [(0xff7f0ffed87e7f0, .force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63)))),
    (0xe0000e0000680000, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x10000100000, .force 41 22 (.force 21 61 (.force 4 8 (.force 38 55 (.fork 44 28 35))))),
    (0x10000000, .force 20 40 (.force 4 8 (.force 52 36 (.force 56 48 (.force 22 41 (.force 7 37 (.fork 6 5 9)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8000002002004 : Winning 29 0x100b 0x8000002002004 :=
  nodePacked 60 4 false
    [(0x4ff5f0dfed07cff0, .force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63)))),
    (0xa0000e0000e80000, .force 8 4 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))),
    (0x10000100000, .force 41 22 (.force 21 61 (.force 4 8 (.force 38 55 (.fork 44 28 35))))),
    (0x10000000, .force 6 9 (.force 20 40 (.force 4 8 (.force 7 5 (.force 52 36 (.fork 22 37 41))))))]
    [37, 49] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20020000001048,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20020000000248,
     True.intro⟩

public theorem win_100b_8000002008004 : Winning 29 0x100b 0x8000002008004 :=
  nodePacked 36 4 false
    [(0xe6e6ea6fe4ee6ee0, .force 4 8 (.force 20 52 (.force 60 40 (.force 28 44 (.fork 24 16 48))))),
    (0x810040000010000, .force 8 4 (.force 24 48 (.force 40 56 (.force 60 20 (.fork 44 28 32))))),
    (0x100110011000000, .force 4 8 (.force 6 9 (.force 7 5 (.force 52 20 (.force 22 37 (.force 38 54 (.force 21 55 (.fork 41 60 61)))))))),
    (0x1000000000000, .force 4 8 (.force 20 52 (.force 60 40 (.force 41 22 (.force 21 61 (.force 38 55 (.fork 44 28 35))))))),
    (0x1000000000000000, .force 48 24 (.force 4 8 (.force 33 18 (.force 6 9 (.force 52 20 (.force 7 5 (.force 37 22 (.force 39 38 (.force 23 55 (.force 17 49 (.force 63 43 (.force 42 21 (.fork 32 16 47)))))))))))))]
    [4, 8, 20, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_28809_8000040000001082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_28809_8000040000001084,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_28809_8000040200001080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_28809_8000440000001080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_28809_8000040020001080,
     True.intro⟩

public theorem win_100b_8020000000204 : Winning 29 0x100b 0x8020000000204 :=
  nodePacked 48 4 false
    [(0xecf6eceeeceeece0, .force 16 32 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60))))),
    (0x1100000000000100, .force 16 32 (.force 24 36 (.force 28 20 (.force 18 33 (.force 19 17 (.force 25 22 (.force 26 27 (.force 21 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))))))))),
    (0x10000000, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x100000000000, .force 16 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))]
    [4, 16, 20, 24, 25, 32, 36, 40, 57] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_2000400002a000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_2000400010a000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_2000400001a000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_2000401000a000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_2000400000b000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_2000400080a000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_2000400008a000,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_2002e00020_2000000410008a),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_2000400000e000,
     True.intro⟩

public theorem win_100b_8020000002004 : Winning 29 0x100b 0x8020000002004 :=
  nodePacked 20 4 false
    [(0xeee6eceefeeecee0, .force 4 8 (.force 36 52 (.force 48 24 (.force 32 16 (.fork 40 44 60))))),
    (0x1101010101010000, .force 4 8 (.force 6 9 (.force 7 5 (.force 52 36 (.force 22 37 (.force 21 23 (.fork 38 54 55))))))),
    (0x10100000000000, .force 8 4 (.force 40 60 (.force 24 56 (.force 48 36 (.fork 16 28 32)))))]
    [4, 8, 36] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21019_1000004000000182,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21019_1000004000000184,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21019_1000004200000180,
     True.intro⟩

public theorem win_100b_8020000008004 : Winning 29 0x100b 0x8020000008004 :=
  nodePacked 48 4 false
    [(0xe000ec00f6e06ee0, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0xef6006e000e0000, .force 16 32 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60))))),
    (0x100, .force 9 6 (.force 5 13 (.force 16 32 (.force 24 36 (.force 28 20 (.force 44 60 (.force 18 33 (.force 19 17 (.force 25 22 (.force 27 26 (.force 23 31 (.force 63 43 (.force 53 58 (.fork 21 37 42)))))))))))))),
    (0x100000000, .force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 52 20 (.force 56 60 (.force 6 9 (.force 7 5 (.force 37 22 (.force 39 38 (.force 23 55 (.force 63 43 (.force 29 46 (.fork 21 25 42)))))))))))))),
    (0x100000000000000, .force 4 8 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x100000000000, .force 16 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x1000000000000000, .force 9 6 (.force 16 32 (.force 24 36 (.force 28 20 (.force 18 33 (.force 19 17 (.force 25 22 (.force 27 26 (.force 23 31 (.force 63 43 (.force 42 21 (.fork 8 4 59))))))))))))]
    [4, 16, 20, 24, 36, 27, 39, 40] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_20024000028000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_20024000028000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_20024000018000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_20024000088000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_20024000088000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_20024800008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_20024800008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_20024080008000,
     True.intro⟩

public theorem win_100b_80000000200024 : Winning 29 0x100b 0x80000000200024 :=
  nodePacked 51 4 false
    [(0xed17ed97cd95ed90, .force 38 25 (.force 6 9 (.force 35 19 (.force 41 44 (.fork 22 54 60))))),
    (0x1240124032400240, .force 4 8 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x20000, .force 19 35 (.force 25 38 (.force 4 8 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0x800080000, .force 6 9 (.force 38 25 (.force 22 54 (.force 17 34 (.force 33 49 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 48 18 24)))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_801411,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_800511,
     True.intro⟩

public theorem win_100b_100000000200804 : Winning 29 0x100b 0x100000000200804 :=
  nodePacked 41 4 false
    [(0xacf7e9b7ed07e5b0, .force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))),
    (0x208004802880240, .force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52)))))),
    (0x5000140010500000, .force 9 6 (.force 13 5 (.force 25 57 (.force 37 49 (.force 33 45 (.force 48 18 (.fork 15 14 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_200000000200014 : Winning 29 0x100b 0x200000000200014 :=
  nodePacked 51 5 false
    [(0xfd74ffb07bd0efe0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x83000784050000, .force 38 25 (.force 35 19 (.force 6 9 (.force 41 44 (.fork 22 54 60))))),
    (0x80000, .force 38 25 (.force 17 34 (.force 49 33 (.force 50 48 (.force 14 26 (.force 9 6 (.fork 13 5 15)))))))]
    [17, 35, 38] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_100000000810021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_100000040800021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_100000000808021,
     True.intro⟩

public theorem win_100b_200000000200024 : Winning 29 0x100b 0x200000000200024 :=
  nodePacked 33 4 false
    [(0xddd4ffd1ffd0efd0, .force 17 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))),
    (0x1000000010000, .force 6 9 (.force 17 49 (.force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.fork 22 54 60))))))),
    (0x20020008000a0000, .force 9 6 (.force 4 8 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))))),
    (0x40000, .force 4 8 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))),
    (0x400000000, .force 8 4 (.force 6 9 (.force 49 17 (.force 48 18 (.force 50 51 (.force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))))),
    (0x8000000000000, .force 9 6 (.force 4 8 (.force 48 18 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2800b_20020002000204,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2800b_220020000000204,
     True.intro⟩

public theorem win_100b_200000000200044 : Winning 29 0x100b 0x200000000200044 :=
  nodePacked 48 4 false
    [(0xfdf4fff07bd0abb0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x10000, .force 4 8 (.force 33 18 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 34 35 (.fork 17 49 51)))))))),
    (0xa000e840e0000, .force 16 32 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))]
    [10, 14, 32] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_b0000000000801,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_70000000000801,
     moveForcesPacked 36 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002620080_14000020802001),
     True.intro⟩

public theorem win_100b_200000000200104 : Winning 29 0x100b 0x200000000200104 :=
  nodePacked 51 4 false
    [(0xfdf4fff07bd0eef0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000784050000, .force 6 9 (.force 35 19 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x20000, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.force 13 5 (.force 37 49 (.force 7 52 (.fork 15 11 14)))))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 9 6 (.force 13 5 (.fork 49 33 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_200000000200204 : Winning 29 0x100b 0x200000000200204 :=
  nodePacked 48 4 false
    [(0xfdf4fdf079d0edf0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x10000, .force 4 8 (.force 33 18 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 34 35 (.fork 17 49 51)))))))),
    (0xa000e840e0000, .force 16 32 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))]
    [25, 32, 41] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_20000000000889,
     moveForcesPacked 36 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002620080_16000020800001),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_20000000008881,
     True.intro⟩

public theorem win_100b_200000000200404 : Winning 29 0x100b 0x200000000200404 :=
  nodePacked 60 4 false
    [(0xedb7edb7ed97a9b0, .force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.fork 6 9 54))))),
    (0x48024802480200, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x4000, .force 6 9 (.force 28 44 (.force 22 41 (.force 25 19 (.fork 38 51 54))))),
    (0x10000000, .force 20 40 (.force 4 8 (.force 22 41 (.force 52 36 (.force 7 37 (.fork 6 5 9)))))),
    (0x100000000000, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 22 41 (.force 25 19 (.force 38 51 (.fork 6 9 54)))))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_b0000000000801,
     True.intro⟩

public theorem win_100b_200000000200804 : Winning 29 0x100b 0x200000000200804 :=
  nodePacked 51 4 false
    [(0xfdf4fff07bd0e7f0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000784050000, .force 6 9 (.force 35 19 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x20000, .force 4 8 (.force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.force 13 5 (.force 37 49 (.force 52 7 (.force 20 36 (.fork 60 40 41)))))))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 9 6 (.force 13 5 (.fork 49 33 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_200000000208004 : Winning 29 0x100b 0x200000000208004 :=
  nodePacked 51 4 false
    [(0xfdf4fff07bd06ff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000784050000, .force 6 9 (.force 35 19 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x20000, .force 4 8 (.force 6 9 (.force 7 5 (.force 19 35 (.force 25 38 (.force 22 28 (.force 37 52 (.force 49 13 (.force 48 50 (.force 41 60 (.fork 33 18 45))))))))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 9 6 (.force 13 5 (.fork 49 33 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000000040014 : Winning 29 0x100b 0x2000000000040014 :=
  nodePacked 60 5 false
    [(0xcdb3edbbedb3eda0, .force 6 9 (.force 28 44 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x240000000000240, .force 20 40 (.force 28 44 (.force 22 41 (.force 21 23 (.force 25 19 (.force 17 29 (.fork 51 34 38))))))),
    (0x8024002480000, .force 9 6 (.force 5 13 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 10 11 15)))))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 42 63 (.force 6 9 (.force 38 54 (.force 34 46 (.fork 51 17 25))))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_2022000000100400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_222000000100400,
     True.intro⟩

public theorem win_100b_2000000000200014 : Winning 29 0x100b 0x2000000000200014 :=
  nodePacked 38 5 false
    [(0xcfb7edbfed97eda0, .force 6 9 (.force 22 54 (.force 25 51 (.force 60 41 (.fork 28 19 44))))),
    (0x1040120010400240, .force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x8000000080000, .force 6 9 (.force 22 54 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 52 7 (.fork 48 24 56))))))))),
    (0x2000000, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.fork 48 18 24))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000000200024 : Winning 29 0x100b 0x2000000000200024 :=
  nodePacked 25 4 false
    [(0xcf97ed9fed97ed90, .force 6 9 (.force 38 51 (.force 22 54 (.force 60 41 (.fork 28 19 44))))),
    (0x1040120010400240, .force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x8000000080000, .force 9 6 (.force 4 8 (.force 41 57 (.force 60 22 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48)))))))),
    (0x4000000000, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_10004000400840,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_50000000400840,
     True.intro⟩

public theorem win_100b_2000000000200044 : Winning 29 0x100b 0x2000000000200044 :=
  nodePacked 51 4 false
    [(0xddd0fff1ffd0abb0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x221000000090000, .force 17 34 (.force 25 38 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))),
    (0x4000600060000, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))))),
    (0x800000000, .force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.force 41 60 (.force 56 11 (.fork 8 4 40))))))))))),
    (0x2000000000000, .force 4 8 (.force 17 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_80010000800081,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_18000800081,
     True.intro⟩

public theorem win_100b_2000000000200104 : Winning 29 0x100b 0x2000000000200104 :=
  nodePacked 51 4 false
    [(0xddd0fff1ffd0eef0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x27000600070000, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57))))),
    (0x200000800080000, .force 17 34 (.force 25 38 (.force 9 6 (.force 13 5 (.fork 49 33 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000000200204 : Winning 29 0x100b 0x2000000000200204 :=
  nodePacked 36 4 false
    [(0x1010110010100d10, .force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0xcfeeeeefeecee0e0, .force 4 8 (.force 20 52 (.force 24 48 (.force 60 40 (.fork 28 16 44))))),
    (0x10000, .force 4 8 (.force 20 52 (.force 40 60 (.force 32 44 (.force 48 24 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0x1000000, .force 4 8 (.force 20 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0x1000000000000, .force 4 8 (.force 20 52 (.force 60 40 (.force 44 28 (.force 41 22 (.force 38 35 (.force 37 39 (.force 33 45 (.force 25 51 (.fork 49 13 17))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000000200404 : Winning 29 0x100b 0x2000000000200404 :=
  nodePacked 51 4 false
    [(0xdff4fff07bd0abb0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000784054000, .force 6 9 (.force 38 25 (.force 22 54 (.force 35 19 (.fork 41 44 60))))),
    (0x20000, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57))))),
    (0x80000, .force 17 34 (.force 49 33 (.force 25 38 (.force 13 37 (.fork 9 5 6))))),
    (0x800000000, .force 4 8 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_80010000800081,
     True.intro⟩

public theorem win_100b_2000000000200804 : Winning 29 0x100b 0x2000000000200804 :=
  nodePacked 51 4 false
    [(0xdff4fff07bd0e7f0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000784070000, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 9 6 (.force 13 5 (.fork 49 33 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000000202004 : Winning 29 0x100b 0x2000000000202004 :=
  nodePacked 51 4 false
    [(0xdff4dff05bd0cff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000784070000, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57))))),
    (0x800080000, .force 4 8 (.force 6 9 (.force 7 5 (.force 38 25 (.force 22 54 (.force 37 52 (.force 39 36 (.fork 15 11 27))))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_11100800001,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_111000800001,
     True.intro⟩

public theorem win_100b_2000000000208004 : Winning 29 0x100b 0x2000000000208004 :=
  nodePacked 51 4 false
    [(0xdff4fff07bd06ff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000784070000, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 9 6 (.force 13 5 (.fork 49 33 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000100000014 : Winning 29 0x100b 0x2000000100000014 :=
  nodePacked 51 5 false
    [(0xddd0fff0fff0efe0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x227000600070000, .force 35 19 (.force 38 25 (.force 41 44 (.force 6 9 (.fork 22 54 60))))),
    (0x800080000, .force 34 17 (.force 6 9 (.force 38 25 (.force 42 46 (.force 21 63 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000100000024 : Winning 29 0x100b 0x2000000100000024 :=
  nodePacked 51 4 false
    [(0xddd0fff0fff0efd0, .force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))),
    (0x227000a000d0000, .force 34 17 (.force 38 25 (.force 42 46 (.force 4 8 (.fork 21 55 63))))),
    (0x400020000, .force 35 19 (.force 6 9 (.force 38 25 (.force 22 54 (.fork 41 44 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000100000044 : Winning 29 0x100b 0x2000000100000044 :=
  nodePacked 51 4 false
    [(0xddd0fff0fff0abb0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x227000a000d0000, .force 4 8 (.force 38 25 (.force 21 55 (.force 34 17 (.fork 42 46 63))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 35 19 (.force 42 63 (.force 41 44 (.force 40 43 (.fork 60 20 22))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10080880040,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10088800040,
     True.intro⟩

public theorem win_100b_2000000100000104 : Winning 29 0x100b 0x2000000100000104 :=
  nodePacked 51 4 false
    [(0xddd0fff0fff0eef0, .force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))),
    (0x227000600070000, .force 35 19 (.force 38 25 (.force 41 44 (.force 22 60 (.fork 6 9 54))))),
    (0x800080000, .force 9 6 (.force 13 5 (.force 25 38 (.force 49 37 (.fork 17 33 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000100000204 : Winning 29 0x100b 0x2000000100000204 :=
  nodePacked 51 4 false
    [(0xddd0fff0fff0edf0, .force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))),
    (0x227000a000d0000, .force 8 4 (.force 25 38 (.force 42 59 (.force 21 63 (.fork 17 29 34))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 42 63 (.force 35 19 (.force 41 44 (.force 40 43 (.fork 60 20 22))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000100000404 : Winning 29 0x100b 0x2000000100000404 :=
  nodePacked 51 4 false
    [(0xddd0fff0fff0abb0, .force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))),
    (0x227000600074000, .force 6 9 (.force 35 19 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x800080000, .force 34 17 (.force 38 25 (.force 42 46 (.force 4 8 (.fork 21 55 63)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10080880040,
     True.intro⟩

public theorem win_100b_2000000100000804 : Winning 29 0x100b 0x2000000100000804 :=
  nodePacked 51 4 false
    [(0xddd0fff0fff0e7f0, .force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))),
    (0x227000a000d0000, .force 38 25 (.force 4 8 (.force 21 55 (.force 34 17 (.fork 42 46 63))))),
    (0x400020000, .force 35 19 (.force 6 9 (.force 38 25 (.force 22 54 (.fork 41 44 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000100002004 : Winning 29 0x100b 0x2000000100002004 :=
  nodePacked 60 4 false
    [(0x111011001110110, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0xceeeceeeceeecee0, .force 20 40 (.force 4 8 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 40 20 (.force 42 43 (.fork 8 4 59))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20000020000444,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20000020004440,
     True.intro⟩

public theorem win_100b_2000000100008004 : Winning 29 0x100b 0x2000000100008004 :=
  nodePacked 51 4 false
    [(0xddd0fff0fff06ff0, .force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))),
    (0x227000a000d0000, .force 34 17 (.force 38 25 (.force 42 46 (.force 4 8 (.fork 21 55 63))))),
    (0x400020000, .force 35 19 (.force 6 9 (.force 38 25 (.force 22 54 (.fork 41 44 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000200000014 : Winning 29 0x100b 0x2000000200000014 :=
  nodePacked 60 5 false
    [(0xcdb7cd9dedb7eda0, .force 6 9 (.force 28 44 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x240202000000240, .force 40 20 (.force 41 22 (.force 42 43 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25))))))),
    (0x8024002480000, .force 40 20 (.force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 44 28 (.force 36 32 (.fork 24 48 56)))))))),
    (0x100010000000, .force 9 6 (.force 5 13 (.force 41 22 (.force 40 20 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 43 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000200000024 : Winning 29 0x100b 0x2000000200000024 :=
  nodePacked 60 4 false
    [(0x111011001110110, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0xceeeeeedeeeeeec0, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x100010000000, .force 41 22 (.force 8 4 (.force 40 20 (.force 42 43 (.force 25 59 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000200000044 : Winning 29 0x100b 0x2000000200000044 :=
  nodePacked 60 4 false
    [(0x10001000000110, .force 41 22 (.force 40 20 (.force 42 43 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25))))))),
    (0xcfeeeeeceeeeaaa0, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x1100111010000, .force 40 20 (.force 41 22 (.force 42 43 (.force 8 4 (.force 25 59 (.force 57 9 (.fork 51 38 54))))))),
    (0x10000100000, .force 44 28 (.force 4 8 (.force 41 22 (.force 38 35 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_b0000000002400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_70000000002400,
     True.intro⟩

public theorem win_100b_2000000200000104 : Winning 29 0x100b 0x2000000200000104 :=
  nodePacked 38 4 false
    [(0xcdb7edbdedb7e0b0, .force 25 51 (.force 6 9 (.force 22 54 (.force 28 19 (.fork 60 41 44))))),
    (0x200000000000640, .force 51 25 (.force 34 17 (.force 42 46 (.force 35 19 (.force 41 44 (.force 40 43 (.fork 60 20 22))))))),
    (0x1040120010480800, .force 9 6 (.force 13 5 (.force 25 51 (.force 37 49 (.force 36 39 (.force 48 24 (.fork 15 14 26))))))),
    (0x2000000, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.force 42 46 (.force 43 40 (.fork 63 21 23))))))))),
    (0x8000000000000, .force 6 9 (.force 22 54 (.force 60 41 (.force 20 40 (.force 21 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
