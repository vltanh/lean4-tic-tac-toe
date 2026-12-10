module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_8001004 : Winning 30 0x200003 0x8001004 :=
  nodePacked 37 3 false
    [(0xdfddddddd5ddcdd8, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8001008 : Winning 30 0x200003 0x8001008 :=
  nodePacked 9 2 false
    [(0xddfdfdddd5ddcdd4, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2000002020, .force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.force 11 10 (.force 56 26 (.fork 40 24 43))))))),
    (0x2202020222020000, .force 63 42 (.force 5 13 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8002008 : Winning 30 0x200003 0x8002008 :=
  nodePacked 51 2 false
    [(0x7f77b3bbd55dcee4, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x404422821110, .force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 58 56 (.fork 53 48 49))))))),
    (0x80800c0000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 53 57 (.force 37 5 (.force 26 15 (.fork 16 31 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8008004 : Winning 30 0x200003 0x8008004 :=
  nodePacked 51 3 false
    [(0x7f773bbb55dd6ee8, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080c44080001110, .force 41 61 (.force 17 34 (.force 49 33 (.force 25 29 (.force 9 57 (.fork 13 5 37)))))),
    (0x400020000, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 57 54 (.force 25 9 (.force 12 38 (.fork 8 4 59)))))))),
    (0x22000000, .force 17 34 (.force 49 33 (.force 50 48 (.force 61 41 (.force 57 53 (.force 60 54 (.fork 63 42 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8008008 : Winning 30 0x200003 0x8008008 :=
  nodePacked 51 2 false
    [(0x77f7bbbbd5dd6664, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8800444000001110, .force 41 61 (.force 17 34 (.force 49 33 (.force 25 29 (.force 13 37 (.fork 9 5 57)))))),
    (0x422020000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8008000080008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8008800000008,
     True.intro⟩

public theorem win_200003_8040004 : Winning 30 0x200003 0x8040004 :=
  nodePacked 34 3 false
    [(0x7f77bbbbf0d0eee8, .force 51 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8080444005091110, .force 17 51 (.force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))),
    (0x8000002020000, .force 41 61 (.force 42 63 (.force 38 46 (.force 35 44 (.force 32 33 (.force 43 40 (.fork 47 37 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8040008 : Winning 30 0x200003 0x8040008 :=
  nodePacked 48 2 false
    [(0x7bdefbde73da7bd4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x2180018020, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0x420000004000400, .force 32 16 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 34 35 (.fork 17 49 51))))))),
    (0x40000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8080004 : Winning 30 0x200003 0x8080004 :=
  nodePacked 25 3 false
    [(0xddddfddd5555dfd8, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 43 40 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))))]
    [23, 31] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000b00000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000e00000000,
     True.intro⟩

public theorem win_200003_8100040 : Winning 30 0x200003 0x8100040 :=
  nodePacked 37 2 false
    [(0xdfddddddd5cddd9c, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8100080 : Winning 30 0x200003 0x8100080 :=
  nodePacked 37 2 false
    [(0xdfdddddfd5cddd5c, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220022022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8100100 : Winning 30 0x200003 0x8100100 :=
  nodePacked 37 2 false
    [(0xddddfdddd5cddedc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202020222022000, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8100200 : Winning 30 0x200003 0x8100200 :=
  nodePacked 48 2 false
    [(0x7bdefbde73ce79dc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8100800 : Winning 30 0x200003 0x8100800 :=
  nodePacked 37 2 false
    [(0xd7ddd5ddd5cdd5dc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b00000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_700000010000,
     True.intro⟩

public theorem win_200003_8101000 : Winning 30 0x200003 0x8101000 :=
  nodePacked 37 2 false
    [(0xdfddddddd5cdcddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8102000 : Winning 30 0x200003 0x8102000 :=
  nodePacked 48 2 false
    [(0x7bdefbde73ce5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8108000 : Winning 30 0x200003 0x8108000 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))),
    (0xfff0fff1f7c07ff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8140000 : Winning 30 0x200003 0x8140000 :=
  nodePacked 25 2 false
    [(0xddddfdddd5c9dddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8180000 : Winning 30 0x200003 0x8180000 :=
  nodePacked 31 2 false
    [(0x7bde7bde73c67bdc, .force 63 42 (.force 15 47 (.force 5 10 (.force 37 53 (.fork 26 16 48))))),
    (0x421002100000420, .force 26 16 (.force 3 2 (.force 63 42 (.force 23 43 (.force 41 61 (.force 11 56 (.fork 15 7 47))))))),
    (0x8000, .force 16 26 (.force 3 2 (.force 61 41 (.force 48 32 (.force 63 42 (.force 33 18 (.force 49 17 (.fork 53 57 58)))))))),
    (0x4010000, .force 61 41 (.force 63 42 (.force 15 47 (.force 60 62 (.force 45 30 (.force 13 29 (.fork 5 9 10))))))),
    (0x8000840000000000, .force 26 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8400040 : Winning 30 0x200003 0x8400040 :=
  nodePacked 38 2 false
    [(0x7777bbbbf59deeac, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x880000002000110, .force 42 63 (.force 3 2 (.force 41 61 (.force 35 44 (.force 34 46 (.fork 51 17 19)))))),
    (0x1000, .force 3 2 (.force 41 61 (.force 42 63 (.force 35 44 (.force 51 19 (.fork 34 17 46)))))),
    (0x8400400020000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))),
    (0x8000040000000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 45 33 (.force 15 30 (.fork 5 10 53)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8400080 : Winning 30 0x200003 0x8400080 :=
  nodePacked 37 2 false
    [(0xdfddddddd59ddd5c, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8400100 : Winning 30 0x200003 0x8400100 :=
  nodePacked 37 2 false
    [(0x7fde7bde739e7adc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 3 2 (.fork 33 18 45)))))),
    (0x8001840184018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8400200 : Winning 30 0x200003 0x8400200 :=
  nodePacked 37 2 false
    [(0x7fde7bde739e79dc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 3 2 (.fork 33 18 45)))))),
    (0x8001840184018400, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8400800 : Winning 30 0x200003 0x8400800 :=
  nodePacked 25 2 false
    [(0x77b7f3bbd59de6ac, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x8048044400001150, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1808800000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1088800000000,
     True.intro⟩

public theorem win_200003_8401000 : Winning 30 0x200003 0x8401000 :=
  nodePacked 37 2 false
    [(0xdfddddddd59dcddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8402000 : Winning 30 0x200003 0x8402000 :=
  nodePacked 37 2 false
    [(0x7fde7bde739e5bdc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x21000004008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))),
    (0x8000800180010000, .force 5 53 (.force 41 61 (.force 15 10 (.force 3 2 (.force 11 7 (.fork 26 48 56)))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8408000 : Winning 30 0x200003 0x8408000 :=
  nodePacked 51 2 false
    [(0x77b7bbbbd59d6eac, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8840444000001150, .force 2 3 (.force 41 61 (.force 17 34 (.force 49 33 (.force 25 29 (.force 9 57 (.fork 13 5 37))))))),
    (0x422020000, .force 2 3 (.force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8440000 : Winning 30 0x200003 0x8440000 :=
  nodePacked 26 2 false
    [(0x7bdefbde73127bdc, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x21000000000420, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x8000, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 63))))))),
    (0x8400000180890000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.fork 5 10 53)))))),
    (0x2000000000, .force 42 63 (.force 3 2 (.force 41 61 (.force 11 56 (.force 10 58 (.fork 15 5 7)))))),
    (0x40000000000, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 29 45 (.fork 25 17 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8480000 : Winning 30 0x200003 0x8480000 :=
  nodePacked 25 2 false
    [(0xddfddddd5515dddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [23, 31] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000b00000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000e00000000,
     True.intro⟩

public theorem win_200003_8800004 : Winning 30 0x200003 0x8800004 :=
  nodePacked 25 3 false
    [(0xdfdddddf5555ddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 43 40 (.force 8 59 (.force 10 11 (.fork 5 13 15)))))))]
    [19, 31] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000b00000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000d00000000,
     True.intro⟩

public theorem win_200003_8880000 : Winning 30 0x200003 0x8880000 :=
  nodePacked 31 2 false
    [(0x7fde7bdf73507bdc, .force 26 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x21802004078420, .force 3 2 (.force 41 61 (.force 60 22 (.force 42 63 (.fork 40 20 43))))),
    (0x8000040000000000, .force 26 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8900000 : Winning 30 0x200003 0x8900000 :=
  nodePacked 31 2 false
    [(0x7fde7bdf624e7bdc, .force 26 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x21002000000420, .force 3 2 (.force 41 61 (.force 63 42 (.force 26 16 (.force 11 56 (.fork 15 7 47)))))),
    (0x8000840000008000, .force 16 26 (.force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 41 61 (.force 37 45 (.force 5 53 (.fork 13 9 25))))))))),
    (0x15010000, .force 61 41 (.force 63 42 (.force 15 47 (.force 60 62 (.force 45 30 (.force 13 29 (.fork 5 9 10)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8c00000 : Winning 30 0x200003 0x8c00000 :=
  nodePacked 25 2 false
    [(0xddfddddd5515dddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [19, 31] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000b00000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000d00000000,
     True.intro⟩

public theorem win_200003_a000008 : Winning 30 0x200003 0xa000008 :=
  nodePacked 26 2 false
    [(0x7bd67b5e71567754, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8020, .force 16 31 (.force 61 41 (.force 48 32 (.force 63 42 (.force 53 58 (.force 57 49 (.force 60 62 (.force 52 56 (.fork 54 51 55))))))))),
    (0x880a180090080, .force 41 61 (.force 11 56 (.force 42 63 (.force 10 58 (.force 9 8 (.fork 5 13 15)))))),
    (0x421000000800800, .force 31 16 (.force 61 41 (.force 63 42 (.force 15 47 (.force 5 10 (.force 60 62 (.force 45 30 (.fork 13 9 29)))))))),
    (0x40000000000, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 53 5 (.force 57 49 (.force 63 58 (.force 60 62 (.force 52 56 (.fork 54 51 55)))))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_a100000 : Winning 30 0x200003 0xa100000 :=
  nodePacked 26 2 false
    [(0x7bdcfbde71ce5bdc, .force 42 63 (.force 10 58 (.force 15 5 (.force 48 37 (.fork 16 31 32))))),
    (0x842204200000a420, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 41 61 (.fork 22 30 60)))))),
    (0x1000180010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 42 63 (.fork 10 5 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_b000000 : Winning 30 0x200003 0xb000000 :=
  nodePacked 26 2 false
    [(0x30000b001058000c, .force 42 63 (.force 10 58 (.force 15 5 (.force 48 37 (.fork 16 31 32))))),
    (0x4ffff0ffe087fff0, .force 41 61 (.force 3 2 (.force 60 22 (.force 42 63 (.fork 40 20 43))))),
    (0x8000040000000000, .force 41 61 (.force 16 31 (.force 3 2 (.force 11 56 (.force 15 7 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_e000000 : Winning 30 0x200003 0xe000000 :=
  nodePacked 24 2 false
    [(0x404c0004, .force 41 61 (.force 42 63 (.force 40 43 (.force 8 56 (.force 12 4 (.force 36 48 (.force 44 32 (.fork 60 20 28)))))))),
    (0x4ffff0ffa083fff0, .force 3 2 (.force 41 61 (.force 60 22 (.force 42 63 (.fork 40 20 43))))),
    (0x100000, .force 41 61 (.force 3 2 (.force 42 63 (.force 40 43 (.force 8 56 (.force 12 4 (.force 36 48 (.force 44 32 (.fork 60 22 28))))))))),
    (0x10000000, .force 41 61 (.force 3 2 (.force 42 63 (.force 40 43 (.force 8 56 (.force 12 4 (.force 36 48 (.force 44 32 (.fork 60 20 22))))))))),
    (0x50000000000, .force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 16 28 (.force 48 32 (.force 33 18 (.force 49 17 (.force 37 45 (.force 52 7 (.fork 36 4 12))))))))))),
    (0x8000080000000000, .force 41 61 (.force 3 2 (.force 60 22 (.force 20 40 (.force 28 16 (.force 12 44 (.force 4 8 (.fork 36 48 52))))))))]
    [3, 41, 60, 61] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210041_41004000400000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210041_40004004400000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210041_40004000408000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210041_40004080400000,
     True.intro⟩

public theorem win_200003_20000048 : Winning 30 0x200003 0x20000048 :=
  nodePacked 12 2 false
    [(0x7777bbbbddddeea4, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888000002000100, .force 61 41 (.force 63 42 (.force 60 62 (.force 40 20 (.force 44 28 (.force 32 36 (.force 16 48 (.force 31 26 (.force 15 47 (.force 13 14 (.fork 5 9 10))))))))))),
    (0x404400020000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))),
    (0x8000040000000000, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 5 53 (.force 13 9 (.fork 25 49 51)))))))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_801202,
     True.intro⟩

public theorem win_200003_20000088 : Winning 30 0x200003 0x20000088 :=
  nodePacked 37 2 false
    [(0x7bde7bdf5bde7354, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000000020, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8401840084010400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [11, 15] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_202200000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_22200000100,
     True.intro⟩

public theorem win_200003_20000108 : Winning 30 0x200003 0x20000108 :=
  nodePacked 37 2 false
    [(0x7bde7bdedbde70d4, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000e20, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8401840104018000, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000208 : Winning 30 0x200003 0x20000208 :=
  nodePacked 12 2 false
    [(0x7777b3bbdd5de0e4, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x888404400820c00, .force 8 4 (.force 61 41 (.force 63 42 (.force 60 62 (.force 40 20 (.force 44 28 (.force 36 32 (.fork 24 48 56)))))))),
    (0x40002000000, .force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 52 36 (.force 22 23 (.force 6 54 (.fork 7 5 37)))))))))),
    (0x8000080000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23)))))))))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_801042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_801044,
     True.intro⟩

public theorem win_200003_20000808 : Winning 30 0x200003 0x20000808 :=
  nodePacked 37 2 false
    [(0x7bdefbde5bde7354, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000420, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8401040184010000, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [7, 15] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_202200000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_222000000100,
     True.intro⟩

public theorem win_200003_20002008 : Winning 30 0x200003 0x20002008 :=
  nodePacked 48 2 false
    [(0x5bdedbde5bde5bd4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x202180018020, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0x420000004000400, .force 61 41 (.force 63 42 (.force 32 16 (.force 60 62 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52)))))))),
    (0x40000000000, .force 61 41 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))))]
    [61, 63] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_8030000000001000,
     True.intro⟩

public theorem win_200003_20008008 : Winning 30 0x200003 0x20008008 :=
  nodePacked 37 2 false
    [(0xdfdddddddddd4514, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x22000002022260, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x200001000, .force 63 42 (.force 61 41 (.force 60 62 (.force 40 20 (.force 53 5 (.force 48 58 (.force 52 56 (.force 54 55 (.fork 57 49 51))))))))),
    (0x2000200000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63))))))))]
    [7, 11, 41] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_22200000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_222000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_22000008100,
     True.intro⟩

public theorem win_200003_20040008 : Winning 30 0x200003 0x20040008 :=
  nodePacked 48 2 false
    [(0x7bdefbde5bda7bd4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x2180018020, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0x420000004000400, .force 41 61 (.force 42 63 (.force 43 40 (.force 32 16 (.force 47 37 (.force 35 39 (.force 38 44 (.fork 34 33 46)))))))),
    (0x40000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080008 : Winning 30 0x200003 0x20080008 :=
  nodePacked 37 2 false
    [(0x7bd6fbd65bd67bd4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000020, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8401040184018400, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [35, 51] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_7000000100,
     True.intro⟩

public theorem win_200003_20100008 : Winning 30 0x200003 0x20100008 :=
  nodePacked 37 2 false
    [(0x7bde7bdf5bce7bd4, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000000020, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8401840084018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100040 : Winning 30 0x200003 0x20100040 :=
  nodePacked 48 2 false
    [(0x7bdefbde0bce7f9c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x84200420d4008020, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100080 : Winning 30 0x200003 0x20100080 :=
  nodePacked 37 2 false
    [(0xdfddddddddcddd5c, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100100 : Winning 30 0x200003 0x20100100 :=
  nodePacked 37 2 false
    [(0x73defbde59ce7edc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000002000020, .force 41 61 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))),
    (0x8c01040184018000, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100200 : Winning 30 0x200003 0x20100200 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xfff0fff0dfc8fdf0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100800 : Winning 30 0x200003 0x20100800 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xfff0fff0dfc8f7f0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20101000 : Winning 30 0x200003 0x20101000 :=
  nodePacked 5 2 false
    [(0x7bde7bdf5bce6bdc, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x401840084018400, .force 37 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20002000000000, .force 41 61 (.force 3 2 (.force 15 10 (.force 63 42 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_40002010100,
     True.intro⟩

public theorem win_200003_20102000 : Winning 30 0x200003 0x20102000 :=
  nodePacked 17 2 false
    [(0x9110d000c, .force 49 33 (.force 61 41 (.force 53 57 (.force 63 42 (.force 48 58 (.fork 51 34 50)))))),
    (0xdff0dff0cec0dff0, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x3000200000000, .force 3 2 (.force 51 34 (.force 63 42 (.force 55 59 (.force 35 19 (.force 38 4 (.fork 41 44 61))))))),
    (0xc000400000000, .force 2 3 (.force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))))))),
    (0x200000000000, .force 61 41 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_10444,
     True.intro⟩

public theorem win_200003_20108000 : Winning 30 0x200003 0x20108000 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xfff0fff1dfc07ff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20140000 : Winning 30 0x200003 0x20140000 :=
  nodePacked 15 2 false
    [(0x7bde7bdf5bca7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.fork 16 31 32)))))),
    (0x8421842084010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20180000 : Winning 30 0x200003 0x20180000 :=
  nodePacked 48 2 false
    [(0x7bdefbde5bc67bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0x8420042084008420, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20400008 : Winning 30 0x200003 0x20400008 :=
  nodePacked 37 2 false
    [(0xdddddddddd9dcd94, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x2202200202023240, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1002000008100,
     True.intro⟩

public theorem win_200003_20400040 : Winning 30 0x200003 0x20400040 :=
  nodePacked 38 2 false
    [(0x7777bbbbdd9deeac, .force 4 55 (.force 12 8 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x880000000001110, .force 41 61 (.force 35 44 (.force 3 2 (.force 51 19 (.force 34 17 (.fork 42 46 63)))))),
    (0x400402020000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 42 63 (.force 40 43 (.fork 60 20 28))))))),
    (0x8008040000000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 5 53 (.force 13 9 (.fork 15 10 14)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20400080 : Winning 30 0x200003 0x20400080 :=
  nodePacked 37 2 false
    [(0xdddddddddd9ddd5c, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20400100 : Winning 30 0x200003 0x20400100 :=
  nodePacked 37 2 false
    [(0xdddddddddd9dd0dc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022a00, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20400200 : Winning 30 0x200003 0x20400200 :=
  nodePacked 37 2 false
    [(0x21000004008024, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x3bdefbde5b9e7dd8, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x8400000180010000, .force 3 2 (.force 5 53 (.force 41 61 (.force 15 10 (.force 11 7 (.fork 26 48 56)))))),
    (0x4000040000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20400800 : Winning 30 0x200003 0x20400800 :=
  nodePacked 37 2 false
    [(0xdddddddddd9dd0dc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022700, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20402000 : Winning 30 0x200003 0x20402000 :=
  nodePacked 37 2 false
    [(0x5bde5bdf5b9e5bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421000084018420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000a40000000000, .force 61 41 (.force 53 5 (.force 49 57 (.force 17 33 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000000000700,
     True.intro⟩

public theorem win_200003_20408000 : Winning 30 0x200003 0x20408000 :=
  nodePacked 51 2 false
    [(0x4007000a0005000c, .force 42 63 (.force 34 17 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xbff0fbf1df907ff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x4000a0000, .force 2 3 (.force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))),
    (0x40000000000, .force 2 3 (.force 34 17 (.force 50 18 (.force 48 49 (.force 16 32 (.force 26 31 (.force 38 14 (.force 4 55 (.fork 12 8 25)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
