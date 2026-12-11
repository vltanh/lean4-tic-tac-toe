module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_4000020000002000 : Winning 30 0x200003 0x4000020000002000 :=
  nodePacked 37 2 false
    [(0xbde79defbde5bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x420000004000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xb001800100010000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [15, 42] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_400020000008200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8400000000008200,
     True.intro⟩

public theorem win_200003_4000020000008000 : Winning 30 0x200003 0x4000020000008000 :=
  nodePacked 25 2 false
    [(0x3777b9bbdddd0fec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880440000007010, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.force 26 58 (.force 31 16 (.force 27 24 (.force 19 23 (.fork 51 35 38))))))))))),
    (0x8004000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.force 19 18 (.force 3 2 (.force 22 28 (.fork 23 20 43)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020000100000 : Winning 30 0x200003 0x4000020000100000 :=
  nodePacked 12 2 false
    [(0x3777b9bfddcdeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 42 63 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x8888404022020000, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 6 7 (.fork 3 2 9)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020000800000 : Winning 30 0x200003 0x4000020000800000 :=
  nodePacked 25 2 false
    [(0x3777b9bbdd5defec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020001000000 : Winning 30 0x200003 0x4000020001000000 :=
  nodePacked 48 2 false
    [(0x3bde79de7ade7fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420802084008020, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 3 2 (.force 42 63 (.force 33 18 (.force 17 49 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 18 19 (.fork 3 2 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020002000000 : Winning 30 0x200003 0x4000020002000000 :=
  nodePacked 37 2 false
    [(0x39de79df79de79dc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000004000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 42 63 (.force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.force 51 17 (.force 35 19 (.fork 32 33 47))))))))))),
    (0x8401840080010000, .force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_40000000000b000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_40000000000d000,
     True.intro⟩

public theorem win_200003_4000020008000000 : Winning 30 0x200003 0x4000020008000000 :=
  nodePacked 12 2 false
    [(0x40ae6c, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 3 2 (.force 42 63 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xbffff9fff79f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0x40000004000, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 6 7 (.fork 3 2 9)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020020000000 : Winning 30 0x200003 0x4000020020000000 :=
  nodePacked 37 2 false
    [(0x3bde79df5bde7bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x1000000008000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))))))),
    (0x8400840084010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020080000000 : Winning 30 0x200003 0x4000020080000000 :=
  nodePacked 25 2 false
    [(0x3777b9bb0dddefec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x470020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000030000000000 : Winning 30 0x200003 0x4000030000000000 :=
  nodePacked 25 2 false
    [(0x800000000000c, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))))),
    (0xbff4f0f0dd98fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x3080f20470000, .force 42 63 (.force 3 2 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8400000080008000,
     True.intro⟩

public theorem win_200003_4000040000000080 : Winning 30 0x200003 0x4000040000000080 :=
  nodePacked 37 2 false
    [(0x9fddd0dfdd9ddd58, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x90022022200, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.fork 3 2 22)))))),
    (0x400000, .force 2 3 (.force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))),
    (0x220000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38))))))),
    (0x2000000000000, .force 5 53 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))))),
    (0x20000000000000, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 26 48 (.force 56 11 (.force 40 24 (.force 60 20 (.fork 3 2 22))))))))))))),
    (0x2000000000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26)))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420000200000000,
     True.intro⟩

public theorem win_200003_4000040000000100 : Winning 30 0x200003 0x4000040000000100 :=
  nodePacked 25 2 false
    [(0x9dddd9dddd9dded8, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2220222000002020, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x400000, .force 2 3 (.force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33)))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19))))))))),
    (0x2000200000000, .force 17 29 (.force 41 61 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19))))))]
    [2, 17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8420000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8400000000800002,
     True.intro⟩

public theorem win_200003_4000040000000200 : Winning 30 0x200003 0x4000040000000200 :=
  nodePacked 17 2 false
    [(0x9dddd9dddd9dddd8, .force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2220222022002020, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x400000, .force 2 3 (.force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))),
    (0x2000200000000, .force 51 34 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.fork 3 2 19))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_4000040200000004,
     True.intro⟩

