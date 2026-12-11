module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200028_8000000000800400 : Winning 30 0x200028 0x8000000000800400 :=
  nodePacked 41 0 false
    [(0xbdcdddddd5dd9d5, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x6002000022022202, .force 60 22 (.force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.fork 56 11 52)))))),
    (0x200200000000, .force 37 53 (.force 22 60 (.force 7 52 (.force 6 4 (.force 9 12 (.fork 1 13 61)))))),
    (0x421002000000000, .force 60 22 (.force 1 61 (.force 9 13 (.force 12 6 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))),
    (0x1000000000000000, .force 37 53 (.force 33 45 (.force 48 18 (.force 15 26 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 13 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000800800 : Winning 30 0x200028 0x8000000000800800 :=
  nodePacked 0 1 false
    [(0x6, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 33 18 (.force 41 45 (.force 42 47 (.force 40 43 (.fork 60 20 22))))))))),
    (0x80008000d7d0, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x7fff7fff7f5f2000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000801000 : Winning 30 0x200028 0x8000000000801000 :=
  nodePacked 0 1 false
    [(0x2002220002022002, .force 37 53 (.force 15 10 (.force 7 11 (.force 4 6 (.force 52 22 (.force 36 20 (.fork 38 39 55))))))),
    (0x4, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 60 41 (.force 30 45 (.fork 26 18 48))))))),
    (0x5bdc9ddfdd5dcdd0, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x420000000000200, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x1002000000000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.fork 10 11 15)))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000020801000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000400000801000,
     True.intro⟩

