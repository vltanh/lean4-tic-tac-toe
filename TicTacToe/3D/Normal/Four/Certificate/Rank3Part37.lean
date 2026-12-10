module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_11400000 : Winning 30 0x200003 0x11400000 :=
  nodePacked 25 2 false
    [(0xc088444000001114, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3f77bbbfcc8ceee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [16, 20] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10000000e0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10000000d0000,
     True.intro⟩

public theorem win_200003_12000008 : Winning 30 0x200003 0x12000008 :=
  nodePacked 48 2 false
    [(0x73defbde69967ad4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xc20000004000520, .force 32 16 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 34 35 (.fork 17 49 51))))))),
    (0x2180018000, .force 61 41 (.force 63 42 (.force 60 62 (.force 52 56 (.force 53 58 (.force 54 55 (.fork 57 49 51))))))),
    (0x40000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23)))))))))]
    [19, 22] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_2002000003000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_2002002001000,
     True.intro⟩

public theorem win_200003_12080000 : Winning 30 0x200003 0x12080000 :=
  nodePacked 22 2 false
    [(0xc, .force 61 41 (.force 20 23 (.force 60 40 (.fork 63 42 62)))),
    (0x3ffffbffed97fff0, .force 42 63 (.fork 2 3 62)),
    (0xc000040000000000, .force 3 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_12100000 : Winning 30 0x200003 0x12100000 :=
  nodePacked 16 2 false
    [(0x7bde7bde09867fdc, .force 48 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420842000008020, .force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 26 31 (.force 41 61 (.fork 22 30 60))))))),
    (0xe4000000, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 63 42 (.fork 53 57 58))))))),
    (0x1000100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [19, 22] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_2002000022000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_2002002020000,
     True.intro⟩

public theorem win_200003_12400000 : Winning 30 0x200003 0x12400000 :=
  nodePacked 19 2 false
    [(0xbff0fbd1ed90dff0, .force 3 2 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0x4004002000002000, .force 3 2 (.force 42 63 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))),
    (0x3000400070000, .force 41 61 (.force 3 2 (.force 35 51 (.force 42 63 (.force 43 40 (.force 47 39 (.force 37 32 (.force 45 33 (.fork 44 38 46))))))))),
    (0x200000000, .force 3 2 (.force 35 51 (.force 41 61 (.force 42 63 (.force 43 40 (.force 47 39 (.force 37 32 (.force 5 53 (.force 15 10 (.force 11 7 (.fork 26 48 56)))))))))))]
    [2, 3, 35, 42, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200083_10002000400004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200083_10002000400008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200083_10002000400800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200083_10042000400000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_200400808a_2001020000200801)),
     True.intro⟩

