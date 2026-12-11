module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_4000000000000084 : Winning 30 0x200003 0x4000000000000084 :=
  nodePacked 37 3 false
    [(0x9fddd9dfdd9ddd58, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 42 47 63)))))),
    (0x2220022422200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x20000000000000, .force 61 41 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 5 10 (.force 13 9 (.force 29 45 (.fork 25 17 49))))))))),
    (0x2000000000000000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420000200000000,
     True.intro⟩

public theorem win_200003_4000000000000088 : Winning 30 0x200003 0x4000000000000088 :=
  nodePacked 15 2 false
    [(0x3bde7bdefbde7b54, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 33 45 (.force 17 49 (.force 51 34 (.force 27 39 (.fork 25 24 29)))))))))),
    (0x8401840104010000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))),
    (0x20002000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 61 41 (.force 63 42 (.fork 29 45 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000000108 : Winning 30 0x200003 0x4000000000000108 :=
  nodePacked 25 2 false
    [(0x9dfcddddddd9dcd4, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x2203222200042220, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x20000, .force 63 42 (.force 41 61 (.force 9 57 (.force 5 13 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000000204 : Winning 30 0x200003 0x4000000000000204 :=
  nodePacked 17 3 false
    [(0x9dddf9dddd9dddd8, .force 25 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x22400000, .force 42 63 (.force 34 51 (.force 33 49 (.force 32 35 (.force 37 47 (.fork 41 45 61))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_4000040200000004,
     True.intro⟩

public theorem win_200003_4000000000000208 : Winning 30 0x200003 0x4000000000000208 :=
  nodePacked 12 2 false
    [(0x7f7f3bbdd5dece4, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x808000000000110, .force 63 42 (.force 29 46 (.force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.force 5 53 (.fork 15 10 14)))))))),
    (0x422020000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 42 63 (.force 60 28 (.fork 40 20 43))))))),
    (0x10000c0000800000, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))))),
    (0x4000000000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))))),
    (0xa000000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000000804 : Winning 30 0x200003 0x4000000000000804 :=
  nodePacked 17 3 false
    [(0x9dfdd9dddd9dd5d8, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x2202222200002220, .force 51 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x22400000, .force 42 63 (.force 34 51 (.force 33 49 (.force 32 35 (.force 37 47 (.fork 41 45 61))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_4000040800000004,
     True.intro⟩

public theorem win_200003_4000000000000808 : Winning 30 0x200003 0x4000000000000808 :=
  nodePacked 5 2 false
    [(0x8401840084410004, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x3bde7bdf7b9e70d0, .force 15 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x300, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x2000000400, .force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55)))))))),
    (0x20000000000000, .force 13 9 (.force 61 41 (.force 29 45 (.force 63 42 (.force 12 46 (.fork 15 10 14))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400222000000000,
     True.intro⟩

public theorem win_200003_4000000000001004 : Winning 30 0x200003 0x4000000000001004 :=
  nodePacked 37 3 false
    [(0x9dddf9dddd9dcdd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29))))),
    (0x20, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 42 47 63)))))),
    (0x2202020222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x20000000000000, .force 61 41 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 5 10 (.force 13 9 (.force 29 45 (.fork 25 17 49)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420000002000000,
     True.intro⟩

public theorem win_200003_4000000000001008 : Winning 30 0x200003 0x4000000000001008 :=
  nodePacked 37 2 false
    [(0x3bde7bdefbde6994, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8020, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 35 32 (.force 38 44 (.fork 42 46 63))))))),
    (0x8401840104010400, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [6, 9, 53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_402002002000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_400002002002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_400002002000004,
     True.intro⟩

public theorem win_200003_4000000000002008 : Winning 30 0x200003 0x4000000000002008 :=
  nodePacked 17 2 false
    [(0x17f79bbbddddcee4, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x800000022001110, .force 51 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 63 42 (.fork 53 57 58)))))),
    (0x8000400000000, .force 29 25 (.force 41 61 (.force 33 49 (.force 37 45 (.force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))))))),
    (0x8000444000000000, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))),
    (0x2000200000000000, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000008004 : Winning 30 0x200003 0x4000000000008004 :=
  nodePacked 17 3 false
    [(0x9dddd9dddd9d5fd8, .force 25 29 (.force 49 33 (.force 61 41 (.force 53 57 (.fork 37 5 13))))),
    (0x2222222200002020, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x400000, .force 42 63 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38))))),
    (0x22000000, .force 34 51 (.force 33 49 (.force 35 32 (.force 41 61 (.force 38 44 (.fork 42 46 63))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_4008040000000004,
     True.intro⟩

public theorem win_200003_4000000000008008 : Winning 30 0x200003 0x4000000000008008 :=
  nodePacked 51 2 false
    [(0x37f7bbbbdddd6664, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8800444000001110, .force 61 41 (.force 17 34 (.force 49 33 (.force 48 50 (.force 53 57 (.force 37 5 (.fork 25 13 29))))))),
    (0x400020000, .force 41 61 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 9 57 (.force 13 5 (.force 49 37 (.force 50 48 (.force 26 14 (.force 16 31 (.force 24 27 (.force 20 28 (.force 40 60 (.force 44 35 (.fork 56 8 11)))))))))))))))),
    (0x22000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 61 41 (.force 63 42 (.fork 53 57 58)))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_4008000000080008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_4008000800000008,
     True.intro⟩