public theorem win_200003_4000040000000800 : Winning 30 0x200003 0x4000040000000800 :=
  nodePacked 17 2 false
    [(0x9dddd9dddd9dd7d8, .force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2220222022002020, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x400000, .force 2 3 (.force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))),
    (0x2000200000000, .force 51 34 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.fork 3 2 19))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_4000040800000004,
     True.intro⟩

public theorem win_200003_4000040000001000 : Winning 30 0x200003 0x4000040000001000 :=
  nodePacked 37 2 false
    [(0xfddd9dddd9dcdd8, .force 41 61 (.force 33 45 (.force 5 53 (.force 49 17 (.fork 13 9 25))))),
    (0x20, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x22022200, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.fork 3 2 22)))))),
    (0x400000, .force 2 3 (.force 5 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x20200000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.force 27 39 (.fork 26 24 48)))))))),
    (0xb000200000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x2000000000000, .force 5 53 (.force 9 13 (.force 41 61 (.force 57 25 (.force 45 33 (.force 15 10 (.force 60 30 (.fork 3 2 22)))))))),
    (0x20000000000000, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.force 5 9 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420000002000000,
     True.intro⟩

public theorem win_200003_4000040000002000 : Winning 30 0x200003 0x4000040000002000 :=
  nodePacked 22 2 false
    [(0x4, .force 20 23 (.force 60 40 (.fork 41 3 61))),
    (0x8ffff9ffff9fdff0, .force 3 2 (.fork 41 60 61)),
    (0x2000000000000000, .force 20 23 (.force 3 2 (.fork 60 40 41)))]
    [3, 41, 60] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_221001_8000400002040000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_221001_8008400000040000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_221001_8000404000040000,
     True.intro⟩

public theorem win_200003_4000040000008000 : Winning 30 0x200003 0x4000040000008000 :=
  nodePacked 17 2 false
    [(0xd008d080d0008, .force 49 33 (.force 25 29 (.force 41 61 (.force 9 57 (.fork 13 5 37))))),
    (0xbff0fb70f7907ff0, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x400000, .force 2 3 (.force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))),
    (0x2000200000000, .force 51 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.fork 3 2 22))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_4008040000000004,
     True.intro⟩

public theorem win_200003_4000040000100000 : Winning 30 0x200003 0x4000040000100000 :=
  nodePacked 5 2 false
    [(0x9dddd9dfdd8dddd8, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2200, .force 15 10 (.force 37 53 (.force 26 48 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))),
    (0x2222222022020000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))),
    (0x400000, .force 2 3 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_4000040000100004,
     True.intro⟩

public theorem win_200003_4000040000800000 : Winning 30 0x200003 0x4000040000800000 :=
  nodePacked 5 2 false
    [(0x9dddd9dfdd1dddd8, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2200, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.fork 3 2 22)))))),
    (0x2222222022020000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))),
    (0x400000, .force 2 3 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_4000040000800004,
     True.intro⟩

public theorem win_200003_4000040001000000 : Winning 30 0x200003 0x4000040001000000 :=
  nodePacked 25 2 false
    [(0x9dddd9dddc9ddfd8, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2220222000002020, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))),
    (0x400000, .force 2 3 (.force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33)))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19))))))))),
    (0x2000200000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.fork 3 2 22))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8420000000080000,
     True.intro⟩

public theorem win_200003_4000040002000000 : Winning 30 0x200003 0x4000040002000000 :=
  nodePacked 37 2 false
    [(0x8, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x3ad0, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.fork 3 2 22)))))),
    (0xc420, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0xb7dffbdffd9f0000, .force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))),
    (0x400000, .force 2 3 (.force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 50 18 (.force 35 32 (.force 38 44 (.force 26 14 (.force 15 48 (.fork 5 10 53)))))))))))]
    [2, 8, 53, 59] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420000000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8400000020001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8400000000001004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8400400000001000,
     True.intro⟩

