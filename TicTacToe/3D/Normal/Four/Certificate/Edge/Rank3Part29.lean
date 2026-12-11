module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_808400000 : Winning 30 0x200003 0x808400000 :=
  nodePacked 37 2 false
    [(0x7bde7bd7739e7bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 3 2 (.fork 33 18 45)))))),
    (0x8401840084018400, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_820000008 : Winning 30 0x200003 0x820000008 :=
  nodePacked 37 2 false
    [(0x7bd67bd6dbd67bd4, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 45 33 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [19, 51] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e000000100,
     True.intro⟩

public theorem win_200003_820100000 : Winning 30 0x200003 0x820100000 :=
  nodePacked 37 2 false
    [(0xdfddddd5ddcddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_820400000 : Winning 30 0x200003 0x820400000 :=
  nodePacked 37 2 false
    [(0xddddddd5dd9ddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_880000004 : Winning 30 0x200003 0x880000004 :=
  nodePacked 25 3 false
    [(0xddddfdd55dddddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_880000008 : Winning 30 0x200003 0x880000008 :=
  nodePacked 51 2 false
    [(0x7777fbb05dddeee4, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044000001110, .force 17 34 (.force 25 29 (.force 41 61 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x722020000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_880100000 : Winning 30 0x200003 0x880100000 :=
  nodePacked 25 2 false
    [(0xddddfdd55dcddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_880400000 : Winning 30 0x200003 0x880400000 :=
  nodePacked 25 2 false
    [(0xc088444400001114, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x3f77bbb35d9deee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000002008 : Winning 30 0x200003 0x1000002008 :=
  nodePacked 37 2 false
    [(0x7bde7bcf7bde5bd4, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x420000084018420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))),
    (0x8000840000000000, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))),
    (0x1000000000000, .force 53 5 (.force 61 41 (.force 57 49 (.force 63 42 (.force 60 62 (.force 40 20 (.force 51 54 (.force 17 34 (.force 25 29 (.force 55 59 (.fork 38 4 12)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000008004 : Winning 30 0x200003 0x1000008004 :=
  nodePacked 25 3 false
    [(0xddddfdcddddd5dd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 59 8 (.force 56 58 (.force 11 26 (.fork 43 27 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000008008 : Winning 30 0x200003 0x1000008008 :=
  nodePacked 25 2 false
    [(0xddddfdcddddd5554, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 59 8 (.force 56 58 (.force 11 26 (.fork 43 27 40)))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7010000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e010000000,
     True.intro⟩

public theorem win_200003_1000102000 : Winning 30 0x200003 0x1000102000 :=
  nodePacked 4 2 false
    [(0x7777bbabfdcdceec, .force 12 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x8800400000000100, .force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.force 60 22 (.force 51 19 (.force 17 34 (.force 57 54 (.fork 25 9 12))))))))),
    (0x1000, .force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.force 60 22 (.force 51 19 (.force 17 34 (.force 57 54 (.fork 25 9 29))))))))),
    (0x88044402020000, .force 12 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 11 15 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000108000 : Winning 30 0x200003 0x1000108000 :=
  nodePacked 4 2 false
    [(0x7777bbabfdcd6eec, .force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x1100, .force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))),
    (0x8808440402020000, .force 41 61 (.force 38 55 (.force 44 35 (.force 12 8 (.force 3 2 (.fork 60 22 28)))))),
    (0x80004000000000, .force 3 2 (.force 41 61 (.force 12 8 (.force 9 6 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000402000 : Winning 30 0x200003 0x1000402000 :=
  nodePacked 37 2 false
    [(0x7fde7bce7b9e5bdc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x21000084018420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))),
    (0x8000800100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 15 10 (.force 11 7 (.fork 26 48 56))))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000408000 : Winning 30 0x200003 0x1000408000 :=
  nodePacked 25 2 false
    [(0xddfdddcddd9d5ddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1002000008 : Winning 30 0x200003 0x1002000008 :=
  nodePacked 37 2 false
    [(0x73de7bcf79de7ad4, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0xc21000004010520, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x80008000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 42 63 (.fork 32 35 47)))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 15 10 (.force 12 14 (.force 26 48 (.force 31 16 (.force 63 47 (.force 29 46 (.fork 61 41 45))))))))),
    (0x8000800000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.force 15 10 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1002100000 : Winning 30 0x200003 0x1002100000 :=
  nodePacked 37 2 false
    [(0x7bce7bcef9ce7bcc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x420000004008420, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 42 63 (.fork 32 16 47)))))),
    (0x8001840100010000, .force 61 41 (.force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))))]
    [4, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b1000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d1000,
     True.intro⟩

public theorem win_200003_1002400000 : Winning 30 0x200003 0x1002400000 :=
  nodePacked 37 2 false
    [(0x7bde7bcee9967bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x401000004010420, .force 41 61 (.force 33 45 (.force 17 49 (.force 42 63 (.force 32 47 (.fork 34 35 51)))))),
    (0x8020800000008000, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))),
    (0x40100000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001000081000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000001081000,
     True.intro⟩

public theorem win_200003_1008000004 : Winning 30 0x200003 0x1008000004 :=
  nodePacked 37 3 false
    [(0xdfddddcfd5ddddd8, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220022022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1008000008 : Winning 30 0x200003 0x1008000008 :=
  nodePacked 37 2 false
    [(0xdfddddcdd5ddddd4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1008100000 : Winning 30 0x200003 0x1008100000 :=
  nodePacked 4 2 false
    [(0x7777bbafd5cdeeec, .force 63 42 (.force 12 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x800000022001100, .force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))),
    (0x8088444000020000, .force 12 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1008400000 : Winning 30 0x200003 0x1008400000 :=
  nodePacked 37 2 false
    [(0xddddddcfd59ddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 3 2 (.fork 33 18 45)))))),
    (0x2202220022022200, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1020000008 : Winning 30 0x200003 0x1020000008 :=
  nodePacked 37 2 false
    [(0x7bde7bcedbde7bd4, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1020100000 : Winning 30 0x200003 0x1020100000 :=
  nodePacked 4 2 false
    [(0x7f77bbabddcdeeec, .force 12 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x40000001100, .force 3 2 (.force 41 61 (.force 22 60 (.force 38 55 (.force 6 54 (.force 7 5 (.force 11 15 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))))))),
    (0x8088404402020000, .force 3 2 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1020400000 : Winning 30 0x200003 0x1020400000 :=
  nodePacked 37 2 false
    [(0xddddddcddd9ddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1080000004 : Winning 30 0x200003 0x1080000004 :=
  nodePacked 25 3 false
    [(0xdfddddcf5dddddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1080000008 : Winning 30 0x200003 0x1080000008 :=
  nodePacked 25 2 false
    [(0x7f77bbab5dddeee4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444400001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1080100000 : Winning 30 0x200003 0x1080100000 :=
  nodePacked 4 2 false
    [(0x7f77bbaf5dcdeeec, .force 12 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x400022021100, .force 2 3 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 5 7 (.fork 10 14 15))))))),
    (0x8088044000000000, .force 3 2 (.force 12 8 (.force 9 6 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1080400000 : Winning 30 0x200003 0x1080400000 :=
  nodePacked 25 2 false
    [(0xc088444000001114, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3f77bbaf5d9deee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000002008 : Winning 30 0x200003 0x2000002008 :=
  nodePacked 25 2 false
    [(0x7f773b9addddcee4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x88c04500021010, .force 42 63 (.force 41 61 (.force 43 40 (.force 59 8 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0x100, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 48 50 (.force 36 24 (.force 32 16 (.force 40 44 (.fork 41 43 61))))))))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 61 41 57))))))))),
    (0x8000000000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 12 38 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000102000 : Winning 30 0x200003 0x2000102000 :=
  nodePacked 25 2 false
    [(0x7f773b9eddcdceec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x88000000000110, .force 29 17 (.force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.fork 63 42 46)))))),
    (0x8000040000001000, .force 61 41 (.force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))),
    (0xc04120020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000108000 : Winning 30 0x200003 0x2000108000 :=
  nodePacked 48 2 false
    [(0x1000c, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0xfff4ffd0eec07ff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000e110e0000, .force 3 2 (.force 41 61 (.force 60 22 (.force 16 32 (.force 26 31 (.fork 56 11 52)))))),
    (0x100000000, .force 61 41 (.force 3 2 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000402000 : Winning 30 0x200003 0x2000402000 :=
  nodePacked 25 2 false
    [(0xf104f000f000c, .force 42 63 (.force 59 8 (.force 41 61 (.force 57 9 (.force 43 40 (.force 11 27 (.fork 56 26 58))))))),
    (0xcfe0ed90dd90df70, .force 17 29 (.force 61 41 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x3000020020000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 24 27 36))))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1001000001040,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000001001040,
     True.intro⟩

public theorem win_200003_2002002000 : Winning 30 0x200003 0x2002002000 :=
  nodePacked 49 2 false
    [(0x4, .force 17 33 (.force 41 61 (.force 34 51 (.force 42 63 (.force 40 43 (.force 60 20 (.force 38 46 (.force 44 35 (.force 36 32 (.force 12 28 (.fork 4 8 55))))))))))),
    (0x1010090030580088, .force 17 33 (.force 51 34 (.force 48 50 (.force 63 42 (.force 53 58 (.fork 61 41 57)))))),
    (0x4fedd0dfcd87df70, .force 41 61 (.force 3 2 (.force 60 22 (.force 42 63 (.fork 40 20 43))))),
    (0x2000220000000000, .force 33 17 (.force 3 2 (.force 48 18 (.force 16 32 (.force 31 26 (.force 63 42 (.force 47 15 (.force 43 23 (.force 35 39 (.fork 51 19 50)))))))))),
    (0x40000000000, .force 17 33 (.force 41 61 (.force 3 2 (.force 51 34 (.force 35 19 (.force 22 60 (.force 20 23 (.force 38 44 (.force 4 55 (.force 6 54 (.fork 12 8 9))))))))))),
    (0x8000000000000000, .force 33 17 (.force 41 61 (.force 3 2 (.force 48 18 (.force 16 32 (.force 60 22 (.force 20 40 (.force 26 31 (.fork 56 11 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2002100000 : Winning 30 0x200003 0x2002100000 :=
  nodePacked 15 2 false
    [(0x1304, .force 10 5 (.force 41 61 (.force 42 63 (.force 26 58 (.force 56 11 (.force 16 31 (.force 48 32 (.force 60 52 (.force 22 3 (.fork 30 18 45)))))))))),
    (0x10001000000cf8, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 46 44 (.fork 29 12 13))))))),
    (0xffedffcffdcf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_2002102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_2002002100000,
     True.intro⟩

public theorem win_200003_2004100000 : Winning 30 0x200003 0x2004100000 :=
  nodePacked 25 2 false
    [(0x77f6bb9bd9cd6eec, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x1110, .force 17 29 (.force 49 33 (.force 41 61 (.force 9 57 (.force 3 2 (.force 51 34 (.force 22 60 (.fork 19 28 35)))))))),
    (0x8800440420020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x8004000000000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 42 63 (.fork 8 4 59))))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8004000011000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000002011000,
     True.intro⟩

public theorem win_200003_2008000008 : Winning 30 0x200003 0x2008000008 :=
  nodePacked 25 2 false
    [(0x7777bb9bd5ddeda4, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x404420021050, .force 41 61 (.force 9 57 (.force 42 63 (.force 43 40 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))),
    (0x888000000000200, .force 29 17 (.force 61 41 (.force 45 13 (.force 63 42 (.force 12 46 (.force 4 8 (.force 60 62 (.force 28 44 (.fork 30 15 31))))))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 61 41 57))))))))),
    (0x8000000000000000, .force 17 29 (.force 49 33 (.force 41 61 (.force 9 57 (.force 51 34 (.force 12 38 (.force 8 4 (.force 10 11 (.fork 5 13 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2008100000 : Winning 30 0x200003 0x2008100000 :=
  nodePacked 12 2 false
    [(0x7777bb9bf5cdeeec, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x800000000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8088444402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2008400000 : Winning 30 0x200003 0x2008400000 :=
  nodePacked 25 2 false
    [(0x7767bb9bd59def6c, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8800004000001010, .force 17 29 (.force 61 41 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))),
    (0x88400420020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 42 63 (.fork 8 4 59)))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 41 61 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19)))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1001800001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000801001000,
     True.intro⟩

public theorem win_200003_2020000008 : Winning 30 0x200003 0x2020000008 :=
  nodePacked 12 2 false
    [(0x7777b39bdd5deee4, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x88000002800100, .force 61 41 (.force 63 42 (.force 60 62 (.force 40 20 (.force 44 28 (.force 32 36 (.force 16 48 (.force 31 26 (.force 15 47 (.force 13 14 (.fork 5 9 10))))))))))),
    (0x404400020000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))),
    (0x800040000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x8000080000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23)))))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_2000801002,
     True.intro⟩

public theorem win_200003_2020100000 : Winning 30 0x200003 0x2020100000 :=
  nodePacked 12 2 false
    [(0x7777bb9bddcdeeec, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 51 25 (.fork 35 19 44))))))),
    (0x8888444402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2020400000 : Winning 30 0x200003 0x2020400000 :=
  nodePacked 12 2 false
    [(0x7767bb9bdd9dee6c, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25)))))))),
    (0x8888400402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x4000000000, .force 8 4 (.force 3 2 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.fork 3 2 6))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_2002802000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_2002002800000,
     True.intro⟩

public theorem win_200003_2080000008 : Winning 30 0x200003 0x2080000008 :=
  nodePacked 51 2 false
    [(0x77777b9a5dddeee4, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x4422021110, .force 61 41 (.force 63 42 (.force 60 62 (.force 57 54 (.force 59 55 (.force 58 56 (.fork 53 48 49))))))),
    (0x8880800100000000, .force 17 34 (.force 25 29 (.force 41 61 (.force 9 57 (.force 12 38 (.force 8 4 (.force 10 11 (.fork 5 13 15)))))))),
    (0x40000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 61 41 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2080100000 : Winning 30 0x200003 0x2080100000 :=
  nodePacked 12 2 false
    [(0x7777bb9f5dcdeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2080400000 : Winning 30 0x200003 0x2080400000 :=
  nodePacked 25 2 false
    [(0x7767bb9b0d9def6c, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x404470021010, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15)))))),
    (0x88040000000000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))),
    (0x8800000000000000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1001400001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000401001000,
     True.intro⟩

public theorem win_200003_4000002008 : Winning 30 0x200003 0x4000002008 :=
  nodePacked 37 2 false
    [(0x7bde3b9b7bde5bd4, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x8400, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 63 42 58))))))),
    (0x400c00484010000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x1000000000000, .force 5 53 (.force 61 41 (.force 15 10 (.force 63 42 (.force 60 62 (.force 31 47 (.force 30 45 (.force 29 28 (.force 17 25 (.force 33 49 (.force 26 16 (.force 22 18 (.fork 20 23 40))))))))))))),
    (0x8000000000000000, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000008004 : Winning 30 0x200003 0x4000008004 :=
  nodePacked 25 3 false
    [(0xddfddd9ddddd5dd8, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202220022020, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27))))))),
    (0x200020000000200, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 63 42 (.force 48 58 (.fork 51 34 50))))))),
    (0x2000000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 51 34 (.force 42 63 (.force 8 59 (.force 40 43 (.force 56 24 (.fork 11 10 26)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000008008 : Winning 30 0x200003 0x4000008008 :=
  nodePacked 25 2 false
    [(0xddddfd9ddddd5554, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x22002220022020, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 57 9 (.fork 56 26 58))))))),
    (0x2200020000000200, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 63 (.fork 37 13 47)))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000007000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_100000e000000000,
     True.intro⟩

public theorem win_200003_4000102000 : Winning 30 0x200003 0x4000102000 :=
  nodePacked 48 2 false
    [(0x7bfe7b9e7bce5bdc, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8400842084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 41 45 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000108000 : Winning 30 0x200003 0x4000108000 :=
  nodePacked 37 2 false
    [(0xdddddd9fddcd5ddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x222000002020220, .force 3 2 (.force 42 63 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))),
    (0x2000220020002000, .force 53 5 (.force 3 2 (.force 63 42 (.force 43 23 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000402000 : Winning 30 0x200003 0x4000402000 :=
  nodePacked 37 2 false
    [(0x7f9e7b9e7b9e5b9c, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000004000420, .force 41 61 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))),
    (0x8000, .force 61 41 (.force 3 2 (.force 53 5 (.force 49 57 (.force 33 17 (.force 48 18 (.fork 63 42 58))))))),
    (0x1800180010000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7))))))),
    (0x8000000000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 15 10 (.force 11 7 (.fork 26 48 56)))))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b000000000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d000000000200,
     True.intro⟩

public theorem win_200003_4000408000 : Winning 30 0x200003 0x4000408000 :=
  nodePacked 25 2 false
    [(0xddbddd9ddd9d5d9c, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202220022020, .force 3 2 (.force 41 61 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 9 6 57)))))),
    (0x2200020000000200, .force 17 29 (.force 51 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1011004000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1101004000000000,
     True.intro⟩

public theorem win_200003_4020000008 : Winning 30 0x200003 0x4020000008 :=
  nodePacked 37 2 false
    [(0x7bda7b9edbde3bd4, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x840584010401c400, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4020100000 : Winning 30 0x200003 0x4020100000 :=
  nodePacked 37 2 false
    [(0xdddddd9dddcddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4020400000 : Winning 30 0x200003 0x4020400000 :=
  nodePacked 37 2 false
    [(0x7b9e7b9f5b9e7b9c, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8401840084018400, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b000000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d000000000100,
     True.intro⟩

public theorem win_200003_4080000004 : Winning 30 0x200003 0x4080000004 :=
  nodePacked 37 3 false
    [(0xdfdddd9d5dddddd8, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 48 18 (.fork 32 16 47)))))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4080000008 : Winning 30 0x200003 0x4080000008 :=
  nodePacked 37 2 false
    [(0xdfdddd9d5dddddd4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 42 63 (.fork 32 35 47)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000000, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.force 5 9 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4080100000 : Winning 30 0x200003 0x4080100000 :=
  nodePacked 37 2 false
    [(0xdfdddd9d5dcddddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))),
    (0x2002220222022200, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4080400000 : Winning 30 0x200003 0x4080400000 :=
  nodePacked 37 2 false
    [(0x7b9e7b9e7b9e7b9c, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x8401840104018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b010000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d010000000000,
     True.intro⟩

public theorem win_200003_8000001004 : Winning 30 0x200003 0x8000001004 :=
  nodePacked 37 3 false
    [(0xdfdddd5dddddcdd8, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 43 40 (.force 33 45 (.force 34 35 (.fork 17 49 51))))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000001008 : Winning 30 0x200003 0x8000001008 :=
  nodePacked 9 2 false
    [(0xddfdfd0dddddcdd4, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2000002020, .force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.force 11 10 (.force 56 26 (.fork 40 24 43))))))),
    (0x2202025222020000, .force 63 42 (.force 5 13 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000002008 : Winning 30 0x200003 0x8000002008 :=
  nodePacked 37 2 false
    [(0x7bdefb5e7bde5bd4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x420000000000420, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x1000184018000, .force 53 5 (.force 61 41 (.force 57 49 (.force 63 42 (.force 60 62 (.force 40 20 (.force 51 54 (.force 17 34 (.force 25 29 (.force 55 59 (.fork 38 4 12))))))))))),
    (0x8000040000000000, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000008004 : Winning 30 0x200003 0x8000008004 :=
  nodePacked 51 3 false
    [(0x7f773b3b7ddd6ee8, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8080c44080001110, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x400020000, .force 41 61 (.force 63 42 (.force 55 59 (.force 38 4 (.force 35 44 (.force 3 19 (.force 23 43 (.fork 22 20 60)))))))),
    (0x2000000, .force 61 41 (.force 17 34 (.force 49 33 (.force 57 53 (.force 60 54 (.fork 63 42 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000101000 : Winning 30 0x200003 0x8000101000 :=
  nodePacked 37 2 false
    [(0xddddfd5dddcdcddc, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202020222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