public theorem win_200028_8000000000802000 : Winning 30 0x200028 0x8000000000802000 :=
  nodePacked 0 1 false
    [(0x6, .force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0x8000800053d0, .force 37 53 (.force 1 2 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))),
    (0x8400, .force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.force 40 20 (.force 42 43 (.force 47 32 (.force 44 46 (.force 12 28 (.force 4 8 (.fork 6 7 9)))))))))))),
    (0x7fff7fff7f5f0800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000804000 : Winning 30 0x200028 0x8000000000804000 :=
  nodePacked 15 0 false
    [(0x3757, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x880, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 0 10 (.fork 1 2 61)))))),
    (0x7fffffffff5f0000, .force 0 10 (.force 7 11 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000808000 : Winning 30 0x200028 0x8000000000808000 :=
  nodePacked 12 0 false
    [(0x4db74db74d174d95, .force 9 6 (.force 1 13 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))),
    (0x2000000000000002, .force 37 53 (.force 6 9 (.force 7 4 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 54)))))))),
    (0x248200020002000, .force 6 9 (.force 4 7 (.force 0 8 (.force 1 2 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55)))))))),
    (0x100812080000, .force 6 9 (.force 4 7 (.force 0 8 (.force 1 2 (.force 37 53 (.force 38 55 (.force 39 36 (.force 41 61 (.fork 22 54 60))))))))),
    (0x1000020000400000, .force 9 6 (.force 1 13 (.force 0 2 (.force 4 8 (.force 37 53 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))))),
    (0x4000000000, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.force 41 61 (.force 25 57 (.force 42 59 (.force 40 43 (.fork 60 20 22)))))))))]
    [6, 9, 31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_8000000000808040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_8000000000808200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_8000000080808000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_8000800000808000,
     True.intro⟩

public theorem win_200028_8000000000810000 : Winning 30 0x200028 0x8000000000810000 :=
  nodePacked 1 0 false
    [(0xdd55, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x7fffffffff5e0080, .force 9 13 (.force 0 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x2200, .force 41 61 (.force 60 22 (.force 37 53 (.force 0 2 (.force 45 33 (.fork 15 10 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000820000 : Winning 30 0x200028 0x8000000000820000 :=
  nodePacked 15 0 false
    [(0x7657, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x880, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x7fffffffff5d0100, .force 0 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000840000 : Winning 30 0x200028 0x8000000000840000 :=
  nodePacked 1 0 false
    [(0x5bdcdddfdd59ddd5, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x2200, .force 0 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))),
    (0x2423222022020000, .force 9 13 (.force 0 2 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000880000 : Winning 30 0x200028 0x8000000000880000 :=
  nodePacked 0 1 false
    [(0x2206, .force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0x9dd0, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x7fffffff77574000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [27, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000008880000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000080880000,
     True.intro⟩

public theorem win_200028_8000000000900000 : Winning 30 0x200028 0x8000000000900000 :=
  nodePacked 15 0 false
    [(0x7657, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x880, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x7fffffffff4f0100, .force 0 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000c00000 : Winning 30 0x200028 0x8000000000c00000 :=
  nodePacked 1 0 false
    [(0x5bdcdddfdd1dddd5, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x2200, .force 0 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))),
    (0x2423222022020000, .force 0 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000001800000 : Winning 30 0x200028 0x8000000001800000 :=
  nodePacked 15 0 false
    [(0x7655, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x7ffffffffe5f0102, .force 10 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13))))),
    (0x880, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000002800000 : Winning 30 0x200028 0x8000000002800000 :=
  nodePacked 15 0 false
    [(0x3757, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x880, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x7ffffffffd5f4000, .force 7 11 (.force 0 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000004800000 : Winning 30 0x200028 0x8000000004800000 :=
  nodePacked 0 1 false
    [(0x3002, .force 37 53 (.force 15 10 (.force 7 11 (.force 52 22 (.force 4 6 (.force 36 20 (.fork 38 39 55))))))),
    (0x4, .force 37 53 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 22 52 (.force 41 60 (.fork 1 13 61)))))))),
    (0xcf50, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x7ffffffffb5f0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000008800000 : Winning 30 0x200028 0x8000000008800000 :=
  nodePacked 0 1 false
    [(0x2206, .force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0xdd50, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))))),
    (0x7fffffff77570080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [19, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000008880000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000088800000,
     True.intro⟩

public theorem win_200028_8000000010800000 : Winning 30 0x200028 0x8000000010800000 :=
  nodePacked 15 0 false
    [(0x7655, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x7fffffffef5f0102, .force 10 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13))))),
    (0x880, .force 0 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000020800000 : Winning 30 0x200028 0x8000000020800000 :=
  nodePacked 0 1 false
    [(0x206, .force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0x80008000c5d0, .force 1 2 (.force 41 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x7fff3fff5f5f2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [12, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000020801000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000400020800000,
     True.intro⟩

public theorem win_200028_8000000040800000 : Winning 30 0x200028 0x8000000040800000 :=
  nodePacked 15 0 false
    [(0x7655, .force 37 53 (.force 48 26 (.force 7 11 (.force 22 52 (.force 33 18 (.fork 41 45 60)))))),
    (0x7fffffffbf5f0102, .force 10 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13))))),
    (0x880, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 48 26 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000080800000 : Winning 30 0x200028 0x8000000080800000 :=
  nodePacked 0 1 false
    [(0x2206, .force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0x1dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x7fffffff77574000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [15, 19, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000080808000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000080880000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000088800000,
     True.intro⟩

public theorem win_200028_8000000100800000 : Winning 30 0x200028 0x8000000100800000 :=
  nodePacked 15 0 false
    [(0x3757, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x880, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 60 22 (.fork 45 30 33)))))),
    (0x7ffffffeff5f4000, .force 7 11 (.force 0 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000200800000 : Winning 30 0x200028 0x8000000200800000 :=
  nodePacked 1 0 false
    [(0xdd55, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x7ffffffdff5f0080, .force 9 13 (.force 0 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x2200, .force 41 61 (.force 0 2 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000400800000 : Winning 30 0x200028 0x8000000400800000 :=
  nodePacked 15 0 false
    [(0x8000000027655, .force 7 11 (.force 37 53 (.force 22 52 (.force 41 60 (.force 48 26 (.fork 33 18 45)))))),
    (0x7ff7fffbff5d0102, .force 10 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13))))),
    (0x880, .force 0 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000800800000 : Winning 30 0x200028 0x8000000800800000 :=
  nodePacked 1 0 false
    [(0xdcd5, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x7ffffff7ff5f0100, .force 0 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2200, .force 0 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000001000800000 : Winning 30 0x200028 0x8000001000800000 :=
  nodePacked 15 0 false
    [(0x7657, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x880, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x7fffffefff5f0100, .force 0 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000002000800000 : Winning 30 0x200028 0x8000002000800000 :=
  nodePacked 1 0 false
    [(0xcd95, .force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28))))))),
    (0x40, .force 0 2 (.force 10 15 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 11 56 (.fork 9 8 13))))))))),
    (0x3200, .force 0 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 60))))))))),
    (0x7fffffdfff5f0000, .force 0 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000004000800000 : Winning 30 0x200028 0x8000004000800000 :=
  nodePacked 15 0 false
    [(0x7655, .force 7 11 (.force 37 53 (.force 22 52 (.force 60 41 (.force 30 45 (.fork 26 18 48)))))),
    (0x7fffffbfff5f0102, .force 10 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13))))),
    (0x880, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000008000800000 : Winning 30 0x200028 0x8000008000800000 :=
  nodePacked 7 0 false
    [(0x7655, .force 15 11 (.force 37 53 (.force 22 52 (.force 48 26 (.force 33 18 (.fork 41 45 60)))))),
    (0x7fffff7fff5f0102, .force 6 4 (.force 15 11 (.force 12 9 (.force 10 0 (.fork 14 2 13))))),
    (0x8800, .force 37 53 (.force 22 52 (.force 6 4 (.force 9 12 (.force 41 60 (.fork 1 13 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000010000800000 : Winning 30 0x200028 0x8000010000800000 :=
  nodePacked 15 0 false
    [(0x3757, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x880, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x7ffffeffff5f4000, .force 7 11 (.force 0 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000020000800000 : Winning 30 0x200028 0x8000020000800000 :=
  nodePacked 15 0 false
    [(0x7703, .force 37 53 (.force 7 11 (.force 52 22 (.force 4 6 (.force 36 20 (.fork 38 39 55)))))),
    (0x7f7ffd7fff5f0014, .force 10 0 (.force 11 7 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x800080000000c0, .force 0 10 (.force 2 1 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))))),
    (0x800, .force 0 10 (.force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 37 53 (.force 38 55 (.force 39 36 (.force 51 27 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000040000800000 : Winning 30 0x200028 0x8000040000800000 :=
  nodePacked 0 1 false
    [(0x800080005056, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 60 41 (.force 30 45 (.fork 26 18 48))))))),
    (0x8780, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x7fff7bff7f5f2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000080000800000 : Winning 30 0x200028 0x8000080000800000 :=
  nodePacked 15 0 false
    [(0x80008000007743, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0x7f7ff77fff5f0014, .force 10 0 (.force 11 7 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x880, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000100000800000 : Winning 30 0x200028 0x8000100000800000 :=
  nodePacked 15 0 false
    [(0x7655, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x7fffefffff5f0102, .force 10 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13))))),
    (0x880, .force 0 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000200000800000 : Winning 30 0x200028 0x8000200000800000 :=
  nodePacked 15 0 false
    [(0x7605, .force 37 53 (.force 7 11 (.force 52 22 (.force 4 6 (.force 36 20 (.fork 38 39 55)))))),
    (0x7fffdfffff5f0102, .force 10 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13))))),
    (0x8d0, .force 37 53 (.force 0 10 (.force 48 26 (.force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000400000800000 : Winning 30 0x200028 0x8000400000800000 :=
  nodePacked 0 1 false
    [(0x2206, .force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0xcd50, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x7fffbfffdf5f0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [12, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000400000801000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000400020800000,
     True.intro⟩

public theorem win_200028_8000800000800000 : Winning 30 0x200028 0x8000800000800000 :=
  nodePacked 15 0 false
    [(0x7655, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x7fff7fffff5f0102, .force 10 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13))))),
    (0x880, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8001000000800000 : Winning 30 0x200028 0x8001000000800000 :=
  nodePacked 1 0 false
    [(0x59dcdddddd5dddd5, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x2200, .force 0 2 (.force 15 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))),
    (0x2202222222020000, .force 0 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x400000000000000, .force 53 37 (.force 0 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8021000000800000,
     True.intro⟩

public theorem win_200028_8002000000800000 : Winning 30 0x200028 0x8002000000800000 :=
  nodePacked 15 0 false
    [(0x7655, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x7ffdffffff5f0102, .force 10 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13))))),
    (0x880, .force 37 53 (.force 0 10 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8004000000800000 : Winning 30 0x200028 0x8004000000800000 :=
  nodePacked 15 0 false
    [(0x7655, .force 7 11 (.force 37 53 (.force 22 52 (.force 60 41 (.force 30 45 (.fork 26 18 48)))))),
    (0x7ffbffffff5f0102, .force 10 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13))))),
    (0x880, .force 0 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8008000000800000 : Winning 30 0x200028 0x8008000000800000 :=
  nodePacked 0 1 false
    [(0x2206, .force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0xdd50, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x7777ffffff5f0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8088000000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8808000000800000,
     True.intro⟩

public theorem win_200028_8010000000800000 : Winning 30 0x200028 0x8010000000800000 :=
  nodePacked 15 0 false
    [(0x4cc5, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))))),
    (0x7fefffefff4f0102, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13))))),
    (0x1000103210, .force 0 10 (.force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8020000000800000 : Winning 30 0x200028 0x8020000000800000 :=
  nodePacked 0 1 false
    [(0x4, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 57 25 (.force 60 22 (.force 20 40 (.force 45 30 (.force 51 54 (.force 17 34 (.fork 33 37 49))))))))))))),
    (0x3310, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x40, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 25 57 59))))))))),
    (0x7bdeffffff5f0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0xcc00, .force 1 2 (.force 9 13 (.force 41 61 (.force 57 25 (.force 60 22 (.force 20 40 (.force 51 54 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))))))]
    [1, 48, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8020000000800002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8021000000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8420000000800000,
     True.intro⟩

public theorem win_200028_8040000000800000 : Winning 30 0x200028 0x8040000000800000 :=
  nodePacked 15 0 false
    [(0x7655, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x7fbfffffff5f0102, .force 10 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13))))),
    (0x880, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8080000000800000 : Winning 30 0x200028 0x8080000000800000 :=
  nodePacked 0 1 false
    [(0x2206, .force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0x9d50, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x7777ff7fff5f4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [7, 39, 51, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8080000000800080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8080008000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8088000000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8880000000800000,
     True.intro⟩

public theorem win_200028_8100000000800000 : Winning 30 0x200028 0x8100000000800000 :=
  nodePacked 1 0 false
    [(0xdd55, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x7effffffff5f0080, .force 9 13 (.force 0 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x2200, .force 41 61 (.force 60 22 (.force 37 53 (.force 0 2 (.force 45 33 (.fork 15 10 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8200000000800000 : Winning 30 0x200028 0x8200000000800000 :=
  nodePacked 15 0 false
    [(0x7755, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x7dffffffff5f0002, .force 10 0 (.force 7 11 (.force 6 4 (.force 14 2 (.fork 12 9 13))))),
    (0x880, .force 37 53 (.force 0 10 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8400000000800000 : Winning 30 0x200028 0x8400000000800000 :=
  nodePacked 0 1 false
    [(0x4, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53))))))))),
    (0xdd50, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x7bdeffffff5f0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x2200, .force 1 2 (.force 15 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))),
    (0x1000000000000, .force 53 37 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13))))))]
    [1, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8400000000800002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8420000000800000,
     True.intro⟩

public theorem win_200028_8800000000800000 : Winning 30 0x200028 0x8800000000800000 :=
  nodePacked 0 1 false
    [(0x2206, .force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0xdd50, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))))),
    (0x7777ffffff5f0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [51, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8808000000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8880000000800000,
     True.intro⟩

public theorem win_200028_9000000000800000 : Winning 30 0x200028 0x9000000000800000 :=
  nodePacked 1 0 false
    [(0x4bdcdddfdd5dddd5, .force 61 41 (.force 37 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x2200, .force 0 2 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))),
    (0x423222022020000, .force 0 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_b000000000800000,
     True.intro⟩

public theorem win_200028_a000000000800000 : Winning 30 0x200028 0xa000000000800000 :=
  nodePacked 0 1 false
    [(0x800053d6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 33 18 (.force 41 45 (.force 42 47 (.force 40 43 (.fork 60 20 22))))))))),
    (0x800000000400, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 15))))))))))),
    (0xfff7fff7f5f2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8))))),
    (0x8000, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))))))))]
    [60, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000000800000,
     True.intro⟩

public theorem win_200028_c000000000800000 : Winning 30 0x200028 0xc000000000800000 :=
  nodePacked 41 0 false
    [(0x2ace59dd7b1b77d3, .force 60 22 (.force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.fork 56 11 52)))))),
    (0x40000000004, .force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.force 56 11 (.force 1 61 (.fork 60 22 52))))))),
    (0x531802284048800, .force 1 61 (.force 60 22 (.force 9 13 (.force 12 6 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))),
    (0x400000, .force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.force 56 11 (.force 1 61 (.force 60 52 (.force 13 9 (.fork 49 17 25))))))))),
    (0x200000000000, .force 53 37 (.force 61 1 (.force 57 49 (.force 25 9 (.force 60 22 (.force 51 54 (.force 38 12 (.fork 35 19 44)))))))),
    (0x1000000000000000, .force 61 1 (.force 37 53 (.force 33 45 (.force 48 18 (.force 15 26 (.force 11 7 (.force 10 0 (.force 9 8 (.force 25 57 (.force 13 49 (.fork 12 6 14)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000000202 : Winning 30 0x200041 0x1000000000000202 :=
  nodePacked 5 2 false
    [(0xbde7bde7bde799c, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x421802184018400, .force 4 7 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25)))))),
    (0xe000040000000000, .force 4 7 (.force 37 53 (.force 38 55 (.force 39 36 (.force 15 10 (.force 51 27 (.fork 12 8 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000000204 : Winning 30 0x200041 0x1000000000000204 :=
  nodePacked 5 1 false
    [(0xbde7bde7bde799a, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x421802184018400, .force 4 7 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25)))))),
    (0xe000040000000000, .force 4 7 (.force 37 53 (.force 38 55 (.force 39 36 (.force 15 10 (.force 51 27 (.fork 12 8 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000000208 : Winning 30 0x200041 0x1000000000000208 :=
  nodePacked 38 1 false
    [(0x6777f9bbdd9deca6, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x8800060422021100, .force 22 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36))))),
    (0x8000000000000, .force 63 42 (.force 4 55 (.force 5 7 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))))),
    (0x80000000000000, .force 22 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 4 8 (.force 7 5 (.force 52 37 (.fork 20 23 36)))))))))]
    [4, 22] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10020000400020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10020000400008,
     True.intro⟩

public theorem win_200041_1000000000000210 : Winning 30 0x200041 0x1000000000000210 :=
  nodePacked 26 1 false
    [(0x6bde7bde7bde7d8e, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x8020, .force 31 16 (.force 42 63 (.force 10 58 (.force 2 14 (.force 1 3 (.force 22 62 (.force 61 41 (.force 23 20 (.force 19 27 (.force 30 18 (.fork 28 25 29))))))))))),
    (0x802180010000, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 34 46 (.force 51 17 (.force 15 5 (.fork 12 13 25)))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 2 (.force 38 50 (.force 22 54 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))))),
    (0x8420000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 2 (.force 50 38 (.force 51 49 (.force 17 34 (.force 19 18 (.force 25 29 (.fork 27 24 39)))))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_288001_8000020010020000,
     True.intro⟩

public theorem win_200041_1000000000000220 : Winning 30 0x200041 0x1000000000000220 :=
  nodePacked 38 1 false
    [(0x6777fbbbddddcc8c, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x880000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x422021100, .force 22 54 (.force 23 20 (.force 55 4 (.force 39 7 (.force 63 42 (.force 43 3 (.force 47 35 (.force 15 31 (.fork 51 27 59)))))))))]
    [1, 13, 42, 51, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10020000100010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10021000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_8010020000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10020004000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10060000000010,
     True.intro⟩

public theorem win_200041_1000000000000280 : Winning 30 0x200041 0x1000000000000280 :=
  nodePacked 26 1 false
    [(0x6bde7bde7bde7d1e, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x802180018020, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.force 12 8 (.force 34 46 (.fork 51 17 25)))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 12 8 13)))))))),
    (0x8420000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 12 8 13))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_288001_8000020010040000,
     True.intro⟩