public theorem win_200003_4000040008000000 : Winning 30 0x200003 0x4000040008000000 :=
  nodePacked 25 2 false
    [(0x9dddd9ddd59ddfd8, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2220222000002020, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))),
    (0x400000, .force 2 3 (.force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33)))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19))))))))),
    (0x2000200000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.fork 3 2 22))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8420000800000000,
     True.intro⟩

public theorem win_200003_4000040020000000 : Winning 30 0x200003 0x4000040020000000 :=
  nodePacked 5 2 false
    [(0x2000200000000008, .force 13 9 (.force 15 10 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50))))))),
    (0x40cd90, .force 2 3 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))),
    (0x3240, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.fork 3 2 22)))))),
    (0x9fffdbffdf9f0000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_4000040020000004,
     True.intro⟩

public theorem win_200003_4000040080000000 : Winning 30 0x200003 0x4000040080000000 :=
  nodePacked 37 2 false
    [(0x9dddd9df5d9dddd8, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x2200, .force 5 53 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))),
    (0x2202220022020000, .force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))),
    (0x400000, .force 2 3 (.force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53)))))),
    (0x20000000000000, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.force 5 9 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420010000000000,
     True.intro⟩

public theorem win_200003_4000050000000000 : Winning 30 0x200003 0x4000050000000000 :=
  nodePacked 25 2 false
    [(0x9dddd0dddd9ddfd8, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2220202000002020, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x80000020000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))),
    (0x400000, .force 2 3 (.force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19))))))))),
    (0x2000200000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.fork 3 2 22))))))]
    [2, 41] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8420000080000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8400000080008000,
     True.intro⟩

