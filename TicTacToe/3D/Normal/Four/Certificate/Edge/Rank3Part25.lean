module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_900040 : Winning 30 0x200003 0x900040 :=
  nodePacked 37 2 false
    [(0xdfdddddddd4ddd9c, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_900080 : Winning 30 0x200003 0x900080 :=
  nodePacked 55 2 false
    [(0x7777bbbbdd4dee6c, .force 63 42 (.force 51 59 (.force 17 34 (.force 25 29 (.fork 38 4 12))))),
    (0x4000000010, .force 61 41 (.force 63 42 (.force 51 59 (.force 60 62 (.force 57 54 (.force 49 53 (.fork 17 33 34))))))),
    (0x400422021100, .force 3 2 (.force 41 61 (.force 38 4 (.force 35 44 (.force 51 19 (.fork 63 42 59)))))),
    (0x8800040000000000, .force 38 4 (.force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29))))))),
    (0x8000000000000, .force 4 38 (.force 3 2 (.force 61 41 (.force 12 8 (.force 63 42 (.force 9 6 (.force 13 5 (.fork 29 45 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_900100 : Winning 30 0x200003 0x900100 :=
  nodePacked 37 2 false
    [(0xddddfddddd4ddedc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202020222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_900200 : Winning 30 0x200003 0x900200 :=
  nodePacked 37 2 false
    [(0x7bdefbde7b4e7ddc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8401040184018000, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_900800 : Winning 30 0x200003 0x900800 :=
  nodePacked 37 2 false
    [(0x7bdefbde7b4e73dc, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8401040184018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_902000 : Winning 30 0x200003 0x902000 :=
  nodePacked 48 2 false
    [(0x7bdefbde7b4e5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_908000 : Winning 30 0x200003 0x908000 :=
  nodePacked 25 2 false
    [(0x7f77bbbbdd4d6eec, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_c00040 : Winning 30 0x200003 0xc00040 :=
  nodePacked 38 2 false
    [(0x7777bb3fdd1dee2c, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x880008020001190, .force 3 2 (.force 41 61 (.force 42 63 (.force 35 44 (.force 51 19 (.fork 34 17 46)))))),
    (0x8000400000020000, .force 4 55 (.force 41 61 (.force 35 44 (.force 12 8 (.force 51 25 (.fork 3 2 19)))))),
    (0x2000000, .force 41 61 (.force 35 44 (.force 3 2 (.force 42 63 (.force 34 46 (.fork 51 17 19)))))),
    (0x40000000000, .force 41 61 (.force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.fork 9 5 57)))))))),
    (0x8000000000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_c00080 : Winning 30 0x200003 0xc00080 :=
  nodePacked 37 2 false
    [(0xdd5ddd5dfd1ddd5c, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000b00000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000700000000,
     True.intro⟩

public theorem win_200003_c00100 : Winning 30 0x200003 0xc00100 :=
  nodePacked 37 2 false
    [(0xdfdddddddd1ddcdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_c00200 : Winning 30 0x200003 0xc00200 :=
  nodePacked 37 2 false
    [(0xcdddfddddd1dddd4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x3202020222022008, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_c00800 : Winning 30 0x200003 0xc00800 :=
  nodePacked 25 2 false
    [(0xddfddddddd1dd5dc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_c02000 : Winning 30 0x200003 0xc02000 :=
  nodePacked 37 2 false
    [(0x7bde7bdf7b1e5bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421000004008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))),
    (0x8000800080010000, .force 5 53 (.force 41 61 (.force 3 2 (.force 15 10 (.force 48 26 (.fork 33 18 45)))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_c08000 : Winning 30 0x200003 0xc08000 :=
  nodePacked 25 2 false
    [(0xddddfddddd1d5ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000108 : Winning 30 0x200003 0x1000108 :=
  nodePacked 37 2 false
    [(0xdedddcdddcdddcd4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20b0000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2070000000,
     True.intro⟩

public theorem win_200003_1002008 : Winning 30 0x200003 0x1002008 :=
  nodePacked 48 2 false
    [(0x7bdefbde7ade5bd4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x2180018020, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0x420000004000400, .force 32 16 (.force 41 61 (.force 42 63 (.force 43 40 (.force 47 37 (.force 35 39 (.force 34 33 (.fork 38 44 46)))))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1008004 : Winning 30 0x200003 0x1008004 :=
  nodePacked 25 3 false
    [(0xddfddddddcdd5dd8, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 42 63 (.force 59 8 (.force 41 61 (.force 57 9 (.force 43 40 (.force 56 58 (.fork 11 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1008008 : Winning 30 0x200003 0x1008008 :=
  nodePacked 25 2 false
    [(0xddddfddddcdd5554, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27)))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7000080000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e000080000,
     True.intro⟩

public theorem win_200003_1100100 : Winning 30 0x200003 0x1100100 :=
  nodePacked 16 2 false
    [(0x7afefade7ace7adc, .force 48 32 (.force 26 31 (.force 42 63 (.force 15 37 (.fork 10 5 58))))),
    (0x1002100000420, .force 2 3 (.force 26 31 (.force 42 63 (.force 22 62 (.force 18 30 (.force 34 50 (.fork 17 19 51))))))),
    (0x8400040084008000, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 41 61 (.force 37 45 (.force 5 53 (.fork 13 9 25))))))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_700020000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_b00020000,
     True.intro⟩

public theorem win_200003_1102000 : Winning 30 0x200003 0x1102000 :=
  nodePacked 16 2 false
    [(0x7bfe7bde7ace5bdc, .force 48 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8400842000008420, .force 3 2 (.force 48 32 (.force 18 33 (.force 17 19 (.force 26 31 (.force 22 30 (.fork 41 60 61))))))),
    (0x84000000, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x1000100000000, .force 42 63 (.force 3 2 (.force 26 31 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 10 5 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1108000 : Winning 30 0x200003 0x1108000 :=
  nodePacked 48 2 false
    [(0x10000000c, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0xfff0ff70e6c87ff0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0xe008e08060000, .force 3 2 (.force 41 61 (.force 60 22 (.force 16 32 (.force 56 52 (.fork 26 11 31)))))),
    (0x10000000, .force 16 32 (.force 3 2 (.force 18 33 (.force 41 61 (.force 26 31 (.fork 22 30 60))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_1000000200020002,
     True.intro⟩

public theorem win_200003_1400100 : Winning 30 0x200003 0x1400100 :=
  nodePacked 37 2 false
    [(0xdedddcdddc9ddcdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 3 2 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_10000b0000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000070000000,
     True.intro⟩

public theorem win_200003_1402000 : Winning 30 0x200003 0x1402000 :=
  nodePacked 37 2 false
    [(0x7bde7bdefa9e5bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x21000004008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))),
    (0x8400800100010000, .force 5 53 (.force 15 10 (.force 41 61 (.force 3 2 (.force 11 7 (.fork 26 48 56)))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1408000 : Winning 30 0x200003 0x1408000 :=
  nodePacked 25 2 false
    [(0xddddfddddc9d5ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000048 : Winning 30 0x200003 0x2000048 :=
  nodePacked 5 2 false
    [(0x400d404, .force 9 13 (.force 37 53 (.force 41 61 (.force 42 63 (.force 43 40 (.force 45 33 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))))),
    (0x7fde73def05e2990, .force 15 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x21802109810000, .force 15 10 (.force 61 41 (.force 63 42 (.force 60 62 (.force 45 30 (.fork 13 9 29)))))),
    (0x40000000000, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 61 41 (.force 63 47 (.force 60 62 (.force 45 30 (.fork 13 9 29))))))))),
    (0x8000080000000000, .force 37 53 (.force 41 61 (.force 33 45 (.force 15 10 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_2000248,
     True.intro⟩

public theorem win_200003_2000088 : Winning 30 0x200003 0x2000088 :=
  nodePacked 15 2 false
    [(0x73de7bdf79de7a54, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421002004010420, .force 61 41 (.force 63 42 (.force 60 62 (.force 45 30 (.force 47 31 (.force 46 44 (.fork 29 12 13))))))),
    (0x8800800080000100, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x40000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 29 46 (.fork 61 41 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000108 : Winning 30 0x200003 0x2000108 :=
  nodePacked 37 2 false
    [(0x7fde73de795e7ad4, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x21000084018420, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x80100800000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8000800000000000, .force 5 53 (.force 41 61 (.force 33 45 (.force 15 10 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000002020001000,
     True.intro⟩

public theorem win_200003_2002008 : Winning 30 0x200003 0x2002008 :=
  nodePacked 37 2 false
    [(0x73defbde79de5ad4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0xc21000084018520, .force 41 61 (.force 42 63 (.force 47 32 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x40100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x8000000000000000, .force 5 53 (.force 15 10 (.force 48 26 (.force 41 61 (.force 45 33 (.force 60 30 (.force 52 56 (.force 22 7 (.fork 20 23 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2040008 : Winning 30 0x200003 0x2040008 :=
  nodePacked 48 2 false
    [(0x73defbde79da7ad4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xc20000004000520, .force 32 16 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 34 35 (.fork 17 49 51))))))),
    (0x2180018000, .force 61 41 (.force 63 42 (.force 60 62 (.force 52 56 (.force 53 58 (.force 54 55 (.fork 57 49 51))))))),
    (0x40000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 52 60 (.force 37 15 (.force 7 22 (.force 5 53 (.force 4 6 (.force 36 20 (.fork 38 39 55))))))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2100008 : Winning 30 0x200003 0x2100008 :=
  nodePacked 15 2 false
    [(0x7bde73def94e7bd4, .force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x421002104810420, .force 61 41 (.force 63 42 (.force 60 62 (.force 47 31 (.force 45 30 (.force 46 44 (.fork 29 12 13))))))),
    (0x40000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 29 46 (.fork 61 41 45))))))))),
    (0x8000880000000000, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2100040 : Winning 30 0x200003 0x2100040 :=
  nodePacked 48 2 false
    [(0x73defbde79ce7e9c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8c20042084008120, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 5 53 (.fork 15 10 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2100080 : Winning 30 0x200003 0x2100080 :=
  nodePacked 48 2 false
    [(0x7bfe7bde79ce7b5c, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8400842084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 5 53 (.fork 15 10 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2100200 : Winning 30 0x200003 0x2100200 :=
  nodePacked 37 2 false
    [(0x71def9de79ce7cdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0xe20000084008120, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 42 63 (.fork 32 16 47)))))),
    (0x8001040100010000, .force 41 61 (.force 5 53 (.force 45 33 (.force 3 2 (.force 15 10 (.fork 60 22 30))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1b000,
     True.intro⟩

public theorem win_200003_2100800 : Winning 30 0x200003 0x2100800 :=
  nodePacked 48 2 false
    [(0x7bfe7bde79ce73dc, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8400842084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2101000 : Winning 30 0x200003 0x2101000 :=
  nodePacked 51 2 false
    [(0x100d000c, .force 61 41 (.force 17 34 (.force 49 33 (.force 57 53 (.force 60 54 (.fork 63 42 62)))))),
    (0xfff4fff0ecc0eff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0xc00020000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 58 56 (.fork 53 48 49))))))),
    (0x3000301000000, .force 34 17 (.force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.fork 42 46 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2102000 : Winning 30 0x200003 0x2102000 :=
  nodePacked 37 2 false
    [(0x7bde7bdef9ce5bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20000000008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8401840104010000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2108000 : Winning 30 0x200003 0x2108000 :=
  nodePacked 32 2 false
    [(0xb0002110f0004, .force 41 61 (.force 42 63 (.force 40 43 (.force 44 36 (.force 38 35 (.force 46 34 (.fork 47 37 45))))))),
    (0xc00000008, .force 61 41 (.force 63 42 (.force 60 62 (.force 48 16 (.force 52 56 (.force 53 58 (.force 54 55 (.fork 57 49 51)))))))),
    (0xfff4fff0ecc07ff0, .force 48 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2140000 : Winning 30 0x200003 0x2140000 :=
  nodePacked 15 2 false
    [(0x7bdefbde79ca7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421042184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2400080 : Winning 30 0x200003 0x2400080 :=
  nodePacked 37 2 false
    [(0x7bde7bdf69967b5c, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421000004010420, .force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x8000840080008000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001200001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000201001000,
     True.intro⟩

public theorem win_200003_2402000 : Winning 30 0x200003 0x2402000 :=
  nodePacked 37 2 false
    [(0x7fde7bde69965bdc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x21000004008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))),
    (0x8000800180010000, .force 5 53 (.force 41 61 (.force 15 10 (.force 3 2 (.force 11 7 (.fork 26 48 56)))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001000001200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000001001200,
     True.intro⟩

public theorem win_200003_2440000 : Winning 30 0x200003 0x2440000 :=
  nodePacked 37 2 false
    [(0x7bde7bdea9927bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x421000000010420, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x8000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 42 47 63)))))),
    (0x840100000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7))))))),
    (0x8000000000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 3 2 (.force 15 10 (.force 11 7 (.fork 26 48 56)))))))]
    [19, 26, 28, 30] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_11001000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1011000000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_11000001001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_111000000001000,
     True.intro⟩

public theorem win_200003_2500000 : Winning 30 0x200003 0x2500000 :=
  nodePacked 37 2 false
    [(0x7bde7bdee9867bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x420000000008420, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 42 63 (.fork 32 16 47)))))),
    (0x8001800104010000, .force 5 53 (.force 61 41 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001000011000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000001011000,
     True.intro⟩

public theorem win_200003_2900000 : Winning 30 0x200003 0x2900000 :=
  nodePacked 48 2 false
    [(0xa000e110e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xfff4fff0ec40fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2c00000 : Winning 30 0x200003 0x2c00000 :=
  nodePacked 16 2 false
    [(0x7bde7bde61167fdc, .force 48 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420800008000020, .force 3 2 (.force 48 32 (.force 33 18 (.force 41 61 (.force 37 45 (.fork 26 15 31)))))),
    (0x80008000, .force 3 2 (.force 48 32 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))),
    (0x4000000, .force 32 48 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 17 49 (.fork 34 35 51))))))),
    (0x2100000000, .force 41 61 (.force 3 2 (.force 42 63 (.force 26 31 (.force 10 58 (.force 15 5 (.fork 11 7 56))))))),
    (0x40000000000, .force 41 61 (.force 48 32 (.force 26 31 (.force 37 15 (.force 33 45 (.fork 3 2 18)))))),
    (0x1000000000000, .force 3 2 (.force 26 31 (.force 41 61 (.force 11 56 (.force 42 63 (.force 15 7 (.fork 10 5 58)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200013_2000c00080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_2002022000000,
     True.intro⟩

public theorem win_200003_3000008 : Winning 30 0x200003 0x3000008 :=
  nodePacked 26 2 false
    [(0x73de7bde78de7ed4, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x40000000020, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0x800800080000100, .force 41 61 (.force 56 11 (.force 42 63 (.force 10 58 (.force 15 5 (.force 48 37 (.force 60 52 (.fork 40 20 43)))))))),
    (0x8000, .force 16 31 (.force 61 41 (.force 48 32 (.force 63 42 (.force 53 58 (.force 57 49 (.force 60 62 (.force 52 56 (.fork 54 51 55))))))))),
    (0x2100010000, .force 41 61 (.force 11 56 (.force 42 63 (.force 10 58 (.force 5 15 (.fork 9 8 13)))))),
    (0x421000000000000, .force 31 16 (.force 61 41 (.force 63 42 (.force 15 47 (.force 5 10 (.force 60 62 (.force 45 30 (.fork 13 9 29)))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_3100000 : Winning 30 0x200003 0x3100000 :=
  nodePacked 26 2 false
    [(0x7bfe7bde78ce7bdc, .force 16 31 (.force 42 63 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x8400842000008420, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 41 61 (.fork 22 30 60)))))),
    (0x1000180000000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 42 63 (.fork 10 5 58))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_b8,
     True.intro⟩

public theorem win_200003_3400000 : Winning 30 0x200003 0x3400000 :=
  nodePacked 37 2 false
    [(0x7bde7bdee0967bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x8420800000000420, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8000, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 42 63 (.fork 32 16 47)))))),
    (0x1000000010000, .force 41 61 (.force 33 45 (.force 17 49 (.force 42 63 (.force 32 47 (.fork 34 35 51)))))),
    (0x40100000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [19, 26, 27, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001010001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001000010001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1100010001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000011001000,
     True.intro⟩

public theorem win_200003_4000108 : Winning 30 0x200003 0x4000108 :=
  nodePacked 17 2 false
    [(0x7377bbbbd9ddeae4, .force 51 34 (.force 25 29 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x8c88444400001410, .force 49 33 (.force 25 29 (.force 41 61 (.force 9 57 (.fork 13 5 37))))),
    (0x22000000, .force 33 49 (.force 34 51 (.force 35 32 (.force 41 61 (.force 38 44 (.fork 42 46 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4002008 : Winning 30 0x200003 0x4002008 :=
  nodePacked 38 2 false
    [(0x7377bbbfd9ddcae4, .force 4 55 (.force 12 8 (.force 63 42 (.force 29 46 (.fork 25 17 51))))),
    (0x888000000021110, .force 41 61 (.force 35 44 (.force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.fork 34 33 46))))))),
    (0x400000020000400, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x8000440002000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 45 33 (.force 15 30 (.fork 5 10 53)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4100100 : Winning 30 0x200003 0x4100100 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xfff0fff1fbc0fef0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4102000 : Winning 30 0x200003 0x4102000 :=
  nodePacked 51 2 false
    [(0x7f77bbbbd9cdceec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080444022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4400100 : Winning 30 0x200003 0x4400100 :=
  nodePacked 25 2 false
    [(0x7777bbbb9999eeec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8888444400001010, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d000000800000,
     True.intro⟩

public theorem win_200003_4402000 : Winning 30 0x200003 0x4402000 :=
  nodePacked 25 2 false
    [(0x7733fbbb99998eac, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x888000000000110, .force 29 17 (.force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.fork 63 42 46)))))),
    (0x8000040000001040, .force 17 29 (.force 61 41 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x44004400024000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57)))))),
    (0x20000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b000000000040,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d000000000040,
     True.intro⟩

public theorem win_200003_6100000 : Winning 30 0x200003 0x6100000 :=
  nodePacked 48 2 false
    [(0x4000c, .force 32 16 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 17 49 (.fork 34 35 51))))))),
    (0xfff4fff0a080fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x110010000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 53 5 (.fork 63 42 58)))))),
    (0xa000c404a0000, .force 32 16 (.force 3 2 (.force 41 61 (.force 42 63 (.force 37 47 (.fork 33 18 45)))))),
    (0x200000000, .force 32 16 (.force 41 61 (.force 42 63 (.force 40 43 (.force 44 36 (.force 38 35 (.force 4 55 (.force 46 34 (.fork 47 37 45)))))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_22200020000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_222000020000,
     True.intro⟩

public theorem win_200003_7000000 : Winning 30 0x200003 0x7000000 :=
  nodePacked 27 2 false
    [(0x43fff1fff00ffaf0, .force 41 61 (.force 3 2 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xc000c0000000500, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 31 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))))))),
    (0x3000000000100000, .force 3 2 (.force 63 42 (.force 23 43 (.force 19 31 (.force 51 35 (.force 39 15 (.fork 55 7 59))))))),
    (0xc00000, .force 3 2 (.force 41 61 (.force 42 63 (.force 43 40 (.force 11 59 (.force 15 7 (.force 5 10 (.force 37 53 (.force 47 32 (.fork 39 35 51))))))))))]
    [2, 3, 41, 63] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_220801_20008088,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_220801_2008088,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_220801_8000000008088,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_220801_40000008088,
     True.intro⟩

public theorem win_200003_8000044 : Winning 30 0x200003 0x8000044 :=
  nodePacked 10 3 false
    [(0x7bfefbde73de7b08, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x8401040184010090, .force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x2000000020, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.fork 40 20 43)))))))),
    (0x8000, .force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 8 9 (.force 12 4 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.fork 25 51 59)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000048 : Winning 30 0x200003 0x8000048 :=
  nodePacked 12 2 false
    [(0x7777bbbbf0ddeea4, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888000007020110, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 15 14 (.fork 5 9 10)))))),
    (0x404400000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000040000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.force 17 49 (.fork 51 25 34)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000084 : Winning 30 0x200003 0x8000084 :=
  nodePacked 37 3 false
    [(0xdfdddddfd5dddd58, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220022022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000088 : Winning 30 0x200003 0x8000088 :=
  nodePacked 15 2 false
    [(0x7fde7bde73de7b54, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x20002000000420, .force 61 41 (.force 63 42 (.force 60 62 (.force 45 30 (.force 29 13 (.force 46 12 (.fork 47 31 44))))))),
    (0x8001840184010000, .force 41 61 (.force 5 10 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000108 : Winning 30 0x200003 0x8000108 :=
  nodePacked 37 2 false
    [(0xdfddddddd5dddcd4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000204 : Winning 30 0x200003 0x8000204 :=
  nodePacked 37 3 false
    [(0xddddfdddd5ddddd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2202020222022000, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000208 : Winning 30 0x200003 0x8000208 :=
  nodePacked 12 2 false
    [(0x7f77bbbbd5dde0e4, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x88000000020d10, .force 61 41 (.force 63 42 (.force 29 46 (.force 45 13 (.force 60 62 (.force 28 44 (.fork 30 15 31))))))),
    (0x8000040002000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 45 33 (.force 15 30 (.fork 5 10 53))))))))))),
    (0x404420000000, .force 61 41 (.force 63 42 (.force 60 62 (.force 40 20 (.force 44 28 (.force 8 4 (.force 24 56 (.fork 36 32 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000804 : Winning 30 0x200003 0x8000804 :=
  nodePacked 25 3 false
    [(0xd5fdf5ddd5ddd5d8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 41 61 (.force 42 63 (.force 8 59 (.force 43 40 (.force 12 4 (.force 51 38 (.force 57 9 (.force 60 54 (.force 28 44 (.fork 22 3 19))))))))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20808800000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20088800000000,
     True.intro⟩

public theorem win_200003_8000808 : Winning 30 0x200003 0x8000808 :=
  nodePacked 15 2 false
    [(0x73fef3de735e73d4, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000000420, .force 61 41 (.force 63 42 (.force 60 62 (.force 45 30 (.force 29 13 (.force 46 12 (.fork 47 31 44))))))),
    (0x8401040184810000, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_80008000808,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_800000008000808,
     True.intro⟩

end TicTacToe.Qubic
