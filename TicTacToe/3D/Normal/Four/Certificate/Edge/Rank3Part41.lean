module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_820080000000 : Winning 30 0x200003 0x820080000000 :=
  nodePacked 5 2 false
    [(0x8ccc, .force 63 42 (.force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))))),
    (0x3210, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0xffff7dff7fdf4100, .force 15 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_820100000000 : Winning 30 0x200003 0x820100000000 :=
  nodePacked 37 2 false
    [(0x840c, .force 63 42 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))))),
    (0x3ad0, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 18 33 (.force 26 15 (.force 22 30 (.fork 23 20 43)))))))),
    (0x20000000000020, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 8 12 (.force 25 59 (.force 49 13 (.fork 17 29 33))))))))))),
    (0xffdf7ddeffdf4100, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_828000000000 : Winning 30 0x200003 0x828000000000 :=
  nodePacked 38 2 false
    [(0x77777012ddddefec, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x888012122021010, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8000040400000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [35, 43] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_8080008000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_808080000000800,
     True.intro⟩

public theorem win_200003_840000000100 : Winning 30 0x200003 0x840000000100 :=
  nodePacked 25 2 false
    [(0xdddd59dcdddddedc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2220220000002020, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [32, 37] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000400020800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000400000801000,
     True.intro⟩

public theorem win_200003_840000002000 : Winning 30 0x200003 0x840000002000 :=
  nodePacked 37 2 false
    [(0xc9dd58ddbb0f5bd4, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x1400200000400408, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))),
    (0x222010040900020, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x204008000, .force 5 53 (.force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0x20000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))),
    (0x2000000000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_840002000000 : Winning 30 0x200003 0x840002000000 :=
  nodePacked 37 2 false
    [(0x2004, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x20000000005e70, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0xb7df7bdffd9f0080, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))),
    (0x4000000000408000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000080020001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000480000001000,
     True.intro⟩

public theorem win_200003_840008000000 : Winning 30 0x200003 0x840008000000 :=
  nodePacked 37 2 false
    [(0xdddd59dfd5dddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_840020000000 : Winning 30 0x200003 0x840020000000 :=
  nodePacked 37 2 false
    [(0xd7dd59dddddddcdc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x802200202022300, .force 3 2 (.force 5 53 (.force 15 10 (.force 11 7 (.force 26 48 (.fork 41 56 61)))))),
    (0x20000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))),
    (0x2000000000000000, .force 3 2 (.force 5 53 (.force 13 9 (.force 15 10 (.force 49 25 (.force 33 17 (.fork 48 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_840080000000 : Winning 30 0x200003 0x840080000000 :=
  nodePacked 37 2 false
    [(0x5ddd59df5ddd5ddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [15, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_80000b0000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_80000d0000000000,
     True.intro⟩

public theorem win_200003_840100000000 : Winning 30 0x200003 0x840100000000 :=
  nodePacked 37 2 false
    [(0xdddd59dedddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_848000000000 : Winning 30 0x200003 0x848000000000 :=
  nodePacked 37 2 false
    [(0xdddd7055dddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202030222020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [35, 43] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000088800000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000880800000000,
     True.intro⟩

public theorem win_200003_880000000100 : Winning 30 0x200003 0x880000000100 :=
  nodePacked 35 2 false
    [(0x40000000c000c, .force 41 61 (.force 38 44 (.force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))))),
    (0x8880444000001010, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))),
    (0x777333b3ddd1eee0, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))),
    (0x8000422020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 38 44 (.force 4 55 (.force 52 36 (.force 7 37 (.fork 6 5 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_880000002000 : Winning 30 0x200003 0x880000002000 :=
  nodePacked 35 2 false
    [(0x8000c, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))),
    (0xdff305b3ddd1cff0, .force 41 61 (.force 3 2 (.force 51 19 (.force 17 34 (.force 38 44 (.fork 25 12 29)))))),
    (0x4600420061000, .force 63 42 (.force 3 2 (.force 51 19 (.force 55 59 (.force 38 4 (.fork 41 44 61)))))),
    (0x8000002000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 38 44 (.force 4 55 (.force 12 8 (.fork 6 9 54))))))),
    (0x4000000000, .force 3 2 (.force 19 51 (.force 41 61 (.force 22 60 (.force 23 20 (.force 25 28 (.force 31 27 (.force 16 26 (.fork 17 18 29))))))))),
    (0x120000000000, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))),
    (0x2000000000000000, .force 3 2 (.force 51 19 (.force 17 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_880002000000 : Winning 30 0x200003 0x880002000000 :=
  nodePacked 48 2 false
    [(0xe00060006200c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xfff07750fdd8dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58)))))),
    (0x2000000000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 20 23 (.force 26 30 (.fork 16 31 32)))))))]
    [35, 39] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_4000402000004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_4000402040000000,
     True.intro⟩

public theorem win_200003_880008000000 : Winning 30 0x200003 0x880008000000 :=
  nodePacked 51 2 false
    [(0x30002000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xf7f47771f7d0f7f0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [11, 35, 39, 59] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_800088800000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_800088000000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_800088008000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_800888000000000,
     True.intro⟩

public theorem win_200003_880020000000 : Winning 30 0x200003 0x880020000000 :=
  nodePacked 48 2 false
    [(0xe00060006000c, .force 63 42 (.force 53 58 (.force 16 32 (.force 37 5 (.fork 26 15 31))))),
    (0xfff07770dfd8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 33 (.force 26 30 (.force 11 56 (.fork 15 7 37)))))))]
    [35, 39] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_4020400000004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_4020400040000000,
     True.intro⟩

public theorem win_200003_880080000000 : Winning 30 0x200003 0x880080000000 :=
  nodePacked 15 2 false
    [(0x18dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 37 52 (.force 48 26 (.fork 33 18 45))))))),
    (0xffff77777fdf4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [35, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_880880000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_888080000000,
     True.intro⟩

public theorem win_200003_880100000000 : Winning 30 0x200003 0x880100000000 :=
  nodePacked 35 2 false
    [(0xc, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))))),
    (0x8000004000001110, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))),
    (0x77f373b25dd16ee0, .force 42 63 (.force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))))),
    (0x80c0004a20e8000, .force 3 2 (.force 41 61 (.force 22 60 (.force 38 44 (.force 4 55 (.force 12 8 (.fork 6 9 54)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200803_8000c0000000100,
     True.intro⟩

public theorem win_200003_888000000000 : Winning 30 0x200003 0x888000000000 :=
  nodePacked 35 2 false
    [(0xc, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))))),
    (0x8080404000001010, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))),
    (0x77733333ddd1efe0, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))),
    (0x80c0404220e0000, .force 3 2 (.force 41 61 (.force 22 60 (.force 38 44 (.force 4 55 (.force 12 8 (.fork 6 9 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000002008 : Winning 30 0x200003 0x1000000002008 :=
  nodePacked 12 2 false
    [(0x7774bb99fdd9cee4, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x802002000000110, .force 61 41 (.force 63 42 (.force 29 46 (.force 25 17 (.force 60 62 (.force 28 44 (.force 22 19 (.fork 20 23 40)))))))),
    (0x88404400020000, .force 8 4 (.force 41 61 (.force 42 63 (.force 43 40 (.force 59 25 (.force 11 27 (.force 10 9 (.fork 26 56 58)))))))),
    (0x40002000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 6 54 (.force 7 5 (.fork 52 36 37)))))))))),
    (0x8000000000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23)))))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_1000001001080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_1001000001080,
     True.intro⟩