public theorem win_200003_4000080000000004 : Winning 30 0x200003 0x4000080000000004 :=
  nodePacked 25 3 false
    [(0x9dfdd1dddd9dddd8, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 42 59 63)))))),
    (0x400000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 53 57 (.fork 37 5 13)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8420800000000000,
     True.intro⟩

public theorem win_200003_4000080000000008 : Winning 30 0x200003 0x4000080000000008 :=
  nodePacked 5 2 false
    [(0x3bde73defb5e7bd4, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x401840104018400, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x800000, .force 63 42 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x20002000000000, .force 9 13 (.force 41 61 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400842000000000,
     True.intro⟩

public theorem win_200003_4000080000000040 : Winning 30 0x200003 0x4000080000000040 :=
  nodePacked 37 2 false
    [(0x9dddd5ddfdddcd94, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x2202220202023208, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080000000080 : Winning 30 0x200003 0x4000080000000080 :=
  nodePacked 37 2 false
    [(0x3bde73df7bde7b5c, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8401840084018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080000000100 : Winning 30 0x200003 0x4000080000000100 :=
  nodePacked 37 2 false
    [(0x9dddd5dfddddd0dc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000000e20, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2202220022022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080000000200 : Winning 30 0x200003 0x4000080000000200 :=
  nodePacked 25 2 false
    [(0x9dddd5dddddddddc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2222222200002020, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080000000400 : Winning 30 0x200003 0x4000080000000400 :=
  nodePacked 25 2 false
    [(0x9dfdd5ddddddd9dc, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 60 22 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080000000800 : Winning 30 0x200003 0x4000080000000800 :=
  nodePacked 25 2 false
    [(0x3777b3bbd5dde7ec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8088444400001010, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400808800000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400888000000000,
     True.intro⟩

public theorem win_200003_4000080000001000 : Winning 30 0x200003 0x4000080000001000 :=
  nodePacked 37 2 false
    [(0x3bde73defbde6bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080000002000 : Winning 30 0x200003 0x4000080000002000 :=
  nodePacked 12 2 false
    [(0x3777b3bfddddceec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80004000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8808400022020000, .force 3 2 (.force 6 9 (.force 4 8 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.fork 3 2 6))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080000008000 : Winning 30 0x200003 0x4000080000008000 :=
  nodePacked 25 2 false
    [(0x37f7b3bbdddd6eec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080000100000 : Winning 30 0x200003 0x4000080000100000 :=
  nodePacked 25 2 false
    [(0x9dfdd5ddddcddddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080000400000 : Winning 30 0x200003 0x4000080000400000 :=
  nodePacked 25 2 false
    [(0x777f3bbd51de6e4, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0xb000000000000008, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.fork 51 34 38))))))),
    (0x888044408001910, .force 2 3 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))),
    (0x20820000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080000800000 : Winning 30 0x200003 0x4000080000800000 :=
  nodePacked 15 2 false
    [(0x40000400004, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x7ad8, .force 63 42 (.force 5 10 (.force 37 53 (.force 26 48 (.fork 31 16 47))))),
    (0x420, .force 63 42 (.force 31 47 (.force 26 16 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))),
    (0xbffff3ffff1f0100, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080001000000 : Winning 30 0x200003 0x4000080001000000 :=
  nodePacked 25 2 false
    [(0x37f7b3bbdcddeeec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080002000000 : Winning 30 0x200003 0x4000080002000000 :=
  nodePacked 48 2 false
    [(0x3bde73de79de7fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420002084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58)))))),
    (0x40000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.fork 3 2 18))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080004000000 : Winning 30 0x200003 0x4000080004000000 :=
  nodePacked 25 2 false
    [(0x9dddd5ddd9dddfdc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2222222200002020, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080008000000 : Winning 30 0x200003 0x4000080008000000 :=
  nodePacked 11 2 false
    [(0xafe71de735673dc, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))))),
    (0x2000008420, .force 3 2 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 60))))))),
    (0x501800184890000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x3000020000000000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))),
    (0x40000000000, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 37 15 (.force 33 45 (.fork 3 2 18))))))),
    (0x8000000000000000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080020000000 : Winning 30 0x200003 0x4000080020000000 :=
  nodePacked 37 2 false
    [(0x3bde73dedbde7bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080080000000 : Winning 30 0x200003 0x4000080080000000 :=
  nodePacked 37 2 false
    [(0x3bde73de7bde7bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000090000000000 : Winning 30 0x200003 0x4000090000000000 :=
  nodePacked 25 2 false
    [(0xdddf4dddddddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x222022200002220, .force 42 63 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 8 4 (.fork 42 59 63)))))),
    (0xb000000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000a0000000000 : Winning 30 0x200003 0x40000a0000000000 :=
  nodePacked 25 2 false
    [(0x800000000000c, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))))),
    (0xbff4f0f1dd90fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x3010e204f0000, .force 42 63 (.force 3 2 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8400800000008000,
     True.intro⟩

public theorem win_200003_40000c0000000000 : Winning 30 0x200003 0x40000c0000000000 :=
  nodePacked 25 2 false
    [(0x9dddd0dddd9ddfd8, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2220202000002020, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x10000020000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))),
    (0x400000, .force 2 3 (.force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37)))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19))))))))),
    (0x2000200000000, .force 17 29 (.force 41 61 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19))))))]
    [2, 41] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8420800000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8400800000008000,
     True.intro⟩

public theorem win_200003_4000100000000004 : Winning 30 0x200003 0x4000100000000004 :=
  nodePacked 37 3 false
    [(0x9dddc9ddfd9dddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 42 47 63)))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x20000000000000, .force 61 41 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 5 10 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420000008000000,
     True.intro⟩