public theorem win_200041_1000000000000300 : Winning 30 0x200041 0x1000000000000300 :=
  nodePacked 10 1 false
    [(0xbde7bde7bde789e, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37))))),
    (0x8020, .force 2 14 (.force 1 3 (.force 42 63 (.force 22 62 (.force 61 41 (.force 23 20 (.force 26 58 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29))))))))))),
    (0x6021802180010000, .force 14 2 (.force 5 15 (.force 4 7 (.force 38 55 (.force 26 50 (.fork 42 58 63)))))),
    (0x400000004000000, .force 2 14 (.force 5 15 (.force 7 4 (.force 37 53 (.force 22 52 (.fork 42 62 63)))))),
    (0x8000000000000000, .force 5 15 (.force 4 7 (.force 14 2 (.force 38 55 (.force 22 54 (.force 23 20 (.force 26 50 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200441_1000040000000300,
     True.intro⟩

public theorem win_200041_1000000000000402 : Winning 30 0x200041 0x1000000000000402 :=
  nodePacked 12 2 false
    [(0x7f7fbbbddddeaac, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x10, .force 3 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 29 46 (.fork 25 17 51))))))),
    (0x100, .force 9 3 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.force 7 5 (.force 22 54 (.force 57 41 (.force 20 23 (.fork 52 36 37))))))))))),
    (0xe800040422020000, .force 4 8 (.force 9 3 (.force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))))),
    (0x4000000000, .force 8 4 (.force 3 9 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 19 35 (.force 16 18 (.force 28 22 (.force 24 20 (.fork 26 27 31))))))))))),
    (0x8000000000000, .force 63 42 (.force 46 29 (.force 4 8 (.force 7 5 (.force 55 38 (.force 23 39 (.fork 3 9 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000000404 : Winning 30 0x200041 0x1000000000000404 :=
  nodePacked 38 1 false
    [(0xed27ff8fff0ffb0a, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 12 9 (.force 29 46 (.fork 25 17 51))))))),
    (0x250003000d000a0, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 9 1 3)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000000408 : Winning 30 0x200041 0x1000000000000408 :=
  nodePacked 38 1 false
    [(0xed07ff8fff0ffb06, .force 22 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36))))),
    (0x2700030009000a0, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 39 36 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))))))))),
    (0x80000000000000, .force 22 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 4 8 (.force 7 5 (.force 52 37 (.fork 20 23 36)))))))))]
    [4, 22] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_80020000400020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_80020000400008,
     True.intro⟩