public theorem win_200003_4000000000100004 : Winning 30 0x200003 0x4000000000100004 :=
  nodePacked 5 3 false
    [(0x9fddd9dfdd8dddd8, .force 37 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x2002220022022200, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20002000400000, .force 42 63 (.force 10 15 (.force 9 13 (.force 8 11 (.force 25 59 (.fork 41 57 61))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_4000040000100004,
     True.intro⟩

public theorem win_200003_4000000000100008 : Winning 30 0x200003 0x4000000000100008 :=
  nodePacked 5 2 false
    [(0x9dddddddfdcdcd94, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x2202220202023240, .force 15 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x20002000000000, .force 9 13 (.force 41 61 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000100040 : Winning 30 0x200003 0x4000000000100040 :=
  nodePacked 37 2 false
    [(0x9dddfdddddcddf0c, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x2202020222022090, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000100080 : Winning 30 0x200003 0x4000000000100080 :=
  nodePacked 37 2 false
    [(0x9fdddddfddcddd5c, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220022022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000100100 : Winning 30 0x200003 0x4000000000100100 :=
  nodePacked 37 2 false
    [(0x9dddfdddddcddedc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202020222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000100200 : Winning 30 0x200003 0x4000000000100200 :=
  nodePacked 37 2 false
    [(0x9dddfdddddcddddc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202020222022000, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000100400 : Winning 30 0x200003 0x4000000000100400 :=
  nodePacked 37 2 false
    [(0x9dddfdddddcddbdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202020222022000, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000100800 : Winning 30 0x200003 0x4000000000100800 :=
  nodePacked 37 2 false
    [(0x9cddfdddd9cdd7dc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000004000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x2302020222022000, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000101000 : Winning 30 0x200003 0x4000000000101000 :=
  nodePacked 37 2 false
    [(0x9dddfdddddcdcddc, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202020222022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000102000 : Winning 30 0x200003 0x4000000000102000 :=
  nodePacked 48 2 false
    [(0x3bde7bde7bce0fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842080208400d020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 33 17 (.fork 3 2 18)))))),
    (0x40000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 56 11 (.force 60 52 (.fork 3 2 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000108000 : Winning 30 0x200003 0x4000000000108000 :=
  nodePacked 25 2 false
    [(0x9dddddddddcd5fdc, .force 61 41 (.force 17 29 (.force 49 33 (.force 53 57 (.fork 37 5 13))))),
    (0x2222222200002020, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 3 2 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000400080 : Winning 30 0x200003 0x4000000000400080 :=
  nodePacked 37 2 false
    [(0xfde7bde7b9e7b5c, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x9001800184018400, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2000040000000000, .force 2 3 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000400100 : Winning 30 0x200003 0x4000000000400100 :=
  nodePacked 37 2 false
    [(0xfde7bde7b9e7adc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x8001840084018000, .force 2 3 (.force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x3000000100000000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000400200 : Winning 30 0x200003 0x4000000000400200 :=
  nodePacked 37 2 false
    [(0xfde7bde7b9e79dc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x8001800184018400, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x40000000000, .force 2 3 (.force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 35 32 (.force 38 44 (.force 50 18 (.force 26 14 (.force 15 48 (.fork 5 10 53))))))))))),
    (0x3000000000000000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000400800 : Winning 30 0x200003 0x4000000000400800 :=
  nodePacked 25 2 false
    [(0x80000000000004, .force 42 63 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 8 4 59))))),
    (0x3777bbbbdd9de7e8, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8808444400001010, .force 2 3 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000401000 : Winning 30 0x200003 0x4000000000401000 :=
  nodePacked 37 2 false
    [(0xfde3bde5b9e6bdc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x1c40184018400, .force 2 3 (.force 5 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0xb000000020000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000402000 : Winning 30 0x200003 0x4000000000402000 :=
  nodePacked 48 2 false
    [(0xfde7bde7b9e5bdc, .force 42 63 (.force 32 16 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0x1020802180018020, .force 61 41 (.force 3 2 (.force 42 63 (.force 33 18 (.force 17 49 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))),
    (0x4000400, .force 32 16 (.force 3 2 (.force 42 63 (.force 37 47 (.force 53 5 (.force 61 41 (.force 49 57 (.fork 33 17 18)))))))),
    (0x40000000000, .force 2 3 (.force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 24 28 (.force 25 27 (.force 57 9 (.force 51 54 (.fork 17 29 34)))))))))))),
    (0xa000000000000000, .force 16 32 (.force 2 3 (.force 26 31 (.force 15 37 (.force 10 5 (.force 14 6 (.force 38 50 (.force 4 55 (.force 12 8 (.force 24 36 (.fork 25 27 51)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000408000 : Winning 30 0x200003 0x4000000000408000 :=
  nodePacked 25 2 false
    [(0x40400000000044, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x37b7bbbbdd9d6ea8, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808044400001110, .force 2 3 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000500000 : Winning 30 0x200003 0x4000000000500000 :=
  nodePacked 25 2 false
    [(0x7f7bbbbdd8deeec, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8808444400001010, .force 2 3 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))),
    (0x3000000000000100, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000800004 : Winning 30 0x200003 0x4000000000800004 :=
  nodePacked 5 3 false
    [(0x9fddd9dfdd1dddd8, .force 37 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x2002220022022200, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20002000400000, .force 42 63 (.force 10 15 (.force 9 13 (.force 8 11 (.force 25 59 (.fork 41 57 61))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_4000040000800004,
     True.intro⟩

public theorem win_200003_4000000000900000 : Winning 30 0x200003 0x4000000000900000 :=
  nodePacked 25 2 false
    [(0x9fdddddfdd4ddddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x20020000, .force 41 61 (.force 3 2 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000c00000 : Winning 30 0x200003 0x4000000000c00000 :=
  nodePacked 25 2 false
    [(0x777f3bbdd1deee4, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0xb000000000000008, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.fork 51 34 38))))))),
    (0x888044400001110, .force 2 3 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))),
    (0x80020020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000001000004 : Winning 30 0x200003 0x4000000001000004 :=
  nodePacked 25 3 false
    [(0x9dddf9dddc9ddfd8, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x222022200402020, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 42 59 63)))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 53 57 (.fork 37 5 13))))))))),
    (0x2000000000000000, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8420000000080000,
     True.intro⟩

public theorem win_200003_4000000001000008 : Winning 30 0x200003 0x4000000001000008 :=
  nodePacked 37 2 false
    [(0x8dddfddddc9ddfd4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x400020, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 35 32 (.force 38 44 (.fork 42 46 63))))))),
    (0x3202020222022000, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000000000, .force 61 41 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 5 10 (.force 13 9 (.force 29 45 (.fork 25 17 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000001100000 : Winning 30 0x200003 0x4000000001100000 :=
  nodePacked 16 2 false
    [(0x3bfe7bde7ace7bdc, .force 26 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x400040000000420, .force 48 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.fork 3 2 18)))))),
    (0x802084008000, .force 48 32 (.force 3 2 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x1000100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63))))))),
    (0x8000000000000000, .force 48 32 (.force 3 2 (.force 33 18 (.force 26 31 (.force 15 37 (.force 11 7 (.fork 41 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000001400000 : Winning 30 0x200003 0x4000000001400000 :=
  nodePacked 25 2 false
    [(0x777fbbbdc9deeec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8808044400001110, .force 2 3 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61)))))),
    (0x3080000000000000, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000002000008 : Winning 30 0x200003 0x4000000002000008 :=
  nodePacked 15 2 false
    [(0x3bde7bdd79da7bd4, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.force 37 48 (.force 33 45 (.force 17 49 (.force 51 34 (.force 59 55 (.fork 27 39 43))))))))))),
    (0x400800084010000, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))),
    (0x8000000200040000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 37 53 (.force 48 26 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))),
    (0x21002000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 41 61 (.force 63 42 (.force 46 29 (.force 47 31 (.force 44 45 (.force 28 60 (.force 38 35 (.fork 4 8 55))))))))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000002100000 : Winning 30 0x200003 0x4000000002100000 :=
  nodePacked 48 2 false
    [(0x3bde7bde79ce7fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420802084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58)))))),
    (0x40000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.fork 3 2 18))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000002400000 : Winning 30 0x200003 0x4000000002400000 :=
  nodePacked 37 2 false
    [(0x80000004, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x3bde7bdf69967bd8, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000004018420, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 42 47 63)))))),
    (0x40000000000, .force 2 3 (.force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 35 32 (.force 38 44 (.force 50 18 (.force 26 14 (.force 15 48 (.fork 5 10 53))))))))))),
    (0x8001800000000000, .force 5 53 (.force 61 41 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))),
    (0x20000000000000, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_401001000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_401000001001000,
     True.intro⟩

public theorem win_200003_4000000004100000 : Winning 30 0x200003 0x4000000004100000 :=
  nodePacked 25 2 false
    [(0x9cddfdddd9cdd7dc, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2322022200002820, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x20020000, .force 41 61 (.force 3 2 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000008000004 : Winning 30 0x200003 0x4000000008000004 :=
  nodePacked 25 3 false
    [(0x9fddd9dfd59dddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 42 59 63)))))),
    (0x400000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 53 57 (.fork 37 5 13)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8420000800000000,
     True.intro⟩

public theorem win_200003_4000000008000008 : Winning 30 0x200003 0x4000000008000008 :=
  nodePacked 25 2 false
    [(0x37f7bbbbd5ddeee4, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))),
    (0x20000000, .force 63 42 (.force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000008100000 : Winning 30 0x200003 0x4000000008100000 :=
  nodePacked 37 2 false
    [(0x9dddfdddd5cddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202020222022000, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000008400000 : Winning 30 0x200003 0x4000000008400000 :=
  nodePacked 25 2 false
    [(0x400000000004, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x3777bbbbd59defe8, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8888044400001010, .force 2 3 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000020000008 : Winning 30 0x200003 0x4000000020000008 :=
  nodePacked 48 2 false
    [(0x3bfe7bde0bde7bd4, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8001d0018020, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))),
    (0x400002000000400, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 63))))))),
    (0x4000000, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50)))))))),
    (0x40000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))))),
    (0x8000000000000000, .force 16 32 (.force 26 31 (.force 61 41 (.force 15 37 (.force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000020002000 : Winning 30 0x200003 0x4000000020002000 :=
  nodePacked 15 2 false
    [(0x1bde5bdedbde5bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000420, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 41 61 (.force 45 33 (.force 60 30 (.fork 3 2 22)))))))),
    (0x8401800104010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 41 60 61)))))),
    (0x2000000000, .force 3 2 (.force 10 5 (.force 11 7 (.force 8 9 (.force 42 63 (.force 26 58 (.fork 41 56 61))))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 26 48 (.force 41 61 (.force 45 33 (.force 11 56 (.fork 3 2 7))))))),
    (0x200000000000, .force 61 41 (.force 2 3 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_6000000020002000,
     True.intro⟩

public theorem win_200003_4000000020100000 : Winning 30 0x200003 0x4000000020100000 :=
  nodePacked 37 2 false
    [(0x9dddddddddcddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x2202220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000020400000 : Winning 30 0x200003 0x4000000020400000 :=
  nodePacked 37 2 false
    [(0x400000000000004, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x3bde7bdf5b9e7bd8, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x8001840084018400, .force 2 3 (.force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000080000004 : Winning 30 0x200003 0x4000000080000004 :=
  nodePacked 37 3 false
    [(0x9dddf9dd5d9ddfd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 42 47 63)))))),
    (0x2202020222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20000000000000, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.force 5 9 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420010000000000,
     True.intro⟩

public theorem win_200003_4000000080000008 : Winning 30 0x200003 0x4000000080000008 :=
  nodePacked 25 2 false
    [(0x8fdddddf5d9dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000402220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))),
    (0x20000000, .force 63 42 (.force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000080100000 : Winning 30 0x200003 0x4000000080100000 :=
  nodePacked 25 2 false
    [(0x9fdddddf5dcddddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000080400000 : Winning 30 0x200003 0x4000000080400000 :=
  nodePacked 25 2 false
    [(0x400000000004, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x3777bbbb0d9defe8, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8888044400001010, .force 2 3 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))),
    (0x70020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000010000000004 : Winning 30 0x200003 0x4000010000000004 :=
  nodePacked 25 3 false
    [(0x777fabbddddeee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x9888004400001110, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 42 59 63)))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 53 57 (.fork 37 5 13))))))))),
    (0x2000000000000000, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8420000080000000,
     True.intro⟩

public theorem win_200003_4000010000000008 : Winning 30 0x200003 0x4000010000000008 :=
  nodePacked 5 2 false
    [(0x3bde7adefbde7bd4, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8401840104018400, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20002000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000010000100000 : Winning 30 0x200003 0x4000010000100000 :=
  nodePacked 25 2 false
    [(0x9dfddcddddcddddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 38 51 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000010000400000 : Winning 30 0x200003 0x4000010000400000 :=
  nodePacked 25 2 false
    [(0x400000000004, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x3777babbdd9defe8, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8888044400001010, .force 2 3 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000010000800000 : Winning 30 0x200003 0x4000010000800000 :=
  nodePacked 25 2 false
    [(0x37f7babbdd5deeec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020000000080 : Winning 30 0x200003 0x4000020000000080 :=
  nodePacked 37 2 false
    [(0x3bde79df7bde7b5c, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x8401840084010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020000000100 : Winning 30 0x200003 0x4000020000000100 :=
  nodePacked 37 2 false
    [(0x3bde79df7bde70dc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000e20, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x40000008000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 36 39 (.force 4 55 (.force 52 20 (.fork 7 6 22)))))))))),
    (0x8401800084010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020000000200 : Winning 30 0x200003 0x4000020000000200 :=
  nodePacked 25 2 false
    [(0x3777b9bbddddeda4, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001058, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x20000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x8000400000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400000000008082,
     True.intro⟩

public theorem win_200003_4000020000000800 : Winning 30 0x200003 0x4000020000000800 :=
  nodePacked 25 2 false
    [(0x3677b9bbd9dde7ec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))))),
    (0x8000400000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_408008000008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400008008008000,
     True.intro⟩

public theorem win_200003_4000020000001000 : Winning 30 0x200003 0x4000020000001000 :=
  nodePacked 37 2 false
    [(0x3ade79defbde63dc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x520000004000c20, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x1000000008000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 63 42 (.force 22 28 (.fork 23 20 43)))))))))),
    (0x8000800100010000, .force 5 53 (.force 13 9 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.fork 49 17 25))))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.force 27 39 (.fork 26 24 48))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