public theorem win_200003_4000100000000008 : Winning 30 0x200003 0x4000100000000008 :=
  nodePacked 25 2 false
    [(0x8888444400401014, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x3777abbbdd9defe0, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000100000100000 : Winning 30 0x200003 0x4000100000100000 :=
  nodePacked 25 2 false
    [(0x9dfdcdddddcddddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000100000400000 : Winning 30 0x200003 0x4000100000400000 :=
  nodePacked 25 2 false
    [(0x7f7abbbdd9deeec, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8808444400001110, .force 2 3 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61)))))),
    (0x3000000000000000, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000120000000000 : Winning 30 0x200003 0x4000120000000000 :=
  nodePacked 37 2 false
    [(0x3bde69977bde7bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12)))))))),
    (0x8401840084010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38)))))))]
    [35, 38] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_400008008008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_408000008008000,
     True.intro⟩

public theorem win_200003_4000140000000000 : Winning 30 0x200003 0x4000140000000000 :=
  nodePacked 37 2 false
    [(0x9dddc9dfdd9dddd8, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x2200, .force 5 53 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))),
    (0x2202220022020000, .force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))),
    (0x400000, .force 2 3 (.force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))),
    (0x20000000000000, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.force 5 9 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420000008000000,
     True.intro⟩

public theorem win_200003_4000180000000000 : Winning 30 0x200003 0x4000180000000000 :=
  nodePacked 37 2 false
    [(0x9dddc5ddfddddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000200000000004 : Winning 30 0x200003 0x4000200000000004 :=
  nodePacked 37 3 false
    [(0x9dddd9dddd9ddfd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x2202020222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000, .force 42 63 (.force 5 53 (.force 15 10 (.force 48 26 (.fork 32 16 47))))),
    (0x20000000000000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 5 10 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50)))))))))]
    [5, 42] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_420000000000802,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420000000000800,
     True.intro⟩

public theorem win_200003_4000200000000008 : Winning 30 0x200003 0x4000200000000008 :=
  nodePacked 25 2 false
    [(0x17f79bbbddddcee4, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2000000000002000, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400002000004002,
     True.intro⟩

public theorem win_200003_4000200000002000 : Winning 30 0x200003 0x4000200000002000 :=
  nodePacked 25 2 false
    [(0x777dbbbddddceec, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x88004000001110, .force 41 61 (.force 29 17 (.force 3 2 (.force 60 22 (.force 42 63 (.fork 40 20 43)))))),
    (0x20020000, .force 61 41 (.force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 24 27 36))))))))))),
    (0x3800000400000000, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8000040000000000, .force 17 29 (.force 61 41 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000200000100000 : Winning 30 0x200003 0x4000200000100000 :=
  nodePacked 25 2 false
    [(0x9dddddddddcddfdc, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000200000400000 : Winning 30 0x200003 0x4000200000400000 :=
  nodePacked 37 2 false
    [(0x20202022202200c, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x8dddd9dddd9ddfd0, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x1020000000000020, .force 61 41 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x2000040000000000, .force 2 3 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000200020000000 : Winning 30 0x200003 0x4000200020000000 :=
  nodePacked 5 2 false
    [(0x1bde5bdedbde5bdc, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 3 2 (.force 13 9 (.force 41 61 (.force 60 22 (.force 42 63 (.fork 40 20 43)))))),
    (0x2000, .force 61 41 (.force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0xa000040000000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.force 15 10 (.fork 48 26 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000220000000000 : Winning 30 0x200003 0x4000220000000000 :=
  nodePacked 37 2 false
    [(0x3bde59df7bde7bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x8401840084010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000240000000000 : Winning 30 0x200003 0x4000240000000000 :=
  nodePacked 37 2 false
    [(0x9dddd0dddd9ddfd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x2000, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))),
    (0x2020b0202020000, .force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))),
    (0x2000000020400000, .force 2 3 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))))]
    [2, 5, 53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420000000000800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8400000000000802,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8400000000000804,
     True.intro⟩

public theorem win_200003_4000280000000000 : Winning 30 0x200003 0x4000280000000000 :=
  nodePacked 12 2 false
    [(0x377793bfddddeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x800000000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8088404022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.fork 3 2 6))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
