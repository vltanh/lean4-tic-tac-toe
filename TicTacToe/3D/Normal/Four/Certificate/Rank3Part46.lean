module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_40000004800 : Winning 30 0x200003 0x40000004800 :=
  nodePacked 25 2 false
    [(0xddddf9dddddd95dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2220022000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000006000 : Winning 30 0x200003 0x40000006000 :=
  nodePacked 12 2 false
    [(0x8248000000000244, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x80000000000110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0xd37d9bfdf9f8ca0, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.fork 4 8 55)))))),
    (0x4000000000400000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.fork 3 2 6)))))),
    (0x3000220020000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 11 15 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))),
    (0x4000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 41 61 (.force 22 60 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000008010 : Winning 30 0x200003 0x40000008010 :=
  nodePacked 25 2 false
    [(0xddfdd9dddddd5dcc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000008400 : Winning 30 0x200003 0x40000008400 :=
  nodePacked 29 2 false
    [(0xcbddd0df99dd59dc, .force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x30202b2040002220, .force 3 2 (.force 17 25 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x2000002020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 63 43 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55)))))))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200025_8088004000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200025_8880004000000000,
     True.intro⟩

public theorem win_200003_4000000c000 : Winning 30 0x200003 0x4000000c000 :=
  nodePacked 12 2 false
    [(0x40000c, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37)))))))),
    (0x80000000000110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0xc77fe9b7ed9f2ee0, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.fork 3 2 22)))))),
    (0x800100812000000, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.fork 4 8 55)))))),
    (0x4000000000, .force 8 4 (.force 3 2 (.force 41 61 (.force 9 6 (.force 10 11 (.force 25 57 (.force 17 29 (.force 49 33 (.fork 13 5 37))))))))),
    (0x3000020000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000010010 : Winning 30 0x200003 0x40000010010 :=
  nodePacked 25 2 false
    [(0xddfdd9dddddcddcc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202220022020, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57))))))),
    (0x200020000000200, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x2000000000000000, .force 3 2 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000010020 : Winning 30 0x200003 0x40000010020 :=
  nodePacked 17 2 false
    [(0xcdb798bbdd0cddd4, .force 51 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x20000400008, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 38 12 (.force 4 55 (.force 39 36 (.fork 15 26 27))))))))),
    (0x1240210020902200, .force 3 2 (.force 51 34 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))),
    (0x8004002000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 41 61 (.force 22 60 (.force 20 23 (.force 37 45 (.force 7 52 (.fork 15 11 26))))))))),
    (0x400400000000, .force 3 2 (.force 25 29 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))),
    (0x2000000000000000, .force 3 2 (.force 51 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000010040 : Winning 30 0x200003 0x40000010040 :=
  nodePacked 37 2 false
    [(0xdfddd9ddddd0dd9c, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x220000220a2220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x220200040000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38))))))),
    (0x2000000000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000010080 : Winning 30 0x200003 0x40000010080 :=
  nodePacked 5 2 false
    [(0xddddd9ddfddcdd5c, .force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x2200, .force 3 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x2222222202020000, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000010100 : Winning 30 0x200003 0x40000010100 :=
  nodePacked 25 2 false
    [(0xddddf9dddddcdcdc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x22002220022020, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57))))))),
    (0x2200020000000200, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 38 12 (.force 55 4 (.force 63 59 (.fork 23 20 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000010200 : Winning 30 0x200003 0x40000010200 :=
  nodePacked 25 2 false
    [(0xddddd9dddddcdddc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2222202000002020, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x220020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 19 28 (.force 51 35 (.force 12 38 (.force 4 8 (.force 52 36 (.force 37 7 (.force 13 49 (.force 15 14 (.fork 5 10 53))))))))))))),
    (0x20000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 37 13 (.force 5 53 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000010400 : Winning 30 0x200003 0x40000010400 :=
  nodePacked 5 2 false
    [(0xd9ddd9ddf9dcd0dc, .force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x222002202020900, .force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))),
    (0x200000002200, .force 3 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))),
    (0x20000000000, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))))),
    (0x2000000000000000, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 41)))))))))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_40004010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_400040000010400,
     True.intro⟩