public theorem win_200003_14000008 : Winning 30 0x200003 0x14000008 :=
  nodePacked 25 2 false
    [(0xddddfddd09ddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x22220222c0002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_18000004 : Winning 30 0x200003 0x18000004 :=
  nodePacked 25 3 false
    [(0xdfdddddfc5ddddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 43 40 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_18000008 : Winning 30 0x200003 0x18000008 :=
  nodePacked 37 2 false
    [(0xdfddddddc5ddddd4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_18100000 : Winning 30 0x200003 0x18100000 :=
  nodePacked 16 2 false
    [(0x7bde7bde63ce7bdc, .force 63 42 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x802084008420, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x21000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_18400000 : Winning 30 0x200003 0x18400000 :=
  nodePacked 25 2 false
    [(0xcfdddddfc59dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000002228, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000c : Winning 30 0x200003 0x2000000c :=
  nodePacked 37 4 false
    [(0xdfddddddddddcd90, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x2002220202023240, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000014 : Winning 30 0x200003 0x20000014 :=
  nodePacked 37 3 false
    [(0xdfddddddddddddc8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x2002220202022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000018 : Winning 30 0x200003 0x20000018 :=
  nodePacked 37 2 false
    [(0x7bde7bdedbde7bc4, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000024 : Winning 30 0x200003 0x20000024 :=
  nodePacked 38 3 false
    [(0x7f77bbbbddddeec8, .force 4 55 (.force 12 8 (.force 51 25 (.force 42 63 (.fork 34 17 46))))),
    (0x80000000001110, .force 42 63 (.force 46 34 (.force 41 61 (.force 40 43 (.force 44 35 (.force 32 36 (.fork 47 37 45))))))),
    (0x8008440402020000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000028 : Winning 30 0x200003 0x20000028 :=
  nodePacked 51 2 false
    [(0x7f77b3bbdd5deec4, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x80484000801110, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 53 57 (.fork 63 42 58)))))),
    (0x402020000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x40000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 61 41 (.force 57 53 (.force 60 54 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52))))))))))),
    (0x8000000000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 57 53 (.force 60 54 (.force 20 40 (.force 52 56 (.force 4 36 (.force 38 55 (.fork 12 8 25)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000044 : Winning 30 0x200003 0x20000044 :=
  nodePacked 10 3 false
    [(0x7bfebbde5bde6b08, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x8401440184010090, .force 41 61 (.force 5 15 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25))))))),
    (0x1000, .force 5 15 (.force 53 37 (.force 61 41 (.force 49 57 (.force 63 42 (.force 48 58 (.force 51 50 (.fork 17 33 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000084 : Winning 30 0x200003 0x20000084 :=
  nodePacked 37 3 false
    [(0xdfdddddddddddd58, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000104 : Winning 30 0x200003 0x20000104 :=
  nodePacked 37 3 false
    [(0xddddddddddddd0d8, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x2202220202022a00, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000204 : Winning 30 0x200003 0x20000204 :=
  nodePacked 37 3 false
    [(0x3bdefbde5b9e7dd8, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x421000084418020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0xc000040100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000404 : Winning 30 0x200003 0x20000404 :=
  nodePacked 37 3 false
    [(0xdfdddddddddd9098, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x2002220202022b00, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2022000000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2220000000000100,
     True.intro⟩

public theorem win_200003_20000408 : Winning 30 0x200003 0x20000408 :=
  nodePacked 37 2 false
    [(0x7bdefbde5bde7354, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000820, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8401040184018080, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000804 : Winning 30 0x200003 0x20000804 :=
  nodePacked 37 3 false
    [(0xdfddddddddddd0d8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x2002220202022700, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20001004 : Winning 30 0x200003 0x20001004 :=
  nodePacked 37 3 false
    [(0x3bdefbde5b9e6bd8, .force 63 42 (.force 53 5 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x4401040184418400, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [5, 53, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004208080_1001000001820),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008028_21004000004800),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20040002000100,
     True.intro⟩

public theorem win_200003_20002004 : Winning 30 0x200003 0x20002004 :=
  nodePacked 37 3 false
    [(0x5bde5bdf5bde1b98, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x42100008401c460, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000840000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x200000000000, .force 61 41 (.force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20000000000700,
     True.intro⟩

public theorem win_200003_20004004 : Winning 30 0x200003 0x20004004 :=
  nodePacked 10 3 false
    [(0x7bfebbde5bde2bd8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 8 9 (.fork 59 25 27))))))),
    (0x8401440184011000, .force 5 15 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20004008 : Winning 30 0x200003 0x20004008 :=
  nodePacked 37 2 false
    [(0x7bdefbde5bde3bd4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8401040184018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008004 : Winning 30 0x200003 0x20008004 :=
  nodePacked 38 3 false
    [(0x7777bbbbdddd6ee8, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x80000000001110, .force 42 63 (.force 46 34 (.force 41 61 (.force 40 43 (.force 44 35 (.force 32 36 (.fork 47 37 45))))))),
    (0x8808440402020000, .force 41 61 (.force 44 35 (.force 4 55 (.force 12 8 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010004 : Winning 30 0x200003 0x20010004 :=
  nodePacked 5 3 false
    [(0xdfdddddddddcddd8, .force 37 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x2002200, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 42 63 (.force 40 43 (.fork 60 20 30))))))),
    (0x22002200020000, .force 9 13 (.force 10 15 (.force 8 11 (.force 42 63 (.force 25 59 (.fork 41 57 61)))))),
    (0x220000000000, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 42 63 (.force 8 59 (.fork 12 4 14))))))),
    (0x2000000000000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 15 10 (.fork 48 26 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20010008 : Winning 30 0x200003 0x20010008 :=
  nodePacked 5 2 false
    [(0xdfdddddddddccd94, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x2002202020040, .force 9 13 (.force 10 15 (.force 11 8 (.force 42 63 (.force 26 58 (.fork 41 56 61)))))),
    (0x3200, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))),
    (0x2020220000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.force 49 37 (.force 51 38 (.fork 17 33 34)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020004 : Winning 30 0x200003 0x20020004 :=
  nodePacked 37 3 false
    [(0x3bdefbde5b9c7fd8, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x421000084418020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0xc000040100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020008 : Winning 30 0x200003 0x20020008 :=
  nodePacked 37 2 false
    [(0x7bdefbde5bdc7bd4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x421000084018420, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8000040100000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20040004 : Winning 30 0x200003 0x20040004 :=
  nodePacked 37 3 false
    [(0xdfd9ddd9ddd9ddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x2002220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b0000000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_70000000000100,
     True.intro⟩

public theorem win_200003_20080004 : Winning 30 0x200003 0x20080004 :=
  nodePacked 37 3 false
    [(0xddddddddddd5ddd8, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x2202220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100004 : Winning 30 0x200003 0x20100004 :=
  nodePacked 37 3 false
    [(0xdfddddddddcdddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x2002220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100010 : Winning 30 0x200003 0x20100010 :=
  nodePacked 37 2 false
    [(0xdfcdddcdddcdddcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b0100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_70100,
     True.intro⟩

public theorem win_200003_20100020 : Winning 30 0x200003 0x20100020 :=
  nodePacked 51 2 false
    [(0x7f77bbbbddcdeecc, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8080444002001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100400 : Winning 30 0x200003 0x20100400 :=
  nodePacked 37 2 false
    [(0x7bdefbde5bce7bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))),
    (0x8401040184018000, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20104000 : Winning 30 0x200003 0x20104000 :=
  nodePacked 15 2 false
    [(0x7bfebbde5bce2bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x1420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0x8401442184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20110000 : Winning 30 0x200003 0x20110000 :=
  nodePacked 25 2 false
    [(0x8800000000445c, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0xdd55ddbfccce88a0, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x1100, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 3 2 (.force 51 34 (.force 22 60 (.fork 19 28 35))))))))),
    (0x200, .force 41 61 (.force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 19 35 (.fork 22 28 60)))))))),
    (0x22204000002000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61)))))),
    (0x2200020000000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_70004,
     True.intro⟩

public theorem win_200003_20120000 : Winning 30 0x200003 0x20120000 :=
  nodePacked 15 2 false
    [(0x7bde7bdf5bcc7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421842084010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20400004 : Winning 30 0x200003 0x20400004 :=
  nodePacked 37 3 false
    [(0x9dddd9dddd9dddd8, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x6202220202022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8021000000000100,
     True.intro⟩

public theorem win_200003_20400010 : Winning 30 0x200003 0x20400010 :=
  nodePacked 37 2 false
    [(0xdddddddddd9dddcc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20400020 : Winning 30 0x200003 0x20400020 :=
  nodePacked 51 2 false
    [(0x7f77bbbbcd95eecc, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8080404012001110, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x4000a0000, .force 2 3 (.force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))),
    (0x40000000000, .force 2 3 (.force 34 17 (.force 50 18 (.force 48 49 (.force 16 32 (.force 26 31 (.force 38 14 (.force 4 55 (.fork 12 8 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20400400 : Winning 30 0x200003 0x20400400 :=
  nodePacked 37 2 false
    [(0xc401040184018004, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x3bdefbde5b9e7bd8, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20404000 : Winning 30 0x200003 0x20404000 :=
  nodePacked 37 2 false
    [(0xdddddddddd9d9ddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20410000 : Winning 30 0x200003 0x20410000 :=
  nodePacked 37 2 false
    [(0xdddddddddd9cdddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x222000002022220, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x2000220200000000, .force 3 2 (.force 42 63 (.force 5 53 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20420000 : Winning 30 0x200003 0x20420000 :=
  nodePacked 37 2 false
    [(0x20000000008424, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x3fde7bdf5b9c7bd8, .force 5 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0xc001840084010000, .force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20800004 : Winning 30 0x200003 0x20800004 :=
  nodePacked 37 3 false
    [(0xdfdddddddd5dddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x2002220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_21000004 : Winning 30 0x200003 0x21000004 :=
  nodePacked 37 3 false
    [(0xdddddddddcddddd8, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x2202220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_22000004 : Winning 30 0x200003 0x22000004 :=
  nodePacked 37 3 false
    [(0x7bde7bdf59de3b98, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x42100008401c460, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000840000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_24000004 : Winning 30 0x200003 0x24000004 :=
  nodePacked 38 3 false
    [(0x7777bbbbd9ddeee8, .force 4 55 (.force 12 8 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x80000000001110, .force 42 63 (.force 46 34 (.force 41 61 (.force 40 43 (.force 44 35 (.force 32 36 (.fork 47 37 45))))))),
    (0x8808440402020000, .force 4 55 (.force 41 61 (.force 44 35 (.force 12 8 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_28000004 : Winning 30 0x200003 0x28000004 :=
  nodePacked 37 3 false
    [(0xddddddddd5ddddd8, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_30000004 : Winning 30 0x200003 0x30000004 :=
  nodePacked 37 3 false
    [(0x3bdefbde0b9e7fd8, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0xc401040104418000, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [30, 31] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_120000001000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20010001000100,
     True.intro⟩

public theorem win_200003_30000008 : Winning 30 0x200003 0x30000008 :=
  nodePacked 37 2 false
    [(0x7bdefbde0bde7bd4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000020, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8401040104018400, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [30, 31] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_100002001000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_12001000100,
     True.intro⟩

public theorem win_200003_30100000 : Winning 30 0x200003 0x30100000 :=
  nodePacked 25 2 false
    [(0xaa00400000445c, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0xdd55ddbf0cce88a0, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x1100, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48))))))))),
    (0x2200220000002200, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))))))]
    [16, 24, 30, 31] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_70004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d0004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4000000050004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400050004,
     True.intro⟩

public theorem win_200003_30400000 : Winning 30 0x200003 0x30400000 :=
  nodePacked 37 2 false
    [(0xdddddddd0d95dddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220200022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [19, 25, 30, 31] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001001000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000001001100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_101000001000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1010001000100,
     True.intro⟩

public theorem win_200003_40000014 : Winning 30 0x200003 0x40000014 :=
  nodePacked 37 3 false
    [(0xdfddddddbdddddc8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220202022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000018 : Winning 30 0x200003 0x40000018 :=
  nodePacked 37 2 false
    [(0x7bde7bdf3bde7bc4, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x8401840084018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000024 : Winning 30 0x200003 0x40000024 :=
  nodePacked 25 3 false
    [(0x7777fbbb9dddee08, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x880044200210d0, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))),
    (0x8800040000000100, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000028 : Winning 30 0x200003 0x40000028 :=
  nodePacked 51 2 false
    [(0x7777fbbb9dddee04, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x44220211d0, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x8880040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000044 : Winning 30 0x200003 0x40000044 :=
  nodePacked 25 3 false
    [(0xcfdddddf9ddd1998, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x302222200000a220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b4000000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_74000000000000,
     True.intro⟩

public theorem win_200003_40000048 : Winning 30 0x200003 0x40000048 :=
  nodePacked 12 2 false
    [(0x7777bbbbbdddeea4, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888000000020110, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 5 9 (.fork 15 10 14)))))),
    (0x8000040002000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 5 53 (.force 13 9 (.fork 15 10 14))))))))))),
    (0x404400000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000084 : Winning 30 0x200003 0x40000084 :=
  nodePacked 37 3 false
    [(0xdfddddddbddddd58, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220202022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000088 : Winning 30 0x200003 0x40000088 :=
  nodePacked 15 2 false
    [(0x7bde7bdf3bde7b54, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 33 45 (.force 17 49 (.force 51 34 (.force 27 39 (.fork 25 24 29)))))))))),
    (0x8401840084010000, .force 41 61 (.force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x20002000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 61 41 (.force 63 42 (.fork 29 45 46)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
