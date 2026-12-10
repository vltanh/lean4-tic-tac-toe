module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004210000_1005080000000 : Winning 29 0x2004210000 0x1005080000000 :=
  nodePacked 25 0 false
    [(0xffeeff8f4000ffef, .force 24 27 (.force 28 20 (.force 17 29 (.fork 19 18 22)))),
    (0x10000018dc0010, .force 53 5 (.force 49 13 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x20000000, .force 24 27 (.force 28 20 (.force 53 5 (.force 49 13 (.force 61 57 (.force 1 41 (.force 19 22 (.fork 17 18 33))))))))]
    [17, 24] (by decide +kernel)
    ⟨moveForcesPacked 24 27 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_20046000a0_30040000808400),
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2004600080_10040000008420,
     True.intro⟩

public theorem win_2004600000_20000070000 : Winning 29 0x2004600000 0x20000070000 :=
  nodePacked 19 0 false
    [(0xfffffddf6000ffff, .force 23 20 (.force 27 31 (.fork 25 24 28))),
    (0x9b900000, .force 48 15 (.force 53 5 (.force 52 7 (.force 63 58 (.force 60 56 (.force 62 61 (.fork 42 0 2)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_200000d0000 : Winning 29 0x2004600000 0x200000d0000 :=
  nodePacked 17 0 false
    [(0xff0fed87fb00ff0f, .force 53 5 (.force 52 7 (.force 55 54 (.force 4 38 (.fork 20 23 36))))),
    (0xf00000009000f0, .force 48 15 (.force 25 29 (.force 49 13 (.force 51 50 (.force 12 38 (.fork 24 27 36)))))),
    (0x105800000000, .force 5 53 (.force 23 20 (.force 25 29 (.force 15 48 (.force 0 10 (.force 51 34 (.fork 27 24 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_20002002200 : Winning 29 0x2004600000 0x20002002200 :=
  nodePacked 57 0 false
    [(0x8001840180018401, .force 5 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x7dde79de799e59de, .force 5 53 (.force 31 16 (.force 15 48 (.force 63 47 (.fork 0 10 42))))),
    (0x20000000000000, .force 52 7 (.force 48 15 (.force 60 56 (.force 30 18 (.force 20 23 (.force 16 31 (.fork 0 32 40)))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2004600200_222020002000000,
     True.intro⟩

public theorem win_2004600000_20002040200 : Winning 29 0x2004600000 0x20002040200 :=
  nodePacked 57 0 false
    [(0xfd4ffd0ff90bfd0f, .force 23 20 (.force 7 52 (.force 55 39 (.force 5 53 (.fork 4 6 38))))),
    (0x9000d0009000d0, .force 48 15 (.force 53 5 (.force 63 58 (.force 16 31 (.fork 0 32 42))))),
    (0x20000000000020, .force 52 7 (.force 48 15 (.force 60 56 (.force 16 31 (.force 0 32 (.fork 20 23 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_20042000200 : Winning 29 0x2004600000 0x20042000200 :=
  nodePacked 57 0 false
    [(0xfd4ffd0fb90ffd0f, .force 23 20 (.force 7 52 (.force 55 39 (.force 5 53 (.fork 4 6 38))))),
    (0x9000d0009000d0, .force 31 16 (.force 15 48 (.force 63 47 (.force 5 53 (.fork 0 10 42))))),
    (0x20000000000020, .force 52 7 (.force 48 15 (.force 60 56 (.force 16 31 (.force 0 32 (.fork 20 23 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_20202000200 : Winning 29 0x2004600000 0x20202000200 :=
  nodePacked 57 0 false
    [(0xfd4ffd0df90ffd0f, .force 23 20 (.force 7 52 (.force 55 39 (.force 5 53 (.fork 4 6 38))))),
    (0x9000d0009000d0, .force 53 5 (.force 48 15 (.force 63 58 (.force 16 31 (.fork 0 32 42))))),
    (0x20000000000020, .force 48 15 (.force 20 23 (.force 52 7 (.force 60 56 (.force 16 31 (.fork 0 32 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_20400040004 : Winning 29 0x2004600000 0x20400040004 :=
  nodePacked 50 0 false
    [(0xff6bfd0bfb0bbf6b, .force 23 20 (.force 7 52 (.force 55 39 (.fork 38 4 14)))),
    (0x9000d000904090, .force 16 31 (.force 48 15 (.force 53 5 (.force 63 58 (.fork 0 32 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_24800040000 : Winning 29 0x2004600000 0x24800040000 :=
  nodePacked 44 0 false
    [(0x8420040180010421, .force 20 23 (.force 48 15 (.force 52 7 (.force 60 56 (.force 12 28 (.fork 36 4 24)))))),
    (0x7bdee9967b9a7bde, .force 53 5 (.force 48 15 (.force 63 58 (.force 16 31 (.fork 0 32 42))))),
    (0x1000000008000, .force 52 7 (.force 20 23 (.force 36 4 (.force 40 32 (.force 60 0 (.force 16 31 (.fork 28 12 24)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_24840000000 : Winning 29 0x2004600000 0x24840000000 :=
  nodePacked 44 0 false
    [(0x8420840000010421, .force 52 7 (.force 48 15 (.force 60 56 (.force 12 28 (.force 36 24 (.fork 20 4 23)))))),
    (0x7bde69973b9e7bde, .force 31 16 (.force 5 53 (.force 15 48 (.force 0 10 (.fork 63 42 47))))),
    (0x1000080008000, .force 52 7 (.force 20 23 (.force 36 4 (.force 32 40 (.force 42 47 (.force 62 2 (.force 58 10 (.force 54 50 (.fork 53 5 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_40000002022 : Winning 29 0x2004600000 0x40000002022 :=
  nodePacked 9 0 false
    [(0xfffffbdf0002dddd, .force 23 20 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29))))),
    (0xbb990000, .force 7 52 (.force 15 48 (.force 3 11 (.force 30 18 (.fork 60 41 45))))),
    (0x40040000, .force 7 52 (.force 15 48 (.force 3 11 (.force 31 16 (.force 63 47 (.fork 23 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_40000002220 : Winning 29 0x2004600000 0x40000002220 :=
  nodePacked 1 0 false
    [(0xceeef9dffb9f5055, .force 7 52 (.force 15 48 (.force 3 11 (.fork 41 60 61)))),
    (0x3111020000008d88, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_44400004000 : Winning 29 0x2004600000 0x44400004000 :=
  nodePacked 46 0 false
    [(0xefea9999bb9b3773, .force 30 18 (.force 15 48 (.force 60 45 (.force 7 52 (.fork 3 11 41))))),
    (0x101522020000888c, .force 31 16 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))),
    (0x40040000, .force 15 48 (.force 23 20 (.force 31 16 (.force 63 47 (.force 7 52 (.fork 3 11 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_60002000100 : Winning 29 0x2004600000 0x60002000100 :=
  nodePacked 59 0 false
    [(0xf54ff00ff90ffc0f, .force 23 20 (.force 7 52 (.force 55 39 (.force 5 53 (.fork 4 6 38))))),
    (0xb000d0009000f0, .force 31 16 (.force 30 18 (.force 15 48 (.force 63 47 (.force 60 45 (.force 62 61 (.force 46 14 (.fork 29 12 28))))))))]
    [9, 40, 43, 57] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2004600100_a00060002000000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2004600100_8000e0002000000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2004600100_800070002000000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2004600100_800060002000200,
     True.intro⟩

public theorem win_2004600000_60002000200 : Winning 29 0x2004600000 0x60002000200 :=
  nodePacked 57 0 false
    [(0xf54ff00ff90ffc0f, .force 23 20 (.force 7 52 (.force 55 39 (.force 5 53 (.fork 4 6 38))))),
    (0xb000d0009000f0, .force 31 16 (.force 30 18 (.force 15 48 (.force 63 47 (.force 60 45 (.force 62 61 (.force 46 14 (.fork 29 12 28))))))))]
    [8, 40, 43, 59] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2004600200_a00060002000000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2004600200_2000e0002000000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2004600200_200070002000000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2004600200_200060002000100,
     True.intro⟩

public theorem win_2004600000_70000000080 : Winning 29 0x2004600000 0x70000000080 :=
  nodePacked 43 0 false
    [(0x8421000000008c79, .force 18 30 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x7bdef0dffb0f7306, .force 53 5 (.force 48 15 (.force 63 58 (.fork 23 3 20)))),
    (0x900000, .force 18 30 (.force 16 31 (.force 19 17 (.force 48 15 (.force 3 33 (.force 51 35 (.force 49 50 (.fork 25 13 28))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_70000010000 : Winning 29 0x2004600000 0x70000010000 :=
  nodePacked 43 0 false
    [(0xff0ff08ffb0eff0f, .force 52 7 (.force 53 5 (.force 55 54 (.force 20 23 (.fork 4 36 38))))),
    (0xd00050001000d0, .force 18 30 (.force 48 15 (.force 3 33 (.force 63 23 (.fork 53 5 58))))),
    (0x20000000800020, .force 18 30 (.force 7 52 (.force 15 48 (.force 11 3 (.force 27 59 (.force 51 39 (.force 25 24 (.force 13 49 (.fork 12 14 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_70000100000 : Winning 29 0x2004600000 0x70000100000 :=
  nodePacked 43 0 false
    [(0xa200d0b0b3bd6, .force 53 5 (.force 48 15 (.force 63 58 (.force 3 23 (.fork 18 30 33))))),
    (0x6bd4d0d0b0004400, .force 18 30 (.force 48 15 (.force 3 33 (.force 63 23 (.fork 53 5 58))))),
    (0x1000000000008, .force 31 16 (.force 30 18 (.force 28 29 (.force 19 25 (.force 23 27 (.force 7 52 (.force 55 39 (.force 5 53 (.fork 4 6 38))))))))),
    (0x8000000000000000, .force 7 52 (.force 5 53 (.force 4 6 (.force 55 38 (.force 23 39 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 29 25))))))))),
    (0x200040020, .force 31 16 (.force 15 48 (.force 63 47 (.force 3 23 (.fork 7 11 52))))),
    (0x420000040000000, .force 7 52 (.force 15 48 (.force 3 11 (.force 63 23 (.fork 31 47 16))))),
    (0x8000, .force 31 16 (.force 30 18 (.force 28 29 (.force 19 25 (.force 23 27 (.force 7 52 (.force 39 55 (.force 35 47 (.fork 3 51 63))))))))),
    (0x800000, .force 31 16 (.force 15 48 (.force 47 63 (.force 39 35 (.force 27 51 (.force 7 52 (.fork 11 3 59)))))))]
    [0, 60] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2406200000_444020001000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2406200000_444020001000,
     True.intro⟩

public theorem win_2004600000_70000800000 : Winning 29 0x2004600000 0x70000800000 :=
  nodePacked 43 0 false
    [(0x1000100008009, .force 53 5 (.force 52 7 (.force 55 54 (.force 18 30 (.force 16 31 (.force 19 17 (.force 28 25 (.force 20 24 (.fork 4 36 38))))))))),
    (0x9100000000000000, .force 18 30 (.force 16 31 (.force 19 17 (.force 53 5 (.force 52 7 (.force 55 54 (.force 4 38 (.force 20 36 (.fork 28 24 25))))))))),
    (0x600a300efb0e2a00, .force 15 48 (.force 7 52 (.force 5 53 (.force 6 4 (.force 10 0 (.force 14 2 (.fork 38 50 54))))))),
    (0xee4c0d0000045f6, .force 15 48 (.force 31 16 (.force 30 18 (.force 29 28 (.force 45 60 (.force 13 61 (.fork 25 49 17))))))),
    (0x101000, .force 31 16 (.force 15 48 (.force 47 63 (.force 39 35 (.force 27 51 (.force 7 52 (.fork 11 3 59))))))),
    (0x10000000000000, .force 53 5 (.force 48 15 (.force 63 58 (.force 31 16 (.force 30 18 (.force 29 28 (.force 12 46 (.force 24 36 (.fork 25 17 27))))))))),
    (0x10000, .force 18 30 (.force 48 15 (.force 3 33 (.force 7 52 (.force 5 53 (.force 6 4 (.force 12 9 (.force 36 24 (.fork 38 54 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_70002000000 : Winning 29 0x2004600000 0x70002000000 :=
  nodePacked 43 0 false
    [(0xf50ff08ff90ffc0f, .force 53 5 (.force 52 7 (.force 55 54 (.force 20 23 (.fork 4 36 38))))),
    (0xf00050009000f0, .force 31 16 (.force 30 18 (.force 15 48 (.force 63 47 (.force 60 45 (.force 62 61 (.force 46 14 (.fork 29 12 28))))))))]
    [8, 9, 57, 59] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2406200000_564000000000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2406200000_474000000000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2406200000_444000400040,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2406200000_444000400004,
     True.intro⟩

public theorem win_2004600000_120800040000 : Winning 29 0x2004600000 0x120800040000 :=
  nodePacked 38 0 false
    [(0xff6fed07fb0bff6f, .force 7 52 (.force 23 20 (.fork 39 36 55))),
    (0x90009000900090, .force 50 14 (.force 48 15 (.force 54 6 (.force 58 62 (.fork 53 5 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_220002000200 : Winning 29 0x2004600000 0x220002000200 :=
  nodePacked 57 0 false
    [(0x8001d40180018401, .force 52 7 (.force 20 23 (.force 4 36 (.force 53 5 (.fork 55 38 54))))),
    (0x7dde09de799e79de, .force 31 16 (.force 15 48 (.force 63 47 (.force 5 53 (.fork 0 10 42))))),
    (0x20000000000020, .force 48 15 (.force 20 23 (.force 52 7 (.force 60 56 (.force 16 31 (.fork 0 32 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600000_440400000020 : Winning 29 0x2004600000 0x440400000020 :=
  nodePacked 38 0 false
    [(0xff6fbb0bfb0fff4f, .force 7 52 (.force 23 20 (.fork 39 36 55))),
    (0x90009000900090, .force 18 30 (.force 16 31 (.force 19 17 (.force 15 48 (.force 14 50 (.force 12 13 (.fork 25 28 51)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
