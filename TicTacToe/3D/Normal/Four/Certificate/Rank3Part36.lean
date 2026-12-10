module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_10000204 : Winning 30 0x200003 0x10000204 :=
  nodePacked 37 3 false
    [(0xddddfdddcdddddd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2202020222022000, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000208 : Winning 30 0x200003 0x10000208 :=
  nodePacked 12 2 false
    [(0x7777b3bbed5de0e4, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x888000000800910, .force 63 42 (.force 29 46 (.force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.force 5 53 (.fork 15 10 14)))))))),
    (0x404400000400, .force 42 63 (.force 8 4 (.force 25 59 (.force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))))),
    (0x2020000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 42 63 (.force 46 34 (.force 47 45 (.force 32 37 (.fork 40 36 43))))))))),
    (0xc0000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 36 39 (.force 53 5 (.fork 61 41 57))))))))),
    (0x8000000000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 51 25 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.force 20 52 (.fork 40 32 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000404 : Winning 30 0x200003 0x10000404 :=
  nodePacked 25 3 false
    [(0xdfdddddfcddd9998, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58)))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0000000040000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0000000040000,
     True.intro⟩

public theorem win_200003_10000408 : Winning 30 0x200003 0x10000408 :=
  nodePacked 37 2 false
    [(0xdfddddddcdddd9d4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000804 : Winning 30 0x200003 0x10000804 :=
  nodePacked 37 3 false
    [(0xdfddddddcdddd5d8, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000808 : Winning 30 0x200003 0x10000808 :=
  nodePacked 15 2 false
    [(0x7bfef3de6b5e73d4, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000000420, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x84010c0184810000, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10001004 : Winning 30 0x200003 0x10001004 :=
  nodePacked 60 3 false
    [(0xffff9ffefdfeff8, .force 61 41 (.fork 63 42 62)),
    (0xc000040000000000, .force 20 40 (.force 41 61 (.fork 22 3 23)))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_104000088,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_180000088,
     True.intro⟩

public theorem win_200003_10001008 : Winning 30 0x200003 0x10001008 :=
  nodePacked 37 2 false
    [(0xcfddcdddcdddcd94, .force 41 61 (.force 33 45 (.force 5 53 (.force 49 17 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022000, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [6, 9, 44, 60] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2002003000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2003002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_200b000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2007000000,
     True.intro⟩

public theorem win_200003_10002004 : Winning 30 0x200003 0x10002004 :=
  nodePacked 37 3 false
    [(0x7fde7bdeebde1b98, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x2100000401c460, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000840100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10002008 : Winning 30 0x200003 0x10002008 :=
  nodePacked 51 2 false
    [(0x7777fbbbcdddcee4, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x4422021110, .force 61 41 (.force 63 42 (.force 60 62 (.force 57 54 (.force 59 55 (.force 58 56 (.fork 53 48 49))))))),
    (0x8880040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 53 57 (.force 37 5 (.force 26 15 (.fork 16 31 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10004004 : Winning 30 0x200003 0x10004004 :=
  nodePacked 10 3 false
    [(0x7bfefbde6bde3bd8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 8 9 (.fork 59 25 27))))))),
    (0x8401040184010000, .force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10004008 : Winning 30 0x200003 0x10004008 :=
  nodePacked 25 2 false
    [(0xddddfdddcddd9dd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10008004 : Winning 30 0x200003 0x10008004 :=
  nodePacked 25 3 false
    [(0xcfdddddf8ddd5dd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222040002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10008008 : Winning 30 0x200003 0x10008008 :=
  nodePacked 25 2 false
    [(0x7f77bbbbcddd6664, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27)))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7000040000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e000040000,
     True.intro⟩

public theorem win_200003_10010004 : Winning 30 0x200003 0x10010004 :=
  nodePacked 25 3 false
    [(0x7777fbbbcccceee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x8888044400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000000070000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_200000000e0000,
     True.intro⟩

public theorem win_200003_10010008 : Winning 30 0x200003 0x10010008 :=
  nodePacked 25 2 false
    [(0xddddfdddccccddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2000070000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000e0000,
     True.intro⟩

public theorem win_200003_10020004 : Winning 30 0x200003 0x10020004 :=
  nodePacked 37 3 false
    [(0x7fde7bdeebdc3b98, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x2100000401c460, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000840100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10020008 : Winning 30 0x200003 0x10020008 :=
  nodePacked 15 2 false
    [(0x7bde7bdf6bdc7bd4, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421002004010420, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x8000840080000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10040004 : Winning 30 0x200003 0x10040004 :=
  nodePacked 34 3 false
    [(0x7f77bbbbed90eee8, .force 51 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8080444000491110, .force 17 51 (.force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))),
    (0x8000002020000, .force 41 61 (.force 42 63 (.force 43 40 (.force 38 46 (.force 35 44 (.force 47 39 (.fork 32 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10040008 : Winning 30 0x200003 0x10040008 :=
  nodePacked 48 2 false
    [(0x7bdefbde6bda7bd4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x2180018020, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0x420000004000400, .force 32 16 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 34 35 (.fork 17 49 51))))))),
    (0x40000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10080004 : Winning 30 0x200003 0x10080004 :=
  nodePacked 25 3 false
    [(0xddddfdddcdd5ddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10080008 : Winning 30 0x200003 0x10080008 :=
  nodePacked 25 2 false
    [(0xddd5fdd5cdd5ddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [35, 51] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_202200040000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_22200040000,
     True.intro⟩

public theorem win_200003_10100008 : Winning 30 0x200003 0x10100008 :=
  nodePacked 16 2 false
    [(0x7bfef3de0b4e7bd4, .force 48 32 (.force 26 31 (.force 42 63 (.force 15 37 (.fork 10 5 58))))),
    (0xe0808020, .force 48 32 (.force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))),
    (0x4000400, .force 32 48 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 17 49 (.fork 34 35 51))))))),
    (0x1002100000000, .force 26 31 (.force 42 63 (.force 41 61 (.force 11 56 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58)))))))),
    (0x4000c0000000000, .force 48 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))))),
    (0x8000000000000000, .force 48 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 15 37 (.force 5 10 (.force 9 13 (.force 25 57 (.force 24 27 (.force 8 40 (.fork 12 4 36)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10100010 : Winning 30 0x200003 0x10100010 :=
  nodePacked 16 2 false
    [(0x7beefbce0bce7bcc, .force 48 32 (.force 26 31 (.force 42 63 (.force 15 37 (.fork 10 5 58))))),
    (0x20e4008420, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x1000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 42 63 (.force 15 7 (.fork 10 5 58)))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_2000000070000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_20000000b0000,
     True.intro⟩

public theorem win_200003_10100020 : Winning 30 0x200003 0x10100020 :=
  nodePacked 16 2 false
    [(0x404000c, .force 32 48 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 17 49 (.fork 34 35 51))))))),
    (0xdffaddd84bca5fd0, .force 48 32 (.force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.fork 26 15 31)))))),
    (0x420240000a000, .force 48 32 (.force 3 2 (.force 41 61 (.force 22 60 (.force 26 31 (.fork 18 30 33)))))),
    (0x2001000320000000, .force 3 2 (.force 31 26 (.force 63 42 (.force 23 43 (.force 19 27 (.force 17 18 (.fork 51 34 35))))))),
    (0x80000000, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x20000000000, .force 48 32 (.force 3 2 (.force 18 33 (.force 19 17 (.force 31 26 (.force 23 27 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10100040 : Winning 30 0x200003 0x10100040 :=
  nodePacked 16 2 false
    [(0x7bdefbde0bce7f9c, .force 48 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x20e4008020, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 37 48 (.fork 5 10 53))))))),
    (0x21000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 42 63 (.force 15 7 (.fork 10 5 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10100080 : Winning 30 0x200003 0x10100080 :=
  nodePacked 16 2 false
    [(0x7bfe7bde0bce7b5c, .force 48 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8020e4008420, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x1000100000000, .force 3 2 (.force 31 26 (.force 63 42 (.force 23 43 (.force 19 27 (.force 51 35 (.fork 17 18 34))))))),
    (0x8400040000000000, .force 48 32 (.force 3 2 (.force 33 18 (.force 17 49 (.force 41 61 (.force 37 45 (.fork 26 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10100100 : Winning 30 0x200003 0x10100100 :=
  nodePacked 16 2 false
    [(0x7bfefbde0bce7adc, .force 48 32 (.force 26 31 (.force 42 63 (.force 15 37 (.fork 10 5 58))))),
    (0x20e4008420, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x1000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10100200 : Winning 30 0x200003 0x10100200 :=
  nodePacked 16 2 false
    [(0x7bfefbde0bce79dc, .force 48 32 (.force 26 31 (.force 42 63 (.force 15 37 (.fork 10 5 58))))),
    (0xe4008420, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 63 42 (.fork 53 57 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x1002000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10100400 : Winning 30 0x200003 0x10100400 :=
  nodePacked 16 2 false
    [(0x7bdefbde0bce7bdc, .force 48 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x20e4008020, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x21000100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 42 63 (.force 11 56 (.force 43 40 (.force 27 59 (.force 15 7 (.force 51 39 (.force 17 34 (.fork 19 18 35))))))))))),
    (0x8400040000000000, .force 48 32 (.force 3 2 (.force 33 18 (.force 17 49 (.force 41 61 (.force 37 45 (.fork 26 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10100800 : Winning 30 0x200003 0x10100800 :=
  nodePacked 16 2 false
    [(0x7bde7bde6bce73dc, .force 63 42 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x8400840000000420, .force 48 32 (.force 3 2 (.force 33 18 (.force 17 49 (.force 41 61 (.force 37 45 (.fork 26 15 31))))))),
    (0x84008000, .force 3 2 (.force 41 61 (.force 48 32 (.force 33 18 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))),
    (0x21002100000000, .force 2 3 (.force 26 31 (.force 42 63 (.force 58 10 (.force 62 22 (.force 50 54 (.force 38 14 (.fork 34 18 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10101000 : Winning 30 0x200003 0x10101000 :=
  nodePacked 16 2 false
    [(0x6bde6bde6bce6bdc, .force 48 32 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x8420842000008420, .force 41 61 (.force 26 31 (.force 56 11 (.force 48 32 (.force 60 52 (.fork 3 2 22)))))),
    (0x84000000, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x1000100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_7000000020000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_b000000020000,
     True.intro⟩

public theorem win_200003_10102000 : Winning 30 0x200003 0x10102000 :=
  nodePacked 16 2 false
    [(0x7bde7bde6bce5bdc, .force 63 42 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x802084008420, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x21000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10104000 : Winning 30 0x200003 0x10104000 :=
  nodePacked 16 2 false
    [(0x7bde7bde0bce3fdc, .force 63 42 (.force 48 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8020e4008020, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x1000100000000, .force 26 31 (.force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 10 5 (.fork 42 58 63))))))),
    (0x8420040000000000, .force 3 2 (.force 48 32 (.force 18 33 (.force 17 19 (.force 26 31 (.force 41 61 (.fork 22 30 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10108000 : Winning 30 0x200003 0x10108000 :=
  nodePacked 16 2 false
    [(0xc, .force 48 32 (.force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))),
    (0x4eee7dfe0b8e77f0, .force 48 32 (.force 26 31 (.force 41 61 (.force 56 11 (.force 3 2 (.fork 60 22 52)))))),
    (0x11108000e4400800, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x1000100000000, .force 3 2 (.force 26 31 (.force 41 61 (.force 11 56 (.force 63 42 (.force 43 23 (.force 27 59 (.force 25 24 (.force 29 17 (.force 12 46 (.fork 9 6 57))))))))))),
    (0x2000020000000000, .force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 31 26 (.force 23 27 (.fork 63 42 43))))))),
    (0x8000000000000000, .force 3 2 (.force 48 32 (.force 18 33 (.force 41 61 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10110000 : Winning 30 0x200003 0x10110000 :=
  nodePacked 24 2 false
    [(0x20002000e664, .force 41 61 (.force 42 63 (.force 40 43 (.force 8 56 (.force 12 4 (.force 36 48 (.force 44 32 (.force 25 59 (.fork 38 35 51))))))))),
    (0x4010001000001810, .force 41 61 (.force 3 2 (.force 60 22 (.force 42 63 (.force 40 43 (.force 8 56 (.force 25 59 (.force 27 26 (.force 57 9 (.force 51 54 (.fork 17 29 34))))))))))),
    (0xeefd0efcece0080, .force 41 61 (.force 3 2 (.force 42 63 (.force 40 43 (.force 8 56 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))))]
    [3, 8, 40, 41, 42, 43, 56, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210041_10000000000b0,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210041_b4,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210041_4b0,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210041_40000b0,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210041_400000000b0,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210041_4000000000000b0,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210041_40b0,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210041_80b0,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210041_800000b0,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210041_80000000000000b0,
     True.intro⟩

public theorem win_200003_10120000 : Winning 30 0x200003 0x10120000 :=
  nodePacked 16 2 false
    [(0x7bde7bde6bcc7bdc, .force 48 32 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x8420840000000420, .force 48 32 (.force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.fork 26 15 31)))))),
    (0x84008000, .force 48 32 (.force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))),
    (0x1002100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 42 63 (.force 15 7 (.fork 10 5 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10140000 : Winning 30 0x200003 0x10140000 :=
  nodePacked 16 2 false
    [(0x7bfefbde0bca7bdc, .force 48 32 (.force 26 31 (.force 42 63 (.force 15 37 (.fork 10 5 58))))),
    (0x8400042000008420, .force 48 32 (.force 3 2 (.force 41 61 (.force 26 31 (.force 56 11 (.fork 60 22 52)))))),
    (0x4000000, .force 32 48 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 17 49 (.fork 34 35 51))))))),
    (0xe0000000, .force 48 32 (.force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))),
    (0x1000100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10180000 : Winning 30 0x200003 0x10180000 :=
  nodePacked 16 2 false
    [(0x7bde7bde69867bdc, .force 63 42 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x802084008420, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x21000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [22, 25] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_2000002022000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_2002000022000,
     True.intro⟩

public theorem win_200003_10400008 : Winning 30 0x200003 0x10400008 :=
  nodePacked 25 2 false
    [(0xddcdfdddcd9ddd54, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x22320022000022a0, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1002000048000,
     True.intro⟩

public theorem win_200003_10400010 : Winning 30 0x200003 0x10400010 :=
  nodePacked 25 2 false
    [(0xcfdddddfcd9dddc4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2000020020008, .force 41 61 (.force 57 9 (.force 42 63 (.force 59 8 (.force 56 58 (.force 43 40 (.fork 11 26 27))))))),
    (0x3020222000002220, .force 3 2 (.force 42 63 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10400020 : Winning 30 0x200003 0x10400020 :=
  nodePacked 25 2 false
    [(0x88404020021014, .force 42 63 (.force 59 8 (.force 41 61 (.force 57 9 (.force 43 40 (.force 11 27 (.fork 56 26 58))))))),
    (0x3f77bbbfcd9deec8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc000040000000100, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10400040 : Winning 30 0x200003 0x10400040 :=
  nodePacked 25 2 false
    [(0xc088440000001114, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3f37bbbfcd9deea8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1011000000040000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_111000000040000,
     True.intro⟩

public theorem win_200003_10400080 : Winning 30 0x200003 0x10400080 :=
  nodePacked 25 2 false
    [(0xcfcddddfcd9ddd54, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022220000002228, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [37, 52] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1001000041000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1001001040000,
     True.intro⟩

public theorem win_200003_10400100 : Winning 30 0x200003 0x10400100 :=
  nodePacked 25 2 false
    [(0xcfdddddfcd9ddcd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000002228, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10400200 : Winning 30 0x200003 0x10400200 :=
  nodePacked 25 2 false
    [(0xc088444000001114, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x3f77bbbfcd9dece8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 41 61 (.force 3 2 (.force 42 63 (.force 59 8 (.force 43 40 (.force 11 27 (.force 15 7 (.force 10 5 (.fork 26 56 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10400400 : Winning 30 0x200003 0x10400400 :=
  nodePacked 25 2 false
    [(0xcfdddddfcd9dd9d4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000002228, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10400800 : Winning 30 0x200003 0x10400800 :=
  nodePacked 25 2 false
    [(0xc088444000001114, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x3f77bbbfcd9de6e8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10401000 : Winning 30 0x200003 0x10401000 :=
  nodePacked 51 2 false
    [(0x400504080005000c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0xaff0ebf1ed90eff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 2 3 (.force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))),
    (0x2000200000000, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 57 54 (.force 25 9 (.fork 17 29 34)))))))]
    [19, 25, 44, 60] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_11000000400080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_11002000400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_111000000400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1011000000400000,
     True.intro⟩

public theorem win_200003_10402000 : Winning 30 0x200003 0x10402000 :=
  nodePacked 25 2 false
    [(0x88004000001014, .force 42 63 (.force 59 8 (.force 41 61 (.force 57 9 (.force 56 58 (.force 43 40 (.fork 11 26 27))))))),
    (0x3f77bbbfcd9dcee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8000040000000100, .force 17 29 (.force 61 41 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x4000400020020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10404000 : Winning 30 0x200003 0x10404000 :=
  nodePacked 25 2 false
    [(0xcfdddddfcd9d9dd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000002228, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10408000 : Winning 30 0x200003 0x10408000 :=
  nodePacked 25 2 false
    [(0xc088444400001114, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3f77bbbbcd9d6ee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10410000 : Winning 30 0x200003 0x10410000 :=
  nodePacked 25 2 false
    [(0x7737fbbbcc8ceeac, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x88c8044400001150, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000000070000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10000000e0000,
     True.intro⟩

public theorem win_200003_10420000 : Winning 30 0x200003 0x10420000 :=
  nodePacked 25 2 false
    [(0x105c, .force 41 61 (.force 9 57 (.force 5 13 (.force 42 63 (.force 8 59 (.fork 10 11 15)))))),
    (0x577f9ffed9deca0, .force 42 63 (.force 3 2 (.force 41 61 (.force 8 59 (.force 12 4 (.fork 9 6 57)))))),
    (0x100, .force 41 61 (.force 9 57 (.force 5 13 (.force 3 2 (.force 15 10 (.force 7 11 (.fork 6 4 12))))))),
    (0x200, .force 41 61 (.force 3 2 (.force 42 63 (.force 59 8 (.force 43 40 (.force 11 27 (.force 15 7 (.force 10 5 (.fork 26 56 58))))))))),
    (0x2200020000000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0xd888040000000000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10440000 : Winning 30 0x200003 0x10440000 :=
  nodePacked 25 2 false
    [(0x7777fbbb0999eeec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8888044480001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b000000040000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7000000040000,
     True.intro⟩

public theorem win_200003_10480000 : Winning 30 0x200003 0x10480000 :=
  nodePacked 25 2 false
    [(0x77f7bbbb0d95eeec, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x88084444c0001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10800004 : Winning 30 0x200003 0x10800004 :=
  nodePacked 25 3 false
    [(0xdfdddddfcd5dddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10800008 : Winning 30 0x200003 0x10800008 :=
  nodePacked 25 2 false
    [(0x7f77bbbbcd5deee4, .force 63 42 (.force 29 17 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x88444400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_42100040000,
     True.intro⟩

public theorem win_200003_10900000 : Winning 30 0x200003 0x10900000 :=
  nodePacked 16 2 false
    [(0x7bde7bde6b4e7bdc, .force 63 42 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x802084008420, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x21000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10c00000 : Winning 30 0x200003 0x10c00000 :=
  nodePacked 25 2 false
    [(0xcfdddddfcd1dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000002228, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_11000004 : Winning 30 0x200003 0x11000004 :=
  nodePacked 16 3 false
    [(0x7bfefbde0ade7bd8, .force 48 32 (.force 26 31 (.force 42 63 (.force 15 37 (.fork 10 5 58))))),
    (0x8400042000008420, .force 48 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x4000000, .force 32 48 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 17 49 (.fork 34 35 51))))))),
    (0xe0000000, .force 48 32 (.force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))),
    (0x1000100000000, .force 41 61 (.force 26 31 (.force 42 63 (.force 40 43 (.force 11 56 (.force 60 20 (.force 3 22 (.force 15 7 (.fork 10 5 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_11000008 : Winning 30 0x200003 0x11000008 :=
  nodePacked 16 2 false
    [(0x7bde7bde6ade7bd4, .force 63 42 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x80008020, .force 48 32 (.force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))),
    (0x4000400, .force 32 48 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 17 49 (.fork 34 35 51))))))),
    (0x2100000000, .force 41 61 (.force 42 63 (.force 43 40 (.force 26 31 (.force 10 58 (.force 11 56 (.force 8 9 (.fork 59 25 27)))))))),
    (0x420840000000000, .force 41 61 (.force 26 31 (.force 56 11 (.force 48 32 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0x1000000000000, .force 61 41 (.force 31 26 (.force 63 42 (.force 60 62 (.force 40 20 (.force 15 47 (.force 45 30 (.force 13 29 (.fork 5 9 10))))))))),
    (0x8000000000000000, .force 48 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_11010000 : Winning 30 0x200003 0x11010000 :=
  nodePacked 20 2 false
    [(0xc0000c, .force 61 41 (.force 63 42 (.fork 60 40 62))),
    (0xeffffcffee0efff0, .force 22 23 (.force 3 2 (.fork 60 40 41))),
    (0x1000030000000000, .force 2 3 (.force 22 23 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_11100000 : Winning 30 0x200003 0x11100000 :=
  nodePacked 16 2 false
    [(0x7bde7bde6ace7bdc, .force 63 42 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x802084008420, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x21000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