public theorem win_200003_1000000102000 : Winning 30 0x200003 0x1000000102000 :=
  nodePacked 12 2 false
    [(0x7776bbbfddcdceec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x888004000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8000440022020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000402000 : Winning 30 0x200003 0x1000000402000 :=
  nodePacked 25 2 false
    [(0x88004000001014, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))),
    (0x3f76bbbbdd9dcee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x100, .force 17 29 (.force 49 33 (.force 61 41 (.force 57 53 (.force 51 34 (.force 60 54 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))))),
    (0x8000400400020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x4000000020000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61)))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 61 41 (.force 57 53 (.force 51 34 (.force 60 54 (.force 38 12 (.force 55 4 (.fork 63 59 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000020000008 : Winning 30 0x200003 0x1000020000008 :=
  nodePacked 38 2 false
    [(0x7776bbb9ddd9eee4, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888000002020110, .force 41 61 (.force 35 44 (.force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.fork 34 33 46))))))),
    (0x400000001000, .force 61 41 (.force 63 42 (.force 60 62 (.force 55 4 (.force 51 59 (.force 57 54 (.force 49 53 (.fork 17 33 34)))))))),
    (0x8000000400000000, .force 4 55 (.force 41 61 (.force 44 35 (.force 12 8 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x40000000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57)))))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_112400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_102480000,
     True.intro⟩

public theorem win_200003_1000020100000 : Winning 30 0x200003 0x1000020100000 :=
  nodePacked 12 2 false
    [(0x7776bbbbddcdeeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 51 25 (.fork 35 19 44))))))),
    (0x8888444402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000020400000 : Winning 30 0x200003 0x1000020400000 :=
  nodePacked 12 2 false
    [(0x7356bbbbdd9deeec, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))),
    (0x8ca8400402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x4000000000, .force 8 4 (.force 3 2 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.fork 3 2 6))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000080000004 : Winning 30 0x200003 0x1000080000004 :=
  nodePacked 25 3 false
    [(0xdfdcdddd5dddddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.fork 37 49 53))))),
    (0x2022222200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000080000008 : Winning 30 0x200003 0x1000080000008 :=
  nodePacked 25 2 false
    [(0x7f76bbb95dd9eee4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2002402000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2402002000,
     True.intro⟩

public theorem win_200003_1000080100000 : Winning 30 0x200003 0x1000080100000 :=
  nodePacked 12 2 false
    [(0x7776bbbf5dcdeeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000080400000 : Winning 30 0x200003 0x1000080400000 :=
  nodePacked 25 2 false
    [(0xc088444400001114, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.fork 37 49 53))))),
    (0x3f76bbbb5d9deee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1020000002000 : Winning 30 0x200003 0x1020000002000 :=
  nodePacked 38 2 false
    [(0x7770b9bfddddceec, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x88a000022021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8004440000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1020020000000 : Winning 30 0x200003 0x1020020000000 :=
  nodePacked 12 2 false
    [(0x7356b9bbddddeeec, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x10, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 42 63 (.force 25 59 (.force 26 58 (.force 53 37 (.force 27 24 (.force 31 16 (.force 19 23 (.fork 51 35 38))))))))))))),
    (0x8ca8444402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_1004000800004,
     True.intro⟩

public theorem win_200003_1020080000000 : Winning 30 0x200003 0x1020080000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0xfffefdff7fdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1040000002000 : Winning 30 0x200003 0x1040000002000 :=
  nodePacked 12 2 false
    [(0x248000000000244, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x9190000000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0xc26d9bfdf9fcca0, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.fork 4 8 55)))))),
    (0x4000000000400000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.fork 3 2 6)))))),
    (0x2000220020000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 11 15 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))),
    (0x4000000000, .force 4 8 (.force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.force 22 60 (.force 23 20 (.fork 63 43 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1040020000000 : Winning 30 0x200003 0x1040020000000 :=
  nodePacked 5 2 false
    [(0x59dcd9dddddddddc, .force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x2200, .force 3 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0xa222222202020000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))),
    (0x400000000000000, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1040080000000 : Winning 30 0x200003 0x1040080000000 :=
  nodePacked 5 2 false
    [(0x59dcd9dd7ddddddc, .force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x2200, .force 3 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0xa622222202020000, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1080000002000 : Winning 30 0x200003 0x1080000002000 :=
  nodePacked 12 2 false
    [(0x7774b39bfdddceec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888006400000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8002440002020000, .force 4 8 (.force 3 2 (.force 9 6 (.force 41 61 (.force 38 55 (.force 44 35 (.fork 60 22 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1080020000000 : Winning 30 0x200003 0x1080020000000 :=
  nodePacked 12 2 false
    [(0x7776b3bbddddeeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 41 61 (.force 3 2 (.force 22 60 (.force 6 9 (.force 38 54 (.force 51 25 (.fork 35 19 44))))))),
    (0x8888444402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1080080000000 : Winning 30 0x200003 0x1080080000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xfffef7ff7fdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000002008 : Winning 30 0x200003 0x2000000002008 :=
  nodePacked 12 2 false
    [(0x7f75bb9bddddcee4, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 61 41 (.force 63 42 (.force 29 46 (.force 25 17 (.force 60 62 (.force 28 44 (.force 22 19 (.fork 20 23 40)))))))),
    (0x88404420020000, .force 61 41 (.force 63 42 (.force 60 62 (.force 40 20 (.force 44 28 (.force 8 4 (.force 36 32 (.fork 24 48 56)))))))),
    (0x8000040000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 45 33 (.force 15 30 (.fork 5 10 53)))))))))))]
    [25, 37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_10000000401080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_10002000001080,
     True.intro⟩

public theorem win_200003_2000000008008 : Winning 30 0x200003 0x2000000008008 :=
  nodePacked 25 2 false
    [(0x7775bbbbdddd6764, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x88404420020010, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27))))))),
    (0x1000, .force 41 61 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0x40000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.force 22 23 (.force 28 19 (.fork 12 38 44))))))))),
    (0x800000000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 12 38 (.force 8 4 (.force 60 54 (.force 40 20 (.fork 42 43 63))))))))),
    (0x8000000000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 12 38 (.force 8 4 (.force 60 54 (.force 40 20 (.fork 42 43 59)))))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7000000200,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e000000200,
     True.intro⟩

