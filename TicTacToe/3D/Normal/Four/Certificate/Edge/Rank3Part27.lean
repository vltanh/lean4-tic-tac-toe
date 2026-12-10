module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_20440000 : Winning 30 0x200003 0x20440000 :=
  nodePacked 26 2 false
    [(0x7bde7bde0b9a7fdc, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x421000150000020, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x8000000000008000, .force 16 31 (.force 3 2 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.force 24 8 (.force 25 27 (.force 9 57 (.fork 12 6 36))))))))))),
    (0x802080010000, .force 42 63 (.force 10 58 (.force 41 61 (.force 11 56 (.force 9 8 (.fork 5 13 15)))))),
    (0x40000000000, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 53 5 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20480000 : Winning 30 0x200003 0x20480000 :=
  nodePacked 37 2 false
    [(0xddddddddcd95dddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220200022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [25, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001000001100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001001000100,
     True.intro⟩

public theorem win_200003_20500000 : Winning 30 0x200003 0x20500000 :=
  nodePacked 37 2 false
    [(0xdddddddddd8ddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20802000 : Winning 30 0x200003 0x20802000 :=
  nodePacked 17 2 false
    [(0x8000400000004, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))))),
    (0x1202902050008, .force 61 41 (.force 63 42 (.force 60 62 (.force 51 34 (.force 57 54 (.fork 49 33 53)))))),
    (0xdff4dfd0dd58dff0, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x2000200000000, .force 3 2 (.force 51 34 (.force 63 42 (.force 55 59 (.force 35 19 (.force 38 4 (.fork 41 44 61)))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_100000444,
     True.intro⟩

public theorem win_200003_20900000 : Winning 30 0x200003 0x20900000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xfff0fff0df48fff0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20c00000 : Winning 30 0x200003 0x20c00000 :=
  nodePacked 37 2 false
    [(0xdddddddddd1ddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_21000008 : Winning 30 0x200003 0x21000008 :=
  nodePacked 37 2 false
    [(0x7bdefbde5ade7bd4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000020, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8401040184018400, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_21100000 : Winning 30 0x200003 0x21100000 :=
  nodePacked 16 2 false
    [(0x7bde7bde5ace7bdc, .force 63 42 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x802084008420, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x21000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_21400000 : Winning 30 0x200003 0x21400000 :=
  nodePacked 37 2 false
    [(0xdddddddddc9ddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_22000008 : Winning 30 0x200003 0x22000008 :=
  nodePacked 48 2 false
    [(0x73defbde59de7ad4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x2180018020, .force 61 41 (.force 63 42 (.force 60 62 (.force 52 56 (.force 53 58 (.force 54 55 (.fork 57 49 51))))))),
    (0x8800000000000100, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0x420000004000400, .force 61 41 (.force 32 16 (.force 63 42 (.force 60 62 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52)))))))),
    (0x40000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_22100000 : Winning 30 0x200003 0x22100000 :=
  nodePacked 48 2 false
    [(0xa000e110e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xfff4fff0ccc0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_22400000 : Winning 30 0x200003 0x22400000 :=
  nodePacked 37 2 false
    [(0x7bde7bdf49967bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8401840084010000, .force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001000001100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000001001100,
     True.intro⟩

public theorem win_200003_24000008 : Winning 30 0x200003 0x24000008 :=
  nodePacked 51 2 false
    [(0x7f77b3bbd05deee4, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x80480009801110, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 53 57 (.fork 63 42 58)))))),
    (0x4402020000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x40000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 61 41 (.force 53 57 (.force 37 5 (.force 25 13 (.force 38 12 (.force 55 4 (.fork 63 58 59))))))))))),
    (0x8000000000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 61 41 (.force 53 57 (.force 37 5 (.force 25 13 (.force 42 47 (.force 8 59 (.fork 12 4 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_24100000 : Winning 30 0x200003 0x24100000 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 42 63 (.force 34 17 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xfff0fff1dbc0fff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_24400000 : Winning 30 0x200003 0x24400000 :=
  nodePacked 37 2 false
    [(0xdddddddd9999dddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x222000002022220, .force 41 61 (.force 45 33 (.force 42 63 (.force 47 32 (.force 43 40 (.force 35 39 (.fork 44 38 46))))))),
    (0x2000220200000000, .force 5 53 (.force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 42 63 (.fork 25 49 59)))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1011000000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1101000000000100,
     True.intro⟩

public theorem win_200003_28000008 : Winning 30 0x200003 0x28000008 :=
  nodePacked 37 2 false
    [(0x7bdefbde53de7bd4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000020, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8401040184018400, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_28100000 : Winning 30 0x200003 0x28100000 :=
  nodePacked 37 2 false
    [(0x7fde7bdf53ce7bdc, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))),
    (0x8001840084018400, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_28400000 : Winning 30 0x200003 0x28400000 :=
  nodePacked 37 2 false
    [(0xddddddddd59ddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000044 : Winning 30 0x200003 0x80000044 :=
  nodePacked 5 3 false
    [(0x22002002020008, .force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63)))))),
    (0xdfdddddf5ddd8990, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x20003200, .force 37 53 (.force 41 61 (.force 42 63 (.force 40 43 (.force 45 33 (.force 60 20 (.fork 15 10 30))))))),
    (0x220000004000, .force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))))))),
    (0x2000000000000000, .force 53 37 (.force 9 13 (.force 63 42 (.force 48 58 (.force 10 15 (.force 8 11 (.force 12 4 (.force 29 46 (.force 17 25 (.force 49 33 (.fork 51 34 50)))))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_80000444,
     True.intro⟩

public theorem win_200003_80000048 : Winning 30 0x200003 0x80000048 :=
  nodePacked 12 2 false
    [(0x7f77bbbb5dddeea4, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x88000002020110, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 15 14 (.fork 5 9 10)))))),
    (0x404420000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))),
    (0x8000040000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.force 17 49 (.fork 25 29 51)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000084 : Winning 30 0x200003 0x80000084 :=
  nodePacked 25 3 false
    [(0xdfdddddf5ddddd58, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000088 : Winning 30 0x200003 0x80000088 :=
  nodePacked 15 2 false
    [(0x7bde7bde7bde7b54, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x2000000420, .force 61 41 (.force 63 42 (.force 60 62 (.force 45 30 (.force 29 13 (.force 17 25 (.force 49 33 (.force 57 53 (.fork 51 34 54))))))))),
    (0x8401840104010000, .force 41 61 (.force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x20000000000000, .force 61 41 (.force 5 10 (.force 13 9 (.force 12 14 (.force 29 45 (.fork 63 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000108 : Winning 30 0x200003 0x80000108 :=
  nodePacked 37 2 false
    [(0xdfdddddd5ddddcd4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000220, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x2002220222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000204 : Winning 30 0x200003 0x80000204 :=
  nodePacked 37 3 false
    [(0xddddfddd5dddddd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x2202020222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000208 : Winning 30 0x200003 0x80000208 :=
  nodePacked 12 2 false
    [(0x7777bbbf5ddde0e4, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x910, .force 63 42 (.force 29 46 (.force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.force 5 53 (.fork 15 10 14)))))))),
    (0x888404020020400, .force 61 41 (.force 63 42 (.force 8 4 (.force 60 62 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32)))))))),
    (0x40002000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 6 54 (.force 7 5 (.fork 52 36 37)))))))))),
    (0x8000000000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000804 : Winning 30 0x200003 0x80000804 :=
  nodePacked 37 3 false
    [(0xdfdddddd5dddd5d8, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000220, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x2002220222022000, .force 5 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000808 : Winning 30 0x200003 0x80000808 :=
  nodePacked 15 2 false
    [(0x7ade79de7bde70d4, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 61 41 (.force 63 42 (.force 60 62 (.force 45 30 (.force 29 13 (.force 17 25 (.force 49 33 (.force 57 53 (.fork 51 34 54))))))))),
    (0x20000000100, .force 5 10 (.force 9 13 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26)))))),
    (0x8501840104010000, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x20002000000000, .force 61 41 (.force 5 10 (.force 63 42 (.force 60 62 (.force 45 30 (.fork 13 9 29))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_80000a08,
     True.intro⟩

public theorem win_200003_80001004 : Winning 30 0x200003 0x80001004 :=
  nodePacked 37 3 false
    [(0xdfdddddd5dddcdd8, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 45 33 (.fork 44 38 46))))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80001008 : Winning 30 0x200003 0x80001008 :=
  nodePacked 9 2 false
    [(0xddfdfddd5dddcdd4, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2000002020, .force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.force 11 10 (.force 56 26 (.fork 40 24 43))))))),
    (0x2202020222020000, .force 5 13 (.force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80002008 : Winning 30 0x200003 0x80002008 :=
  nodePacked 51 2 false
    [(0x7777fbbb5dddcee4, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x4422021110, .force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 58 56 (.fork 53 48 49))))))),
    (0x40000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 38 12 (.force 55 4 (.force 61 41 (.force 53 57 (.fork 63 58 59))))))))),
    (0x8080000000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 12 38 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))),
    (0x800000000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 38 12 (.force 55 4 (.force 61 41 (.force 53 57 (.fork 63 42 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040004 : Winning 30 0x200003 0x80040004 :=
  nodePacked 34 3 false
    [(0x7f773bbb7dd06ee8, .force 51 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8080c44000099110, .force 17 51 (.force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))),
    (0x8000002020000, .force 41 61 (.force 42 63 (.force 43 40 (.force 38 46 (.force 35 44 (.force 47 39 (.fork 32 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040008 : Winning 30 0x200003 0x80040008 :=
  nodePacked 25 2 false
    [(0xdddcfddd5dd9ddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [33, 48] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2002400002000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2002402000000,
     True.intro⟩

public theorem win_200003_80080004 : Winning 30 0x200003 0x80080004 :=
  nodePacked 25 3 false
    [(0xddddfddd5555ddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000700000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000e00000000,
     True.intro⟩

public theorem win_200003_80100040 : Winning 30 0x200003 0x80100040 :=
  nodePacked 25 2 false
    [(0xdfdddddf5dcddd9c, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80100080 : Winning 30 0x200003 0x80100080 :=
  nodePacked 37 2 false
    [(0x7fde7bde7bce7b5c, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))),
    (0x8001840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80100100 : Winning 30 0x200003 0x80100100 :=
  nodePacked 37 2 false
    [(0xddddfddd5dcddedc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))),
    (0x2202020222022000, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80100200 : Winning 30 0x200003 0x80100200 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xfff0fff07fc8fdf0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80100800 : Winning 30 0x200003 0x80100800 :=
  nodePacked 25 2 false
    [(0x7f77bbbf5dcde6ec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8088444000001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80101000 : Winning 30 0x200003 0x80101000 :=
  nodePacked 37 2 false
    [(0xdfdddddd5dcdcddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80102000 : Winning 30 0x200003 0x80102000 :=
  nodePacked 48 2 false
    [(0x7fde7bde6ace5bdc, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0x8020840015008420, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x2100010000, .force 3 2 (.force 33 18 (.force 61 41 (.force 63 42 (.force 53 58 (.fork 49 17 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80140000 : Winning 30 0x200003 0x80140000 :=
  nodePacked 25 2 false
    [(0xddddfddd5dc9dddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80180000 : Winning 30 0x200003 0x80180000 :=
  nodePacked 25 2 false
    [(0xddddfddd5545dddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_700010000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e00010000,
     True.intro⟩

public theorem win_200003_80400040 : Winning 30 0x200003 0x80400040 :=
  nodePacked 38 2 false
    [(0x7777bbbf5d9deeac, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x880000002000110, .force 42 63 (.force 41 61 (.force 35 44 (.force 3 2 (.force 34 46 (.fork 51 17 19)))))),
    (0x400020021000, .force 55 4 (.force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 63 42 59)))))),
    (0x8008040000000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 5 53 (.force 13 9 (.fork 15 10 14)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80400080 : Winning 30 0x200003 0x80400080 :=
  nodePacked 37 2 false
    [(0x7bde7bde7b9e7b5c, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))),
    (0x8401840104018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80400100 : Winning 30 0x200003 0x80400100 :=
  nodePacked 37 2 false
    [(0xdfdddddd5d9ddcdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000220, .force 42 63 (.force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.fork 32 16 47)))))),
    (0x2002220222022000, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80400200 : Winning 30 0x200003 0x80400200 :=
  nodePacked 37 2 false
    [(0xcdddfddd5d9dddd4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x3202020222022008, .force 5 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80400800 : Winning 30 0x200003 0x80400800 :=
  nodePacked 25 2 false
    [(0xc088444000001114, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x3f77bbbf5d9de6e8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80401000 : Winning 30 0x200003 0x80401000 :=
  nodePacked 37 2 false
    [(0xdfdddddd5d9dcddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80402000 : Winning 30 0x200003 0x80402000 :=
  nodePacked 51 2 false
    [(0x4003000b000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xbff4fbf07f90dff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 41 61 (.force 63 42 (.force 55 59 (.force 38 4 (.force 35 44 (.fork 3 2 19)))))),
    (0x40000000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 38 12 (.force 4 55 (.force 41 61 (.force 45 37 (.force 35 44 (.fork 3 2 19)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80440000 : Winning 30 0x200003 0x80440000 :=
  nodePacked 25 2 false
    [(0xddddfddd0999dddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022210002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b000400000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7000400000000,
     True.intro⟩

public theorem win_200003_80480000 : Winning 30 0x200003 0x80480000 :=
  nodePacked 25 2 false
    [(0xddfddddd0515dddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222250002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000700000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000e00000000,
     True.intro⟩

public theorem win_200003_80800004 : Winning 30 0x200003 0x80800004 :=
  nodePacked 25 3 false
    [(0xdfdddddf5555ddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000700000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000d00000000,
     True.intro⟩

public theorem win_200003_80880000 : Winning 30 0x200003 0x80880000 :=
  nodePacked 27 2 false
    [(0x50000c, .force 41 61 (.force 42 63 (.force 43 40 (.force 59 11 (.force 25 8 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))))))),
    (0xfff70ff77077ff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x800000008000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000000000000000, .force 3 2 (.force 41 61 (.force 60 22 (.force 42 63 (.fork 40 20 43)))))]
    [40, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_220801_80000000000700,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_220801_8000000000700,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_220801_8000000000000700,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 60 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 40 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100400700d002_e003208022000))))),
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_220801_4000000700,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_220801_400000700,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 60 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 40 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100400700d002_e003208022000))))),
     True.intro⟩

public theorem win_200003_81000004 : Winning 30 0x200003 0x81000004 :=
  nodePacked 25 3 false
    [(0xdfdddddf5cddddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_81000008 : Winning 30 0x200003 0x81000008 :=
  nodePacked 25 2 false
    [(0xddddfddd5cddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_81100000 : Winning 30 0x200003 0x81100000 :=
  nodePacked 25 2 false
    [(0x7f77bbbf4ccceeec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8088444000001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 38 51 (.fork 4 8 55))))))]
    [16, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4000b0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4000d0000,
     True.intro⟩

public theorem win_200003_81400000 : Winning 30 0x200003 0x81400000 :=
  nodePacked 25 2 false
    [(0xc088444000001114, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3f77bbbf5c9deee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_82000008 : Winning 30 0x200003 0x82000008 :=
  nodePacked 37 2 false
    [(0x7bde7bde70de7bd4, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x42000000d018420, .force 41 61 (.force 45 33 (.force 42 63 (.force 47 32 (.force 43 40 (.force 35 39 (.fork 44 38 46))))))),
    (0x1800100000000, .force 5 53 (.force 13 9 (.force 15 10 (.force 12 14 (.force 63 42 (.force 29 46 (.fork 61 41 45))))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x8000000000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.force 15 10 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_82100000 : Winning 30 0x200003 0x82100000 :=
  nodePacked 48 2 false
    [(0x7fde7bde60ce7bdc, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0x802084200c008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x111010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_82400000 : Winning 30 0x200003 0x82400000 :=
  nodePacked 37 2 false
    [(0x7bde7bde69967bdc, .force 5 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x420000000008420, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x8001800104010000, .force 5 53 (.force 61 41 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1011000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1010001001000,
     True.intro⟩

public theorem win_200003_88000004 : Winning 30 0x200003 0x88000004 :=
  nodePacked 25 3 false
    [(0xdfdddddf5555ddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 43 40 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))))]
    [19, 23] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000e00000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000d00000000,
     True.intro⟩

public theorem win_200003_88080000 : Winning 30 0x200003 0x88080000 :=
  nodePacked 23 2 false
    [(0xc, .force 20 22 (.force 61 41 (.force 60 40 (.fork 63 42 62)))),
    (0x7ffff3ff7757fff0, .force 3 2 (.fork 63 42 43)),
    (0x80000c0000000000, .force 22 20 (.force 3 2 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_88100000 : Winning 30 0x200003 0x88100000 :=
  nodePacked 25 2 false
    [(0xdfdddddf5545dddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [19, 23] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e00010000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d00010000,
     True.intro⟩

public theorem win_200003_88400000 : Winning 30 0x200003 0x88400000 :=
  nodePacked 25 2 false
    [(0xcfdddddf5515ddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000002228, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [19, 23] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000e00000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000d00000000,
     True.intro⟩

end TicTacToe.Qubic