public theorem win_200003_40000010800 : Winning 30 0x200003 0x40000010800 :=
  nodePacked 25 2 false
    [(0xddddd9dddddcd7dc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x202220022020, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x20000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x2222000000000000, .force 3 2 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000011000 : Winning 30 0x200003 0x40000011000 :=
  nodePacked 37 2 false
    [(0xddddf0dddddccddc, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29))))),
    (0x222090022022220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000020200000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000012000 : Winning 30 0x200003 0x40000012000 :=
  nodePacked 37 2 false
    [(0x401000000040008c, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 25 29 (.force 51 34 (.force 38 12 (.force 4 55 (.force 39 36 (.force 15 27 (.fork 48 26 50))))))))))),
    (0xaeed9dddb9a5370, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x400000004008c00, .force 53 5 (.force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 7 (.force 4 36 (.fork 55 38 54)))))))),
    (0xb101220220040000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000014000 : Winning 30 0x200003 0x40000014000 :=
  nodePacked 5 2 false
    [(0xddddd9ddfddc9ddc, .force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x2200, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.fork 3 2 22)))))),
    (0x2222222202020000, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000020020 : Winning 30 0x200003 0x40000020020 :=
  nodePacked 26 2 false
    [(0x8004, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0x9efe79de7b9c7750, .force 41 61 (.force 16 31 (.force 3 2 (.force 11 56 (.force 48 32 (.fork 15 7 37)))))),
    (0x4100000000400880, .force 16 31 (.force 48 32 (.force 37 15 (.force 41 61 (.force 33 45 (.fork 3 2 18)))))),
    (0x800180010000, .force 3 2 (.force 41 61 (.force 22 60 (.force 18 30 (.force 11 56 (.force 48 33 (.fork 15 7 37))))))),
    (0x1002000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))))),
    (0x20000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 37 15 (.force 52 7 (.fork 60 40 56))))))))),
    (0x2000000000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 37 15 (.force 52 7 (.fork 60 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000020040 : Winning 30 0x200003 0x40000020040 :=
  nodePacked 26 2 false
    [(0x4, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0xceee79de7b9cf7b0, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.fork 3 2 22)))))),
    (0x2110000000000800, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))),
    (0x800180010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 37 48 (.fork 5 10 53)))))),
    (0x1000020000400000, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 24 27 (.force 20 28 (.force 12 36 (.force 4 8 (.fork 38 51 55))))))))))),
    (0x1002000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000020080 : Winning 30 0x200003 0x40000020080 :=
  nodePacked 37 2 false
    [(0x4000000000002004, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))),
    (0x20000000001f70, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0xbfdffbdfff9d4000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))),
    (0x8000, .force 5 53 (.force 9 13 (.force 41 61 (.force 45 33 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.fork 25 51 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000020100 : Winning 30 0x200003 0x40000020100 :=
  nodePacked 48 2 false
    [(0x200200048004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0x7fed9fc39987ef0, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.fork 16 31 32)))))),
    (0x10000, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 33 (.force 26 30 (.force 15 37 (.fork 11 7 56))))))),
    (0x4000000000400000, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.fork 3 2 18)))))),
    (0x4000000, .force 16 32 (.force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 5 53 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))))),
    (0x90000001c0000000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 5 53 (.fork 15 10 26)))))),
    (0x2000020000000000, .force 16 32 (.force 3 2 (.force 18 33 (.force 26 31 (.force 37 15 (.force 53 5 (.force 22 30 (.force 23 20 (.fork 63 43 58)))))))))]
    [25, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_42100000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_840100000020,
     True.intro⟩

public theorem win_200003_40000020200 : Winning 30 0x200003 0x40000020200 :=
  nodePacked 15 2 false
    [(0x4101000180010084, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x9efef9de7b9c7570, .force 41 61 (.force 3 2 (.force 11 7 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x2000020000400800, .force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37))))))))),
    (0x2004000000, .force 3 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000020400 : Winning 30 0x200003 0x40000020400 :=
  nodePacked 26 2 false
    [(0x400002000040404c, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 24 27 (.force 20 28 (.force 12 36 (.force 8 4 (.fork 40 56 60))))))))))),
    (0x9efef9de7b9c3330, .force 41 61 (.force 16 31 (.force 3 2 (.force 11 56 (.force 15 7 (.fork 48 32 37)))))),
    (0x2100000000008880, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))),
    (0x180010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x1002000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000020800 : Winning 30 0x200003 0x40000020800 :=
  nodePacked 15 2 false
    [(0xc9ddd8ddbb0d70d4, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 61 41 (.force 63 47 (.force 60 62 (.force 45 30 (.fork 13 9 29))))))))),
    (0x420, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37))))))))),
    (0x202212240100100, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))))),
    (0x3420020000c00200, .force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37))))))))),
    (0x4000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.force 39 51 (.force 7 55 (.force 37 52 (.fork 5 10 53)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000021000 : Winning 30 0x200003 0x40000021000 :=
  nodePacked 5 2 false
    [(0x1000000000004, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 61 41 (.force 63 47 (.force 60 62 (.force 45 30 (.fork 13 9 29))))))))),
    (0x48ccf9cffadd6350, .force 15 10 (.force 37 53 (.force 26 48 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))),
    (0x9510001001000c80, .force 3 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))),
    (0x4008000, .force 3 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))),
    (0x20002000000000, .force 3 2 (.force 9 13 (.force 15 10 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))),
    (0x2202020000000000, .force 3 2 (.force 9 13 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000022000 : Winning 30 0x200003 0x40000022000 :=
  nodePacked 37 2 false
    [(0x4, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 26 48 (.force 11 56 (.fork 3 7 22)))))))),
    (0x8, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x98dcd9dfdb9d1310, .force 3 2 (.force 5 53 (.force 41 61 (.force 15 10 (.force 11 7 (.fork 26 48 56)))))),
    (0x222000000004060, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x80, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 26 48 (.force 11 56 (.fork 3 2 22)))))))),
    (0x501000004008c00, .force 53 5 (.force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 7 (.force 4 36 (.fork 55 38 54)))))))),
    (0x4000000020400000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))),
    (0x20000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))),
    (0x2000200000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000024000 : Winning 30 0x200003 0x40000024000 :=
  nodePacked 26 2 false
    [(0x100002000040000c, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 24 27 (.force 20 28 (.force 12 36 (.force 4 8 (.fork 38 51 55))))))))))),
    (0xceee79de7b9cb7f0, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.fork 3 2 22)))))),
    (0x2110000000000800, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))),
    (0x800180010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 37 48 (.fork 5 10 53)))))),
    (0x1002000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000028000 : Winning 30 0x200003 0x40000028000 :=
  nodePacked 12 2 false
    [(0x400004, .force 41 61 (.force 4 8 (.force 38 55 (.force 25 51 (.force 9 57 (.force 5 13 (.fork 6 3 7))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x80000000000110, .force 41 61 (.force 3 2 (.force 22 60 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0xc77fe9b7ed9d6ee0, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.fork 3 2 22)))))),
    (0x800100812000000, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.fork 4 8 55)))))),
    (0x4000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 41 61 (.force 22 60 (.force 20 23 (.fork 52 36 37)))))))),
    (0x3000020000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000040400 : Winning 30 0x200003 0x40000040400 :=
  nodePacked 26 2 false
    [(0x11000000040080c, .force 41 61 (.force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))))),
    (0xceee79de7b9af0f0, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.fork 3 2 22)))))),
    (0x800180010300, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x2000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 11 56 (.force 15 7 (.fork 63 43 47)))))))),
    (0x20000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 24 27 (.force 12 36 (.fork 51 34 38))))))))))),
    (0x1000000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 31 16 (.force 63 43 (.force 15 47 (.fork 11 7 56)))))))),
    (0x3000000000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000044000 : Winning 30 0x200003 0x40000044000 :=
  nodePacked 37 2 false
    [(0xddddd9ddfdd99ddc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000002220, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 7 52 (.force 15 11 (.force 63 43 (.force 31 47 (.fork 26 16 48))))))))),
    (0x2202220202020000, .force 5 53 (.force 3 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000080400 : Winning 30 0x200003 0x40000080400 :=
  nodePacked 26 2 false
    [(0x100000000000000c, .force 41 61 (.force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))))),
    (0xffed9fc3b923bb0, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 30 (.force 48 33 (.fork 16 31 32)))))),
    (0xc00020024004c040, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.fork 3 2 22)))))),
    (0x180010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x400000, .force 16 31 (.force 48 32 (.force 37 15 (.force 41 61 (.force 33 45 (.fork 3 2 18)))))),
    (0x2000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 23 20 (.force 37 15 (.force 53 5 (.fork 63 43 58))))))))),
    (0x1000000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 31 16 (.force 63 43 (.force 15 47 (.fork 11 7 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000084000 : Winning 30 0x200003 0x40000084000 :=
  nodePacked 37 2 false
    [(0xddddd9ddfdd59ddc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220202020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000100020 : Winning 30 0x200003 0x40000100020 :=
  nodePacked 17 2 false
    [(0x4, .force 33 49 (.force 51 34 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.force 3 19 (.force 57 9 (.fork 60 22 54))))))))),
    (0x8, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0xbff4fbf0ff88ffd0, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x4003000300450000, .force 51 34 (.force 25 29 (.force 38 12 (.force 4 55 (.force 41 61 (.force 35 44 (.fork 3 2 19))))))),
    (0x8000c00000000, .force 33 49 (.force 25 29 (.force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.fork 18 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000400020 : Winning 30 0x200003 0x40000400020 :=
  nodePacked 17 2 false
    [(0x80008, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0xbff0fbf0ff90ffd0, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x7000300050000, .force 51 34 (.force 25 29 (.force 38 12 (.force 4 55 (.force 41 61 (.force 35 44 (.fork 3 2 19))))))),
    (0x800000000, .force 2 3 (.force 51 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 61 41 (.force 60 62 (.force 40 20 (.force 57 54 (.fork 49 33 53))))))))))),
    (0x4000000000000000, .force 2 3 (.force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 38 12 (.force 39 36 (.fork 15 26 27)))))))))]
    [2, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_40000420004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_40000420400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_40000428000,
     True.intro⟩

public theorem win_200003_40000800010 : Winning 30 0x200003 0x40000800010 :=
  nodePacked 25 2 false
    [(0xddfdd9dddd5dddcc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000800020 : Winning 30 0x200003 0x40000800020 :=
  nodePacked 17 2 false
    [(0x4, .force 33 49 (.force 51 34 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.force 3 19 (.force 57 9 (.fork 60 22 54))))))))),
    (0x80008, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0xfff0fbf0ff50ffd0, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x7000300050000, .force 25 29 (.force 41 61 (.force 57 9 (.force 3 2 (.force 22 60 (.force 19 28 (.fork 51 34 35))))))),
    (0x8000c00000000, .force 33 49 (.force 25 29 (.force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.fork 18 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000804000 : Winning 30 0x200003 0x40000804000 :=
  nodePacked 25 2 false
    [(0xddfdd9dddd5d9ddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40001000010 : Winning 30 0x200003 0x40001000010 :=
  nodePacked 48 2 false
    [(0x400400060044000c, .force 61 41 (.force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))))),
    (0xbff0fbf0fe98ffe0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0xa000900030000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40001000020 : Winning 30 0x200003 0x40001000020 :=
  nodePacked 51 2 false
    [(0x4007000a000d0004, .force 41 61 (.force 17 34 (.force 25 29 (.force 57 9 (.force 60 54 (.force 22 3 (.fork 20 23 40))))))),
    (0x400008, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0xbff0bbb1fe90ffd0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x404400020000, .force 3 2 (.force 19 35 (.force 41 61 (.force 22 60 (.force 23 20 (.force 27 31 (.force 39 15 (.force 55 7 (.fork 63 43 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40001004000 : Winning 30 0x200003 0x40001004000 :=
  nodePacked 25 2 false
    [(0xddddf9dddcdd9ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2220022000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40001010000 : Winning 30 0x200003 0x40001010000 :=
  nodePacked 17 2 false
    [(0xddddd9ddccccdfdc, .force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x222202220002020, .force 3 2 (.force 51 34 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))),
    (0x2000000, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.force 41 61 (.force 22 60 (.force 37 45 (.force 7 52 (.fork 15 11 26))))))))),
    (0x20000000000, .force 49 33 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x2000000000000000, .force 3 2 (.force 49 33 (.force 51 34 (.force 25 29 (.force 13 37 (.force 9 5 (.fork 12 6 38)))))))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_41000100010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_10041000000010,
     True.intro⟩

public theorem win_200003_40001020000 : Winning 30 0x200003 0x40001020000 :=
  nodePacked 15 2 false
    [(0x4000000000007ad4, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 22 3 (.fork 20 23 40))))))),
    (0x400008, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x400000004000420, .force 3 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47))))))))),
    (0xbbfffbfffa9d0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40002000010 : Winning 30 0x200003 0x40002000010 :=
  nodePacked 5 2 false
    [(0xc1ddd8ddb90f7ac4, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 13 9 (.force 15 10 (.force 12 14 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 29 46 (.fork 61 41 45))))))))),
    (0x1400010044908400, .force 3 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))),
    (0x222202200000000, .force 3 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 22 60 (.force 23 20 (.force 26 56 (.force 31 16 (.fork 63 43 47))))))))),
    (0x20000000000, .force 3 2 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))),
    (0x2000000000000000, .force 3 2 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 41)))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_40002000110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_800040002000010,
     True.intro⟩