public theorem win_200041_1000000000000410 : Winning 30 0x200041 0x1000000000000410 :=
  nodePacked 3 1 false
    [(0x6ba7b0abd90de0a6, .force 12 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.fork 38 51 54))))))),
    (0x58095006d00900, .force 1 2 (.force 9 12 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61))))))))),
    (0x200, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x400420020000, .force 1 2 (.force 12 9 (.force 41 61 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0x20000000000, .force 1 2 (.force 9 12 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))))),
    (0x8400040000000000, .force 1 2 (.force 9 12 (.force 13 5 (.force 61 41 (.force 29 45 (.force 17 25 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_1000000000001410,
     True.intro⟩

public theorem win_200041_1000000000000420 : Winning 30 0x200041 0x1000000000000420 :=
  nodePacked 22 1 false
    [(0xd37bbbbdd9dea8e, .force 42 63 (.force 38 54 (.force 34 46 (.force 51 17 (.force 12 25 (.fork 4 8 55)))))),
    (0x2c0000000000010, .force 23 20 (.force 63 42 (.force 3 43 (.force 12 9 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))),
    (0x4000000100, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 9 12 (.force 41 61 (.force 25 57 (.force 29 17 (.force 28 19 (.force 31 30 (.force 15 47 (.force 11 7 (.fork 26 16 56))))))))))))),
    (0x1000, .force 23 20 (.force 38 54 (.force 55 4 (.force 39 7 (.force 63 42 (.force 3 43 (.force 51 59 (.force 19 35 (.fork 27 15 31))))))))),
    (0x6000400422020000, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x40000000000, .force 23 20 (.force 38 54 (.force 4 55 (.force 12 8 (.force 9 3 (.force 25 51 (.force 57 41 (.force 17 29 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))))))),
    (0x8000000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 12 9 (.force 29 46 (.force 17 25 (.force 33 49 (.force 48 18 (.force 36 24 (.force 41 61 (.force 37 45 (.fork 38 39 54))))))))))))),
    (0x8000000000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.force 7 37 (.force 12 8 (.force 3 9 (.force 11 15 (.force 1 2 (.force 51 25 (.force 17 34 (.force 35 19 (.fork 41 44 61)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000000000480 : Winning 30 0x200041 0x1000000000000480 :=
  nodePacked 3 1 false
    [(0x6937bbbbd9dde026, .force 63 42 (.force 12 9 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))),
    (0x2c8004006000910, .force 1 2 (.force 9 12 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61))))))))),
    (0x400420021200, .force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 55 4 (.force 51 59 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))))),
    (0x8400040000000000, .force 1 2 (.force 9 12 (.force 13 5 (.force 61 41 (.force 29 45 (.force 17 25 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