public theorem win_200003_2000000102000 : Winning 30 0x200003 0x2000000102000 :=
  nodePacked 25 2 false
    [(0x7f75bbbbddcdceec, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8080444000001110, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.fork 41 60 61)))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61)))))),
    (0x8000000000000, .force 29 17 (.force 41 61 (.force 3 2 (.force 63 42 (.force 12 46 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000108000 : Winning 30 0x200003 0x2000000108000 :=
  nodePacked 25 2 false
    [(0x7f75bbbbddcd6eec, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8080444000001110, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.fork 3 2 22)))))),
    (0x8000420020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000402000 : Winning 30 0x200003 0x2000000402000 :=
  nodePacked 25 2 false
    [(0x4000000000000104, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x3f75bbbbdd9dcee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x88004000001010, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27))))))),
    (0x400420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61)))))),
    (0x40000000000, .force 17 29 (.force 61 41 (.force 51 34 (.force 38 12 (.force 55 4 (.force 63 59 (.force 60 62 (.force 2 3 (.force 54 57 (.force 53 52 (.force 37 5 (.force 36 39 (.force 40 20 (.force 32 44 (.fork 48 16 58))))))))))))))),
    (0x8000000000000000, .force 17 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 4 8 (.force 19 35 (.force 18 16 (.force 33 48 (.force 41 61 (.force 45 37 (.fork 9 6 57)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000408000 : Winning 30 0x200003 0x2000000408000 :=
  nodePacked 25 2 false
    [(0x77757bbb5d9d6eec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8880800080000110, .force 17 29 (.force 41 61 (.force 51 34 (.force 3 2 (.force 35 19 (.fork 38 12 44)))))),
    (0x8004420021000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27))))))),
    (0x40000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000002002000 : Winning 30 0x200003 0x2000002002000 :=
  nodePacked 37 2 false
    [(0x7fdc7bde70de5bdc, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x2180018d018420, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000020000008 : Winning 30 0x200003 0x2000020000008 :=
  nodePacked 15 2 false
    [(0x7fdc7bde5bde7bd4, .force 63 42 (.force 31 47 (.force 5 10 (.force 26 16 (.fork 37 48 53))))),
    (0x20000000000420, .force 61 41 (.force 63 42 (.force 31 47 (.force 26 16 (.force 60 62 (.force 30 45 (.force 22 18 (.fork 20 23 40)))))))),
    (0x802180010000, .force 10 5 (.force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 8 9 (.force 12 4 (.force 43 40 (.fork 59 25 27))))))))),
    (0x4000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 37 53 (.force 42 63 (.force 25 59 (.force 32 47 (.force 48 16 (.force 36 24 (.fork 38 39 51))))))))))),
    (0x40000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 37 53 (.force 26 48 (.force 31 16 (.force 61 41 (.force 63 47 (.force 60 62 (.force 28 44 (.force 40 20 (.force 24 56 (.force 25 27 (.force 22 19 (.fork 30 18 45)))))))))))))))),
    (0x1000000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 43 40 (.force 51 38 (.force 17 34 (.force 39 27 (.force 47 35 (.fork 37 32 53))))))))))))),
    (0x8000000000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 48 26 (.force 16 32 (.force 36 24 (.force 38 39 (.fork 4 8 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000020100000 : Winning 30 0x200003 0x2000020100000 :=
  nodePacked 15 2 false
    [(0x10001000003bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xffedffefdfcf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000020400000 : Winning 30 0x200003 0x2000020400000 :=
  nodePacked 15 2 false
    [(0x4000000000003bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 63 42 (.force 31 47 (.force 26 16 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))),
    (0xbffdfbffdf9f4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x40000000000, .force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000080000008 : Winning 30 0x200003 0x2000080000008 :=
  nodePacked 12 2 false
    [(0x7f75bbbb5dddeee4, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x88000002020110, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 15 14 (.fork 5 9 10)))))),
    (0x404420000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 43 40 (.force 59 25 (.force 11 27 (.force 10 9 (.fork 26 56 58)))))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.fork 15 10 14)))))))),
    (0x8000000000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 51 25 (.force 34 17 (.fork 42 43 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000080100000 : Winning 30 0x200003 0x2000080100000 :=
  nodePacked 12 2 false
    [(0x7775bbbf5dcdeeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 41 61 (.force 3 2 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000080400000 : Winning 30 0x200003 0x2000080400000 :=
  nodePacked 25 2 false
    [(0x8404420021004, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27))))))),
    (0x3f75bbbb5d9deee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8080000000000110, .force 17 29 (.force 41 61 (.force 51 34 (.force 12 38 (.force 3 2 (.fork 9 6 57)))))),
    (0x4000040000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2020000002000 : Winning 30 0x200003 0x2020000002000 :=
  nodePacked 25 2 false
    [(0x7775e9b3ddddceec, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x888104c00000110, .force 17 29 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))),
    (0x8000040000001000, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26)))))))),
    (0x20020000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2020000008000 : Winning 30 0x200003 0x2020000008000 :=
  nodePacked 38 2 false
    [(0x7775b0bfdddd6eec, .force 4 55 (.force 12 8 (.force 63 42 (.force 29 46 (.fork 25 17 51))))),
    (0x888010022021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x80004c0000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2020020000000 : Winning 30 0x200003 0x2020020000000 :=
  nodePacked 15 2 false
    [(0x100000000003bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))),
    (0xfefdfdffdbdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2020080000000 : Winning 30 0x200003 0x2020080000000 :=
  nodePacked 12 2 false
    [(0x10000000400aeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0xfefdfdff7bdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2040000002000 : Winning 30 0x200003 0x2040000002000 :=
  nodePacked 26 2 false
    [(0x400000000040000c, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 24 28 (.force 25 27 (.force 57 9 (.force 51 54 (.fork 17 29 34))))))))))),
    (0x9cdcd9dfd99f1310, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))),
    (0x320000020000ce0, .force 16 31 (.force 3 2 (.force 48 32 (.force 37 15 (.force 33 18 (.fork 41 45 61)))))),
    (0x200022000000c000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25)))))))),
    (0x1000000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 27 (.force 30 18 (.fork 28 25 29))))))))]
    [25, 37] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000000200040008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8001000200040000,
     True.intro⟩