public theorem win_200003_40002000020 : Winning 30 0x200003 0x40002000020 :=
  nodePacked 17 2 false
    [(0x4000000000040004, .force 41 61 (.force 34 51 (.force 33 49 (.force 37 45 (.force 35 32 (.force 38 44 (.force 4 55 (.force 36 39 (.force 20 52 (.force 60 40 (.fork 22 3 23))))))))))),
    (0x400008, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 61 41 (.force 57 53 (.force 60 54 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52))))))))))),
    (0xb7f4fb90fd98ced0, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x8004800001000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.fork 41 45 61))))))),
    (0x3002200012000, .force 3 2 (.force 51 34 (.force 35 19 (.force 41 61 (.force 22 60 (.force 23 20 (.force 38 44 (.force 55 4 (.fork 63 43 59))))))))),
    (0x500000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.fork 41 60 61)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_42100020000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_842000020000,
     True.intro⟩

public theorem win_200003_40002000400 : Winning 30 0x200003 0x40002000400 :=
  nodePacked 26 2 false
    [(0x400004, .force 16 31 (.force 48 32 (.force 37 15 (.force 41 61 (.force 33 45 (.force 17 49 (.fork 18 3 19))))))),
    (0x8, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0xc6ee79de799ef0f0, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.fork 3 2 22)))))),
    (0x110802000000a00, .force 41 61 (.force 16 31 (.force 3 2 (.force 22 60 (.force 18 30 (.fork 48 32 33)))))),
    (0x180010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x20000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 37 15 (.force 52 7 (.fork 60 40 56))))))))),
    (0x1000000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 63 47 (.force 23 43 (.fork 22 20 60)))))))),
    (0x1000000000000000, .force 41 61 (.force 16 31 (.force 3 2 (.force 11 56 (.force 15 7 (.fork 48 32 37)))))),
    (0x2000000000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 37 15 (.force 52 7 (.fork 60 40 41)))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000000080800008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000080080000008,
     True.intro⟩

