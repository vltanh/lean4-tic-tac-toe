module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_120080 : Winning 30 0x200003 0x120080 :=
  nodePacked 37 2 false
    [(0x7fde7bdf7bcc7b5c, .force 5 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x8020840000000420, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x1000084018000, .force 42 63 (.force 47 32 (.force 41 61 (.force 45 33 (.force 44 46 (.force 35 38 (.fork 43 39 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120100 : Winning 30 0x200003 0x120100 :=
  nodePacked 5 2 false
    [(0xbedc, .force 41 61 (.force 42 63 (.force 37 53 (.force 43 40 (.force 45 33 (.force 47 32 (.force 35 39 (.fork 44 38 46)))))))),
    (0xffffffffffcd4000, .force 3 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120200 : Winning 30 0x200003 0x120200 :=
  nodePacked 26 2 false
    [(0x7bdefbde7bcc7ddc, .force 16 31 (.force 48 32 (.force 63 42 (.force 37 15 (.fork 53 5 58))))),
    (0x8420042000008020, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 41 61 (.fork 22 30 60)))))),
    (0x1000180010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 42 63 (.fork 10 5 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120400 : Winning 30 0x200003 0x120400 :=
  nodePacked 37 2 false
    [(0x7bdefbde7bcc7bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x420000084008020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 42 63 (.fork 32 16 47)))))),
    (0x8001040100010000, .force 5 53 (.force 9 13 (.force 41 61 (.force 3 2 (.force 6 12 (.force 7 4 (.fork 22 52 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120800 : Winning 30 0x200003 0x120800 :=
  nodePacked 5 2 false
    [(0x7bde7bde6ac073dc, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x84218421950d0400, .force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))),
    (0x8000, .force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_121000 : Winning 30 0x200003 0x121000 :=
  nodePacked 26 2 false
    [(0x7bfe7bde7bcc6bdc, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8400842000008420, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 41 61 (.fork 22 30 60)))))),
    (0x1000180010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_122000 : Winning 30 0x200003 0x122000 :=
  nodePacked 37 2 false
    [(0x7fde7bdefbcc5bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x20000000008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8001840104010000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_124000 : Winning 30 0x200003 0x124000 :=
  nodePacked 5 2 false
    [(0xbf5c, .force 41 61 (.force 42 63 (.force 37 53 (.force 43 40 (.force 45 33 (.force 47 32 (.force 35 39 (.fork 44 38 46)))))))),
    (0xffffffffffcd0080, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_128000 : Winning 30 0x200003 0x128000 :=
  nodePacked 37 2 false
    [(0x4250004600d202c, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x4bdad9d99fc05fd0, .force 53 5 (.force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.fork 63 42 58)))))),
    (0x2000220200000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 63 42 (.force 43 23 (.force 38 55 (.force 39 36 (.force 35 47 (.fork 51 19 25))))))))))),
    (0x9000040000000000, .force 5 53 (.force 9 13 (.force 41 61 (.force 45 33 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.fork 25 51 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140400 : Winning 30 0x200003 0x140400 :=
  nodePacked 25 2 false
    [(0xddddfdddddc9d9dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_144000 : Winning 30 0x200003 0x144000 :=
  nodePacked 37 2 false
    [(0xdfdddddfddc99ddc, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220022022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180400 : Winning 30 0x200003 0x180400 :=
  nodePacked 25 2 false
    [(0x77f7fbbbddc5eaec, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x8808044400001110, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_184000 : Winning 30 0x200003 0x184000 :=
  nodePacked 25 2 false
    [(0xddfdfdddddc59ddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400018 : Winning 30 0x200003 0x400018 :=
  nodePacked 5 2 false
    [(0xdddddddddd9dddc4, .force 41 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2202200222022200, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20002000000000, .force 41 61 (.force 9 13 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_20000400018,
     True.intro⟩

public theorem win_200003_400024 : Winning 30 0x200003 0x400024 :=
  nodePacked 17 3 false
    [(0x77f3bbbbdd99eec8, .force 42 63 (.force 51 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x404022041110, .force 33 49 (.force 34 51 (.force 32 35 (.force 41 61 (.force 42 63 (.fork 37 45 47)))))),
    (0xc000400000000, .force 33 49 (.force 25 29 (.force 41 61 (.force 42 63 (.force 43 40 (.force 57 9 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))))),
    (0x800000000000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 63 (.force 32 47 (.fork 48 16 50))))))))),
    (0x8000000000000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_40000420004,
     True.intro⟩

public theorem win_200003_400028 : Winning 30 0x200003 0x400028 :=
  nodePacked 25 2 false
    [(0x67f7b1bbdd1deec4, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8800444000000010, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))),
    (0x1000080000800100, .force 41 61 (.force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12)))))),
    (0x8000420021000, .force 42 63 (.force 41 61 (.force 43 40 (.force 59 8 (.force 11 27 (.force 56 26 (.fork 57 9 58)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1002000008010,
     True.intro⟩

public theorem win_200003_400030 : Winning 30 0x200003 0x400030 :=
  nodePacked 37 2 false
    [(0x100000005000c, .force 41 61 (.force 33 45 (.force 17 49 (.force 42 63 (.force 32 47 (.fork 34 35 51)))))),
    (0xffe59dc7f9a7f00, .force 42 63 (.force 3 2 (.force 41 61 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))),
    (0xd000840080008000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x100000000, .force 41 61 (.force 3 2 (.force 33 45 (.force 17 49 (.force 51 34 (.force 18 48 (.fork 19 16 35))))))),
    (0x200000000, .force 41 61 (.force 3 2 (.force 42 63 (.force 47 32 (.force 43 40 (.force 35 39 (.force 51 19 (.force 34 17 (.fork 38 44 46))))))))),
    (0x2000220000000000, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_3000000020002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000200020002,
     True.intro⟩

public theorem win_200003_400050 : Winning 30 0x200003 0x400050 :=
  nodePacked 37 2 false
    [(0x7f9e7b9e7b9e7b0c, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x8001840184018480, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000000, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45))))))]
    [5, 38, 54] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_3000000020002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b000000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_7000000020000,
     True.intro⟩

public theorem win_200003_400060 : Winning 30 0x200003 0x400060 :=
  nodePacked 37 2 false
    [(0x100000005440c, .force 41 61 (.force 33 45 (.force 17 49 (.force 42 63 (.force 32 47 (.fork 34 35 51)))))),
    (0xfbe599c7f9a3b00, .force 42 63 (.force 3 2 (.force 41 61 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))),
    (0xd000840080008000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x100000000, .force 41 61 (.force 33 45 (.force 17 49 (.force 3 2 (.force 51 34 (.force 19 35 (.fork 18 16 48))))))),
    (0x200000000, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 3 2 (.force 51 19 (.force 34 17 (.fork 38 44 46))))))))),
    (0x2000220000000000, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))]
    [4, 7, 38, 54] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_3000000020002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_3000200000002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b000000000002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_7000000000002,
     True.intro⟩

public theorem win_200003_400090 : Winning 30 0x200003 0x400090 :=
  nodePacked 37 2 false
    [(0x7bde7bdefb9e7b0c, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x8401840104018440, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000000, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000200020002,
     True.intro⟩

public theorem win_200003_4000a0 : Winning 30 0x200003 0x4000a0 :=
  nodePacked 37 2 false
    [(0x100000005000c, .force 41 61 (.force 33 45 (.force 17 49 (.force 42 63 (.force 32 47 (.fork 34 35 51)))))),
    (0xffe59dc7f9a7f00, .force 42 63 (.force 3 2 (.force 41 61 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))),
    (0xd000840080008000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x100000000, .force 41 61 (.force 3 2 (.force 33 45 (.force 17 49 (.force 51 34 (.force 18 48 (.fork 19 16 35))))))),
    (0x200000000, .force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.force 40 43 (.force 60 20 (.force 56 52 (.fork 26 11 15)))))))),
    (0x2000220000000000, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000200020002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_3000200000002,
     True.intro⟩

public theorem win_200003_400104 : Winning 30 0x200003 0x400104 :=
  nodePacked 25 3 false
    [(0x9dfdd9dddd9ddcd8, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 40 43 (.force 60 20 (.force 51 54 (.force 38 12 (.force 46 34 (.force 44 35 (.force 32 36 (.fork 47 37 45))))))))))),
    (0x4000000000000000, .force 42 63 (.force 61 41 (.force 17 29 (.force 49 33 (.force 53 57 (.fork 37 5 13))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8021000000800000,
     True.intro⟩

public theorem win_200003_400110 : Winning 30 0x200003 0x400110 :=
  nodePacked 37 2 false
    [(0xdfdddddddd9ddccc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400120 : Winning 30 0x200003 0x400120 :=
  nodePacked 17 2 false
    [(0x7000b000d000c, .force 51 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xfff0fff0ff90fed0, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x8000400000000, .force 3 2 (.force 33 49 (.force 41 61 (.force 37 45 (.force 42 63 (.force 32 47 (.fork 48 16 18)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400210 : Winning 30 0x200003 0x400210 :=
  nodePacked 37 2 false
    [(0x7fde7bde7b9e79cc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8001840184018400, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400220 : Winning 30 0x200003 0x400220 :=
  nodePacked 51 2 false
    [(0x77f7bbbbdd9deccc, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800404022001110, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25)))))),
    (0x40000000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.fork 3 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400410 : Winning 30 0x200003 0x400410 :=
  nodePacked 37 2 false
    [(0xdfdddddddd9dd9cc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400420 : Winning 30 0x200003 0x400420 :=
  nodePacked 25 2 false
    [(0x77f7bbbbdd9deacc, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8404420021010, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))),
    (0x8800040000000100, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400480 : Winning 30 0x200003 0x400480 :=
  nodePacked 37 2 false
    [(0xdfdddddddd9dd95c, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400500 : Winning 30 0x200003 0x400500 :=
  nodePacked 9 2 false
    [(0xddedfddddd9dd85c, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x100022000020a0, .force 41 61 (.force 25 57 (.force 29 17 (.force 63 42 (.force 12 46 (.fork 3 2 6)))))),
    (0x2202020022020000, .force 5 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400600 : Winning 30 0x200003 0x400600 :=
  nodePacked 25 2 false
    [(0x77f7bbbbdd9de0ec, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8808444400001010, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x20020000, .force 41 61 (.force 42 63 (.force 8 59 (.force 12 4 (.force 40 43 (.force 60 20 (.force 44 28 (.fork 38 35 51))))))))]
    [8, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_81000000800080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_81008000000080,
     True.intro⟩

public theorem win_200003_400810 : Winning 30 0x200003 0x400810 :=
  nodePacked 37 2 false
    [(0x7fde7bde7b9e73cc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8001840184018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400820 : Winning 30 0x200003 0x400820 :=
  nodePacked 51 2 false
    [(0x7f77bbbbdd9de6cc, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080404022001110, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25)))))),
    (0x40000000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.fork 3 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400c00 : Winning 30 0x200003 0x400c00 :=
  nodePacked 9 2 false
    [(0xddedfddddd9dd15c, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x100022200220a0, .force 42 63 (.force 41 61 (.force 25 57 (.force 8 59 (.force 12 4 (.fork 3 2 6)))))),
    (0x2202020002000000, .force 5 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 37 53 (.force 38 55 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 34 35 46)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_401010 : Winning 30 0x200003 0x401010 :=
  nodePacked 37 2 false
    [(0xdfdddddddd9dcdcc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_401020 : Winning 30 0x200003 0x401020 :=
  nodePacked 48 2 false
    [(0x20004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 42 63 (.force 60 52 (.fork 40 20 43))))))),
    (0xbff0fbf0bb98efd0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xc000d40010000, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 33 17 (.fork 3 2 18)))))),
    (0x2000004020000, .force 32 16 (.force 3 2 (.force 41 61 (.force 42 63 (.force 37 47 (.fork 33 18 45)))))),
    (0x4000040000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.fork 3 2 18))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_402004 : Winning 30 0x200003 0x402004 :=
  nodePacked 51 3 false
    [(0x7f77bbbbdd9dcee8, .force 42 63 (.force 34 17 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x400022001110, .force 17 34 (.force 49 33 (.force 61 41 (.force 57 53 (.force 60 54 (.fork 63 42 62)))))),
    (0x80000400020000, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 57 54 (.force 25 9 (.force 8 59 (.fork 12 4 38)))))))),
    (0x4000000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 41 61 (.force 45 37 (.force 42 63 (.force 40 43 (.force 57 9 (.fork 60 20 54))))))))),
    (0x8000000000000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 41 61 (.force 45 37 (.force 57 9 (.force 12 38 (.force 8 4 (.force 42 59 (.force 40 43 (.fork 60 20 54)))))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_2040000400004,
     True.intro⟩

public theorem win_200003_402010 : Winning 30 0x200003 0x402010 :=
  nodePacked 37 2 false
    [(0x7bde7bdf7b9e5bcc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x21000004008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))),
    (0x8400800080010000, .force 5 53 (.force 41 61 (.force 15 10 (.force 3 2 (.force 11 7 (.fork 26 48 56)))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_402020 : Winning 30 0x200003 0x402020 :=
  nodePacked 25 2 false
    [(0x8004000020004, .force 42 63 (.force 59 8 (.force 41 61 (.force 57 9 (.force 43 40 (.force 11 27 (.fork 56 26 58))))))),
    (0x3f77bbbfdd9dcec8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc080440000001110, .force 17 29 (.force 61 41 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x20000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_402400 : Winning 30 0x200003 0x402400 :=
  nodePacked 48 2 false
    [(0x4000040000000004, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0x3bde7bde7b9e5bd8, .force 16 32 (.force 26 31 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x8420802080008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 41 61 (.force 42 63 (.force 37 47 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_404010 : Winning 30 0x200003 0x404010 :=
  nodePacked 37 2 false
    [(0x7fde7bde7b9e3bcc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8001840184018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_404020 : Winning 30 0x200003 0x404020 :=
  nodePacked 51 2 false
    [(0x77f7bbbbdd9daecc, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800404022001110, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 41 61 (.force 3 2 (.force 35 19 (.force 38 44 (.force 4 55 (.fork 12 8 25)))))),
    (0x40000000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.fork 3 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_404080 : Winning 30 0x200003 0x404080 :=
  nodePacked 37 2 false
    [(0x7fde7bde7b9e3b5c, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8001840184018400, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_404100 : Winning 30 0x200003 0x404100 :=
  nodePacked 37 2 false
    [(0xdfdddddddd9d9cdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_404200 : Winning 30 0x200003 0x404200 :=
  nodePacked 37 2 false
    [(0x7fde7bde7b9e39dc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000008020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 42 63 (.fork 32 16 47)))))),
    (0x8001840184010400, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_404800 : Winning 30 0x200003 0x404800 :=
  nodePacked 25 2 false
    [(0xddddfddddd9d95dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_406000 : Winning 30 0x200003 0x406000 :=
  nodePacked 12 2 false
    [(0x7777bbbfdd9d8eec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888000000000110, .force 63 42 (.force 41 61 (.force 29 46 (.force 25 17 (.force 9 57 (.fork 3 2 6)))))),
    (0x404000020000, .force 8 4 (.force 3 2 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x22000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 55 38 (.force 23 39 (.fork 63 42 43))))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.fork 3 2 6)))))),
    (0x8000000000000000, .force 41 61 (.force 3 2 (.force 4 8 (.force 38 55 (.force 51 25 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_408010 : Winning 30 0x200003 0x408010 :=
  nodePacked 51 2 false
    [(0x40010409000d000c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0xbff4fbf0ff907fe0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x2000600020000, .force 3 2 (.force 42 63 (.force 35 19 (.force 41 61 (.force 38 44 (.force 40 43 (.force 60 20 (.force 57 54 (.fork 25 9 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_408020 : Winning 30 0x200003 0x408020 :=
  nodePacked 51 2 false
    [(0x7f773bbb5d9d6ecc, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080c040a2001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25)))))),
    (0x40000000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.fork 3 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_408400 : Winning 30 0x200003 0x408400 :=
  nodePacked 25 2 false
    [(0xddddfddddd9d59dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40c000 : Winning 30 0x200003 0x40c000 :=
  nodePacked 12 2 false
    [(0x77777bbb5d9d2eec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x888000082020110, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 9 5 (.fork 3 2 6)))))),
    (0x840420000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.fork 3 2 6)))))),
    (0x8000004000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_410010 : Winning 30 0x200003 0x410010 :=
  nodePacked 5 2 false
    [(0xddddddddfd9cddcc, .force 41 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25))))),
    (0x202200202022200, .force 3 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.fork 41 56 61)))))),
    (0x20002000000000, .force 2 3 (.force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63))))))),
    (0x20000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))),
    (0x2000000000000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_410020 : Winning 30 0x200003 0x410020 :=
  nodePacked 17 2 false
    [(0x77f7bbbbdd9ceecc, .force 25 29 (.force 42 63 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x800000022001110, .force 2 3 (.force 33 49 (.force 34 51 (.force 35 32 (.force 41 61 (.force 38 44 (.fork 42 46 63))))))),
    (0x8400400000000, .force 3 2 (.force 25 29 (.force 41 61 (.force 9 57 (.force 42 63 (.force 12 6 (.fork 8 4 59))))))),
    (0x4000000000, .force 3 2 (.force 25 29 (.force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.fork 12 4 6))))))),
    (0x40000000000, .force 33 49 (.force 51 34 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.fork 3 2 19))))))),
    (0x8000000000000000, .force 25 29 (.force 49 33 (.force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_410040 : Winning 30 0x200003 0x410040 :=
  nodePacked 38 2 false
    [(0x7777bbbbfd9ceeac, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x888000002020110, .force 41 61 (.force 35 44 (.force 42 63 (.force 34 46 (.force 32 33 (.force 47 37 (.fork 43 39 40))))))),
    (0x8000000000001000, .force 4 55 (.force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 33 49 (.force 37 45 (.force 39 36 (.force 15 27 (.fork 5 10 53))))))))))),
    (0x440400000000, .force 41 61 (.force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.fork 9 5 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_410080 : Winning 30 0x200003 0x410080 :=
  nodePacked 37 2 false
    [(0xddddddddfd9cdd5c, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000002220, .force 41 61 (.force 45 33 (.force 42 63 (.force 47 32 (.force 44 46 (.force 43 40 (.fork 35 38 39))))))),
    (0x2202220202020000, .force 3 2 (.force 5 53 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_410100 : Winning 30 0x200003 0x410100 :=
  nodePacked 25 2 false
    [(0x7777bbbbdd9ceeec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8888444400001010, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 9 57 (.force 12 6 (.force 38 51 (.fork 44 28 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_410200 : Winning 30 0x200003 0x410200 :=
  nodePacked 25 2 false
    [(0xdddddddddd9cdddc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2222222200002020, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 41 61 (.force 3 2 (.force 42 63 (.force 59 8 (.force 43 40 (.force 11 27 (.force 15 7 (.force 10 5 (.fork 26 56 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_410400 : Winning 30 0x200003 0x410400 :=
  nodePacked 25 2 false
    [(0xddddfddddd9cd9dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_410800 : Winning 30 0x200003 0x410800 :=
  nodePacked 25 2 false
    [(0xddfddddddd9cd5dc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_411000 : Winning 30 0x200003 0x411000 :=
  nodePacked 37 2 false
    [(0xdddddddddd90cddc, .force 5 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x222000000040020, .force 42 63 (.force 32 47 (.force 41 61 (.force 40 43 (.force 44 36 (.force 33 45 (.fork 35 34 38))))))),
    (0x220a2200, .force 5 53 (.force 15 10 (.force 48 26 (.force 41 61 (.force 3 2 (.fork 33 18 45)))))),
    (0x20200000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.force 27 39 (.fork 26 24 48)))))))),
    (0x2000200000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_412000 : Winning 30 0x200003 0x412000 :=
  nodePacked 51 2 false
    [(0x7f77bbbbdd90ceec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080000000000110, .force 3 2 (.force 17 34 (.force 35 19 (.force 41 61 (.force 38 44 (.fork 25 12 29)))))),
    (0x400400061000, .force 41 61 (.force 63 42 (.force 55 59 (.force 38 4 (.force 35 44 (.fork 3 2 19)))))),
    (0x22080000, .force 2 3 (.force 17 34 (.force 49 33 (.force 48 50 (.force 63 42 (.force 53 58 (.fork 61 41 57))))))),
    (0x4000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x40000000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 38 12 (.force 4 55 (.force 41 61 (.force 45 37 (.force 35 44 (.fork 3 2 19)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_414000 : Winning 30 0x200003 0x414000 :=
  nodePacked 25 2 false
    [(0x7777fbbbdd9caeec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8888044400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420020 : Winning 30 0x200003 0x420020 :=
  nodePacked 26 2 false
    [(0x100218001800c, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58))))))),
    (0x9efef9de7b9c7750, .force 41 61 (.force 11 56 (.force 16 31 (.force 48 32 (.force 3 2 (.fork 15 7 37)))))),
    (0x4100040000000880, .force 16 31 (.force 48 32 (.force 37 15 (.force 41 61 (.force 33 45 (.fork 3 2 18)))))),
    (0x2000000000000000, .force 2 3 (.force 16 31 (.force 48 32 (.force 15 37 (.force 42 63 (.force 10 58 (.force 14 6 (.force 12 13 (.force 4 8 (.fork 38 50 55))))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000000011002,
     True.intro⟩

public theorem win_200003_420040 : Winning 30 0x200003 0x420040 :=
  nodePacked 37 2 false
    [(0x7b9e7b9e7b907b9c, .force 42 63 (.force 5 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x8420000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8000000c0400, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x80008000, .force 3 2 (.force 41 61 (.force 42 63 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))),
    (0x1000104010000, .force 5 53 (.force 13 9 (.force 61 41 (.force 29 45 (.force 63 42 (.force 12 46 (.fork 15 10 14))))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b000000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_7000000000010,
     True.intro⟩

end TicTacToe.Qubic