public theorem win_200003_2040000008000 : Winning 30 0x200003 0x2040000008000 :=
  nodePacked 25 2 false
    [(0x4, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 38 12 (.force 35 44 (.fork 3 19 22)))))))),
    (0x8, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.force 22 23 (.force 28 19 (.fork 12 38 44))))))))),
    (0xdd589b3ad976db0, .force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57))))))),
    (0xb220320000001240, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26)))))))),
    (0x80000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 38 12 (.force 35 44 (.fork 3 2 22)))))))),
    (0x4000000050400000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 38 12 (.force 35 44 (.fork 3 2 19)))))))),
    (0x400c00000000, .force 29 17 (.force 61 41 (.force 13 45 (.force 9 5 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))))),
    (0x8004000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 3 2 (.force 22 60 (.force 23 20 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2040020000000 : Winning 30 0x200003 0x2040020000000 :=
  nodePacked 12 2 false
    [(0x4, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0x4000000000008ee0, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.fork 3 2 22)))))),
    (0x2000, .force 3 2 (.force 6 9 (.force 4 8 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))),
    (0xbffdfbffdf9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x400000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 9 57 (.force 53 5 (.fork 3 2 6))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2040080000000 : Winning 30 0x200003 0x2040080000000 :=
  nodePacked 12 2 false
    [(0x400000000040000c, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.fork 15 10 14)))))))),
    (0x110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0xaee0, .force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.force 3 2 (.fork 51 19 25)))))),
    (0xbffdfbff7f9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2080000002000 : Winning 30 0x200003 0x2080000002000 :=
  nodePacked 25 2 false
    [(0x57f593bbddddceec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8000444000001110, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.fork 41 60 61)))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61)))))),
    (0x2800200000000000, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8000000000000, .force 29 17 (.force 41 61 (.force 3 2 (.force 63 42 (.force 12 46 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2080000008000 : Winning 30 0x200003 0x2080000008000 :=
  nodePacked 25 2 false
    [(0x77f5b3bbdddd6eec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8800400420020110, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44))))))),
    (0x8044000001000, .force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 28 19 (.force 16 24 (.force 48 32 (.force 18 33 (.fork 26 30 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2080020000000 : Winning 30 0x200003 0x2080020000000 :=
  nodePacked 15 2 false
    [(0x59dc73dedbde7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xa621842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2080080000000 : Winning 30 0x200003 0x2080080000000 :=
  nodePacked 12 2 false
    [(0x800aeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x800000000000110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xf7fdf7ff77df4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2100000000008 : Winning 30 0x200003 0x2100000000008 :=
  nodePacked 25 2 false
    [(0x7775abbbddddefe4, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x88404420021010, .force 41 61 (.force 42 63 (.force 59 8 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0x8800040000000000, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