public theorem win_200003_40002004000 : Winning 30 0x200003 0x40002004000 :=
  nodePacked 48 2 false
    [(0x400004, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.force 17 49 (.fork 18 3 19))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0xb7f4fbf0fd90bab0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x400a000e000e0440, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22)))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 5 53 (.fork 15 10 26))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_100042100000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_100842000000000,
     True.intro⟩

public theorem win_200003_40002010000 : Winning 30 0x200003 0x40002010000 :=
  nodePacked 5 2 false
    [(0x7ad4, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x8400, .force 3 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 6 4 12))))))),
    (0xf7fdfbdffdde0000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))),
    (0x2002000000000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_40002010100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_800040002010000,
     True.intro⟩

public theorem win_200003_40002020000 : Winning 30 0x200003 0x40002020000 :=
  nodePacked 48 2 false
    [(0x200200048004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0x7fed9fc39987ef0, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.fork 16 31 32)))))),
    (0x10000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x4000000000400000, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.fork 3 2 18)))))),
    (0x4000000, .force 16 32 (.force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 5 53 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))))),
    (0x90000001c0000000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 5 53 (.fork 15 10 26)))))),
    (0x2000020000000000, .force 16 32 (.force 3 2 (.force 18 33 (.force 26 31 (.force 37 15 (.force 53 5 (.force 22 30 (.force 23 20 (.fork 63 43 58)))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_42100000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_842000000020,
     True.intro⟩

public theorem win_200003_40004000010 : Winning 30 0x200003 0x40004000010 :=
  nodePacked 5 2 false
    [(0xdaddd0dfd9ddd1cc, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x290022022200, .force 3 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11)))))),
    (0x22002000000800, .force 3 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.fork 25 17 57))))))))),
    (0x20000000000, .force 3 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 39 36 (.fork 15 10 27))))))))),
    (0x500000000000000, .force 10 15 (.force 2 3 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x2000000000000000, .force 3 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 22 60 (.force 7 52 (.fork 15 10 11)))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_40004000410,
     True.intro⟩

public theorem win_200003_40004000020 : Winning 30 0x200003 0x40004000020 :=
  nodePacked 25 2 false
    [(0x8000c, .force 17 29 (.force 61 41 (.force 49 33 (.force 53 57 (.force 51 34 (.force 38 12 (.force 55 4 (.force 63 59 (.fork 48 50 58))))))))),
    (0xfbf0fbf0d9d0fbd0, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x3000320070000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57))))))),
    (0xc000c00000000, .force 17 29 (.force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.force 18 16 (.fork 33 48 49)))))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8088000000000010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8808000000000010,
     True.intro⟩

public theorem win_200003_40008000010 : Winning 30 0x200003 0x40008000010 :=
  nodePacked 25 2 false
    [(0xddfdd9ddd5ddddcc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40008000020 : Winning 30 0x200003 0x40008000020 :=
  nodePacked 51 2 false
    [(0x4000000800080004, .force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0xbff4bbb1f790ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x3404200050000, .force 41 61 (.force 3 2 (.force 22 60 (.force 19 35 (.force 25 28 (.fork 17 29 34)))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 41 61 (.force 22 60 (.force 25 28 (.force 9 57 (.fork 12 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40008004000 : Winning 30 0x200003 0x40008004000 :=
  nodePacked 37 2 false
    [(0xddddd9ddf5dd9ddc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220202020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40008010000 : Winning 30 0x200003 0x40008010000 :=
  nodePacked 37 2 false
    [(0xddddd9ddf5dcdddc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x222000002020220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 33 45 (.fork 48 18 26))))))),
    (0x2000220200002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40008020000 : Winning 30 0x200003 0x40008020000 :=
  nodePacked 15 2 false
    [(0x4000000000000884, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x400000004003250, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 11 (.force 37 52 (.fork 5 10 53)))))),
    (0x420, .force 3 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 37 52 (.force 33 45 (.fork 48 18 26))))))),
    (0xbbfffbfff39d4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010000008 : Winning 30 0x200003 0x40010000008 :=
  nodePacked 37 2 false
    [(0xcdddf0ddcd9ddfd4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x2000, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))),
    (0x202000002020000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 61 41 (.force 60 62 (.force 45 30 (.fork 13 9 29))))))))),
    (0x10000b0200400000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38))))))),
    (0x2000000020000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26)))))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000002001000002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000002001000004,
     True.intro⟩

public theorem win_200003_40010000010 : Winning 30 0x200003 0x40010000010 :=
  nodePacked 48 2 false
    [(0x400400060044000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 24 27 (.force 29 17 (.fork 61 41 45))))))))),
    (0xbff0fbf0ef98ffe0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0xa000900030000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010000020 : Winning 30 0x200003 0x40010000020 :=
  nodePacked 51 2 false
    [(0x4003000a000d0004, .force 41 61 (.force 17 34 (.force 25 29 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0xbff4bbb1ef90ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x404400020000, .force 3 2 (.force 19 35 (.force 41 61 (.force 22 60 (.force 23 20 (.force 27 31 (.force 39 15 (.force 55 7 (.fork 63 43 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010000040 : Winning 30 0x200003 0x40010000040 :=
  nodePacked 51 2 false
    [(0x40010008004d440c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0xbff4bbb1ef90bbb0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x2404600020000, .force 41 61 (.force 3 2 (.force 19 35 (.force 22 60 (.force 23 20 (.force 63 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010000080 : Winning 30 0x200003 0x40010000080 :=
  nodePacked 12 2 false
    [(0x400000000040024c, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 39 36 (.force 53 5 (.fork 61 41 57))))))))),
    (0xed30, .force 41 61 (.force 3 2 (.force 22 60 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0xbffffbffef9f0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010000100 : Winning 30 0x200003 0x40010000100 :=
  nodePacked 25 2 false
    [(0xdfddd0dfcddddcdc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20202b2000002220, .force 17 29 (.force 33 49 (.force 51 34 (.force 3 2 (.force 19 35 (.fork 18 16 48)))))),
    (0x20000, .force 3 2 (.force 41 61 (.force 9 57 (.force 6 12 (.force 5 13 (.force 7 4 (.fork 15 10 11))))))),
    (0x20000000, .force 3 2 (.force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 12 6 (.force 51 38 (.fork 17 33 34)))))))),
    (0x2000000000000, .force 17 29 (.force 51 34 (.force 38 12 (.force 3 2 (.force 35 19 (.fork 41 44 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010000200 : Winning 30 0x200003 0x40010000200 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))))),
    (0xbff0fbf0ef98fdf0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53)))))),
    (0x400e000e00060000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010000400 : Winning 30 0x200003 0x40010000400 :=
  nodePacked 26 2 false
    [(0x40000c, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 29 45 (.fork 25 17 49)))))))),
    (0xceee79de0b9ef0f0, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.fork 3 2 22)))))),
    (0x110802000000b00, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 30 (.force 48 33 (.fork 16 31 32)))))),
    (0x1a0010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x1000040000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 63 47 (.force 23 43 (.fork 22 20 60)))))))),
    (0x3000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 17 19 (.force 37 15 (.force 5 53 (.force 13 9 (.fork 25 29 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010000800 : Winning 30 0x200003 0x40010000800 :=
  nodePacked 25 2 false
    [(0xddddd9dd0dddd7dc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2022e0022020, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x2220020000000000, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))))),
    (0x2000000000000, .force 41 61 (.force 3 2 (.force 17 29 (.force 51 34 (.force 35 19 (.fork 38 12 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010001000 : Winning 30 0x200003 0x40010001000 :=
  nodePacked 37 2 false
    [(0xcfddc9ddcdddcddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x22000002020220, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2000220220002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_800000000b000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000007000000,
     True.intro⟩

end TicTacToe.Qubic
