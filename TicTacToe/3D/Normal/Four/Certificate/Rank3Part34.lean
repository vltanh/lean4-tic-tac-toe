module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_420080 : Winning 30 0x200003 0x420080 :=
  nodePacked 37 2 false
    [(0x7bde7bdefb9c7b5c, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x420000000008420, .force 3 2 (.force 41 61 (.force 42 63 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))),
    (0x8000840104010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))),
    (0x1000000000000, .force 5 53 (.force 13 9 (.force 61 41 (.force 29 45 (.force 15 10 (.force 12 14 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420100 : Winning 30 0x200003 0x420100 :=
  nodePacked 15 2 false
    [(0x7bdefbde7b9c7adc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421002184010000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11))))),
    (0x40000000000, .force 5 10 (.force 9 13 (.force 37 53 (.force 26 48 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420200 : Winning 30 0x200003 0x420200 :=
  nodePacked 26 2 false
    [(0x7bdefbde7b9c79dc, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x421000100000420, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x8000, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 63))))))),
    (0x2080010000, .force 42 63 (.force 3 2 (.force 10 58 (.force 41 61 (.force 15 5 (.fork 11 7 56)))))),
    (0x40000000000, .force 16 31 (.force 41 61 (.force 11 56 (.force 48 32 (.force 37 15 (.force 33 45 (.fork 3 2 18))))))),
    (0x8000000000000000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 37 48 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420400 : Winning 30 0x200003 0x420400 :=
  nodePacked 48 2 false
    [(0x7bde7bde7b9c7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420800000000020, .force 16 32 (.force 41 61 (.force 26 31 (.force 11 56 (.force 3 2 (.fork 15 7 37)))))),
    (0x184018000, .force 2 3 (.force 63 42 (.force 58 53 (.force 61 41 (.force 60 62 (.force 40 20 (.force 56 52 (.force 59 57 (.force 55 51 (.force 4 38 (.fork 8 12 24))))))))))),
    (0x2000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 42 63 (.force 40 43 (.fork 60 20 52))))))),
    (0x40000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.fork 3 2 18))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420800 : Winning 30 0x200003 0x420800 :=
  nodePacked 15 2 false
    [(0x7bdefbde7b9c73dc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x421002000000420, .force 2 3 (.force 63 42 (.force 61 41 (.force 60 62 (.force 45 30 (.force 29 13 (.force 47 31 (.fork 46 12 44)))))))),
    (0x184010000, .force 5 10 (.force 37 53 (.force 41 61 (.force 42 63 (.force 40 43 (.force 45 33 (.fork 60 20 30))))))),
    (0x8000040000000000, .force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_421000 : Winning 30 0x200003 0x421000 :=
  nodePacked 37 2 false
    [(0x7bde3bdedb9c6bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x421000004008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000c00120010000, .force 5 53 (.force 15 10 (.force 41 61 (.force 48 26 (.force 3 2 (.fork 33 18 45)))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_422000 : Winning 30 0x200003 0x422000 :=
  nodePacked 37 2 false
    [(0x7bde7bdefb9c5bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x21000004008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))),
    (0x8400800100010000, .force 5 53 (.force 15 10 (.force 41 61 (.force 3 2 (.force 11 7 (.fork 26 48 56)))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_424000 : Winning 30 0x200003 0x424000 :=
  nodePacked 15 2 false
    [(0x7bdefbde7b9c3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0x8421002184010000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11))))),
    (0x40000000000, .force 5 10 (.force 9 13 (.force 37 53 (.force 26 48 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_428000 : Winning 30 0x200003 0x428000 :=
  nodePacked 12 2 false
    [(0xc, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 42 63 (.force 60 28 (.fork 40 20 43))))))),
    (0x88000802080110, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 9 5 (.fork 3 2 6)))))),
    (0x9f77e9b7fd956ee0, .force 4 8 (.force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0x4000000000, .force 8 4 (.force 3 2 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x2000020000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 55 38 (.force 23 39 (.fork 63 42 43))))))),
    (0x4000140000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.fork 3 2 6))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_440400 : Winning 30 0x200003 0x440400 :=
  nodePacked 26 2 false
    [(0x7bde7bde7b9a7bdc, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x421000000000020, .force 31 16 (.force 63 42 (.force 15 47 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))),
    (0x8000000000008000, .force 16 31 (.force 3 2 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 24 28 (.force 25 27 (.force 9 57 (.fork 12 6 36))))))))))),
    (0x800180010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 42 63 (.force 40 43 (.force 60 20 (.force 15 7 (.force 45 30 (.fork 37 33 48))))))))),
    (0x2000000000, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 42 63 (.force 40 43 (.fork 60 20 52))))))),
    (0x40000000000, .force 41 61 (.force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_444000 : Winning 30 0x200003 0x444000 :=
  nodePacked 26 2 false
    [(0xc400040000008024, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 24 28 (.force 25 27 (.force 57 9 (.force 51 54 (.fork 17 29 34))))))))))),
    (0x3bde7bde7b9a3fd8, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x21800180010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))),
    (0x2000000000, .force 42 63 (.force 41 61 (.force 11 56 (.force 3 2 (.force 10 58 (.fork 15 5 7))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_480400 : Winning 30 0x200003 0x480400 :=
  nodePacked 25 2 false
    [(0xddfddddddd95d9dc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_484000 : Winning 30 0x200003 0x484000 :=
  nodePacked 25 2 false
    [(0xddfddddddd959ddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_500020 : Winning 30 0x200003 0x500020 :=
  nodePacked 51 2 false
    [(0x77f7bbbbdd8deecc, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x400422021110, .force 2 3 (.force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))),
    (0x8800044000000000, .force 2 3 (.force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800014 : Winning 30 0x200003 0x800014 :=
  nodePacked 37 3 false
    [(0xdfddddddfd5dddc8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800018 : Winning 30 0x200003 0x800018 :=
  nodePacked 5 2 false
    [(0x7bde7bdf7b5e7bc4, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x401840084018400, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x20002000000000, .force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_42100020000,
     True.intro⟩

public theorem win_200003_800024 : Winning 30 0x200003 0x800024 :=
  nodePacked 17 3 false
    [(0xc000400000008, .force 33 49 (.force 25 29 (.force 41 61 (.force 42 63 (.force 43 40 (.force 57 9 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))))),
    (0x4022041110, .force 33 49 (.force 34 51 (.force 32 35 (.force 42 63 (.force 37 47 (.fork 41 45 61)))))),
    (0x77f3f3bbdd59eec0, .force 51 34 (.force 25 29 (.force 42 63 (.force 12 38 (.fork 8 4 59))))),
    (0x88000c0000000000, .force 34 51 (.force 41 61 (.force 33 49 (.force 32 35 (.force 48 16 (.force 37 45 (.force 3 18 (.force 26 15 (.force 56 11 (.fork 60 22 52))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800028 : Winning 30 0x200003 0x800028 :=
  nodePacked 51 2 false
    [(0x7777bbbbdd5defc4, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x404422021010, .force 61 41 (.force 63 42 (.force 60 62 (.force 57 54 (.force 53 49 (.force 59 55 (.fork 58 48 56))))))),
    (0x880040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000000000820008,
     True.intro⟩

public theorem win_200003_800104 : Winning 30 0x200003 0x800104 :=
  nodePacked 37 3 false
    [(0xddddfddddd5dded8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2202020222022000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_802004 : Winning 30 0x200003 0x802004 :=
  nodePacked 37 3 false
    [(0x7bde7bdefb5e1b98, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x42100000401c460, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000800100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 48 26 (.force 60 30 (.force 52 56 (.fork 22 3 7)))))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 22 3 (.force 52 7 (.fork 48 26 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_804004 : Winning 30 0x200003 0x804004 :=
  nodePacked 10 3 false
    [(0x84010c0184010008, .force 5 15 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x7bfef3de7b5e3bd0, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 8 9 (.fork 59 25 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_804008 : Winning 30 0x200003 0x804008 :=
  nodePacked 5 2 false
    [(0x401840084018444, .force 41 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x7bde7bdf7b5e3b90, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20002000000000, .force 13 9 (.force 15 10 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 63 42 62))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_200042100000000,
     True.intro⟩

public theorem win_200003_804040 : Winning 30 0x200003 0x804040 :=
  nodePacked 15 2 false
    [(0x20800000000004, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x7fde7bde7b5e3b98, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x2000000420, .force 2 3 (.force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 46 44 (.fork 29 12 13)))))))),
    (0x1040184010000, .force 2 3 (.force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x8000000000000000, .force 3 2 (.force 10 5 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.fork 11 7 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_900010 : Winning 30 0x200003 0x900010 :=
  nodePacked 37 2 false
    [(0xdfcdddcfdd4dddcc, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220022022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_100070000,
     True.intro⟩

public theorem win_200003_900020 : Winning 30 0x200003 0x900020 :=
  nodePacked 51 2 false
    [(0x7777fbbbdd4defcc, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0x8880044022001010, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 12 25 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_904000 : Winning 30 0x200003 0x904000 :=
  nodePacked 37 2 false
    [(0xdfdddddfdd4d9ddc, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220022022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_c00010 : Winning 30 0x200003 0xc00010 :=
  nodePacked 37 2 false
    [(0xddddddddfd1dddcc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_c00020 : Winning 30 0x200003 0xc00020 :=
  nodePacked 51 2 false
    [(0x4003000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xbff4fbf1ff10ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 63 42 (.force 41 61 (.force 55 59 (.force 38 4 (.force 35 44 (.fork 3 2 19)))))),
    (0x40000000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.fork 3 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_c04000 : Winning 30 0x200003 0xc04000 :=
  nodePacked 25 2 false
    [(0xddddfddddd1d9ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000014 : Winning 30 0x200003 0x1000014 :=
  nodePacked 37 3 false
    [(0xdfdddddfdcddddc8, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220022022200, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000018 : Winning 30 0x200003 0x1000018 :=
  nodePacked 37 2 false
    [(0xdfdddddddcddddc4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000024 : Winning 30 0x200003 0x1000024 :=
  nodePacked 25 3 false
    [(0x3f77bbbfdc9deec8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x88404020421010, .force 41 61 (.force 57 9 (.force 42 63 (.force 59 8 (.force 56 58 (.force 11 26 (.fork 43 27 40))))))),
    (0xc000040000000100, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 22 3 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000028 : Winning 30 0x200003 0x1000028 :=
  nodePacked 51 2 false
    [(0x7777bbbbdcddefc4, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x404422021010, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x8880040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000104 : Winning 30 0x200003 0x1000104 :=
  nodePacked 37 3 false
    [(0xdcddfcdddcddded8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2202020222022000, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_200000b0000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20000070000000,
     True.intro⟩

public theorem win_200003_1002004 : Winning 30 0x200003 0x1002004 :=
  nodePacked 37 3 false
    [(0x7bde7bdefade1b98, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x42100000401c460, .force 41 61 (.force 45 33 (.force 42 63 (.force 47 32 (.force 44 46 (.force 35 38 (.fork 43 39 40))))))),
    (0x8000840100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1004004 : Winning 30 0x200003 0x1004004 :=
  nodePacked 10 3 false
    [(0x7bfefbde7ade3bd8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 8 9 (.force 43 40 (.fork 59 25 27))))))),
    (0x8401040184010000, .force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1004008 : Winning 30 0x200003 0x1004008 :=
  nodePacked 25 2 false
    [(0xddddfddddcdd9dd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1010004 : Winning 30 0x200003 0x1010004 :=
  nodePacked 25 3 false
    [(0xddfdfdddccccddd8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_200000000b0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_200000000e0000,
     True.intro⟩

public theorem win_200003_1010008 : Winning 30 0x200003 0x1010008 :=
  nodePacked 25 2 false
    [(0xddddfdddccccddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000b0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000e0000,
     True.intro⟩

public theorem win_200003_1020004 : Winning 30 0x200003 0x1020004 :=
  nodePacked 26 3 false
    [(0x7bfefbde7adc7bd8, .force 16 31 (.force 48 32 (.force 15 37 (.force 42 63 (.fork 10 5 58))))),
    (0x8400040000008420, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x2100010000, .force 42 63 (.force 10 58 (.force 5 15 (.force 9 13 (.force 11 8 (.fork 41 56 61)))))),
    (0x1000080000000, .force 41 61 (.force 11 56 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 15 7 (.fork 10 5 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1020008 : Winning 30 0x200003 0x1020008 :=
  nodePacked 26 2 false
    [(0x7bfe7bde7adc7bd4, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x802180018020, .force 41 61 (.force 11 56 (.force 42 63 (.force 10 58 (.force 8 9 (.force 59 25 (.fork 43 27 40))))))),
    (0x40000000400, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0x401000000000000, .force 31 16 (.force 61 41 (.force 63 42 (.force 15 47 (.force 60 62 (.force 45 30 (.force 13 29 (.fork 5 9 10)))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1100010 : Winning 30 0x200003 0x1100010 :=
  nodePacked 48 2 false
    [(0x7bcefbce7ace7fcc, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8420042084008020, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100000000, .force 3 2 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))]
    [16, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_200030002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_200070000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_2000b0000,
     True.intro⟩

public theorem win_200003_1100020 : Winning 30 0x200003 0x1100020 :=
  nodePacked 16 2 false
    [(0x50000000c044000c, .force 48 32 (.force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))),
    (0xffefdfc3a8affd0, .force 48 32 (.force 3 2 (.force 41 61 (.force 22 60 (.force 26 31 (.fork 18 30 33)))))),
    (0x4000000, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x1020300000000, .force 2 3 (.force 26 31 (.force 42 63 (.force 22 62 (.force 18 30 (.force 17 19 (.fork 34 50 51))))))),
    (0xa000000000000000, .force 48 32 (.force 3 2 (.force 18 33 (.force 17 19 (.force 26 31 (.force 22 30 (.force 60 41 (.force 52 56 (.fork 37 7 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1104000 : Winning 30 0x200003 0x1104000 :=
  nodePacked 16 2 false
    [(0x7bde7bde7ace3fdc, .force 63 42 (.force 48 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842000008020, .force 3 2 (.force 48 32 (.force 18 33 (.force 17 19 (.force 26 31 (.force 22 30 (.fork 41 60 61))))))),
    (0x84000000, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x1000100000000, .force 41 61 (.force 3 2 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1110000 : Winning 30 0x200003 0x1110000 :=
  nodePacked 28 2 false
    [(0xfff00b30e8e4ff8, .force 61 41 (.force 63 42 (.force 60 62 (.force 12 44 (.force 29 46 (.force 30 31 (.fork 45 13 15))))))),
    (0xfd4cc0009000, .force 3 2 (.force 41 61 (.force 22 60 (.force 25 19 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37)))))))),
    (0x4000000020002000, .force 41 61 (.force 3 2 (.force 60 22 (.force 42 63 (.force 12 44 (.force 9 6 (.force 25 57 (.fork 8 4 59)))))))),
    (0x400000, .force 61 41 (.force 63 42 (.force 60 62 (.force 2 3 (.force 12 44 (.force 29 46 (.force 45 13 (.fork 30 15 31)))))))),
    (0x20000000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 25 19 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38)))))))),
    (0x1000000000000000, .force 2 3 (.force 42 63 (.force 61 41 (.force 22 62 (.force 25 19 (.force 8 59 (.force 17 29 (.force 51 34 (.fork 12 4 38))))))))),
    (0x8000000000000000, .force 3 2 (.force 41 61 (.force 60 22 (.force 12 44 (.force 4 8 (.force 9 6 (.force 38 55 (.fork 25 51 57))))))))]
    [2, 61] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210081_100000070,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_210081_80000070,
     True.intro⟩

public theorem win_200003_1120000 : Winning 30 0x200003 0x1120000 :=
  nodePacked 16 2 false
    [(0x7bdefbde7acc7fdc, .force 48 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8420040000000020, .force 48 32 (.force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.fork 26 15 31)))))),
    (0x84008000, .force 3 2 (.force 48 32 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))),
    (0x1002100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1400010 : Winning 30 0x200003 0x1400010 :=
  nodePacked 37 2 false
    [(0xdfdddddddc9dddcc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 3 2 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1400020 : Winning 30 0x200003 0x1400020 :=
  nodePacked 25 2 false
    [(0x77f7bbbbdc9deecc, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8404420021010, .force 41 61 (.force 57 9 (.force 42 63 (.force 59 8 (.force 56 58 (.force 11 26 (.fork 43 27 40))))))),
    (0x8800040000000100, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1404000 : Winning 30 0x200003 0x1404000 :=
  nodePacked 37 2 false
    [(0xdfdddddddc9d9ddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 3 2 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1410000 : Winning 30 0x200003 0x1410000 :=
  nodePacked 25 2 false
    [(0x77f7bbbbcc8ceeec, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8808444400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10000000b0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10000000e0000,
     True.intro⟩

public theorem win_200003_1420000 : Winning 30 0x200003 0x1420000 :=
  nodePacked 15 2 false
    [(0x7bdefbde7a9c7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x421002100010420, .force 2 3 (.force 63 42 (.force 47 31 (.force 61 41 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44)))))))),
    (0x8000040084000000, .force 2 3 (.force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000c : Winning 30 0x200003 0x200000c :=
  nodePacked 48 4 false
    [(0x7bfe73de795e7bd0, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x400802000800420, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 63))))))),
    (0x80018000, .force 61 41 (.force 63 42 (.force 53 58 (.force 5 37 (.force 49 57 (.force 9 13 (.force 51 50 (.fork 17 33 34)))))))),
    (0x4000000, .force 32 16 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 17 49 (.fork 34 35 51))))))),
    (0x100000000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 33 45 (.force 49 17 (.force 50 51 (.force 26 15 (.force 16 31 (.force 38 14 (.force 55 4 (.force 52 54 (.fork 56 11 60))))))))))))),
    (0x40000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0x8000080000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000014 : Winning 30 0x200003 0x2000014 :=
  nodePacked 37 3 false
    [(0x7fde7bde79de7bc8, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000008420, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8001840184010000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000018 : Winning 30 0x200003 0x2000018 :=
  nodePacked 37 2 false
    [(0x73de7bdf79de7ac4, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0xc21000004010520, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x80008000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 42 63 (.fork 32 35 47)))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 15 10 (.force 12 14 (.force 26 48 (.force 31 16 (.force 63 47 (.force 29 46 (.fork 61 41 45))))))))),
    (0x8000800000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.force 15 10 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000024 : Winning 30 0x200003 0x2000024 :=
  nodePacked 17 3 false
    [(0xd01d9d0fdd9ffd8, .force 49 33 (.force 61 41 (.force 57 53 (.force 51 34 (.force 60 54 (.fork 63 42 62)))))),
    (0x276202300040000, .force 34 51 (.force 41 61 (.force 42 63 (.force 38 46 (.force 40 43 (.force 44 35 (.force 60 20 (.force 12 28 (.fork 4 8 55))))))))),
    (0x88000400000000, .force 33 49 (.force 41 61 (.force 37 45 (.force 42 63 (.force 32 47 (.force 48 16 (.force 40 43 (.force 60 20 (.fork 3 18 22))))))))),
    (0x800000000, .force 33 49 (.force 41 61 (.force 37 45 (.force 42 63 (.force 32 47 (.force 48 16 (.force 3 18 (.force 60 22 (.fork 40 20 43))))))))),
    (0x3000020000000000, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 42 63 (.force 37 47 (.force 38 46 (.force 39 36 (.force 55 4 (.force 7 23 (.fork 15 11 26)))))))))))),
    (0xc000040000000000, .force 33 49 (.force 34 51 (.force 41 61 (.force 37 45 (.force 32 35 (.force 48 16 (.force 3 18 (.force 26 15 (.force 56 11 (.fork 60 22 52))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000028 : Winning 30 0x200003 0x2000028 :=
  nodePacked 48 2 false
    [(0xdd0010004400f04, .force 32 16 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 17 49 (.fork 34 35 51))))))),
    (0x4f0fff99ff0d0, .force 61 41 (.force 63 42 (.force 60 62 (.force 52 56 (.force 53 58 (.force 54 55 (.fork 57 49 51))))))),
    (0x422a040000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0x8000080000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23)))))))))]
    [41, 60, 61] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_6000101000,
     moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_20001b_8002000101004),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_80002000101000,
     True.intro⟩

public theorem win_200003_2000044 : Winning 30 0x200003 0x2000044 :=
  nodePacked 37 3 false
    [(0x7fde7bde79de3b98, .force 42 63 (.force 32 47 (.force 5 53 (.force 48 16 (.fork 15 10 26))))),
    (0x21000004010020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x80008000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 42 47 63)))))),
    (0x800100000000, .force 5 53 (.force 9 13 (.force 41 61 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))),
    (0x8000040000000000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 15 26 (.fork 5 10 53)))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2022000000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_222000000001000,
     True.intro⟩

public theorem win_200003_2000084 : Winning 30 0x200003 0x2000084 :=
  nodePacked 37 3 false
    [(0x7fde7bde79de7b58, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000008420, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8001840184010000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000404 : Winning 30 0x200003 0x2000404 :=
  nodePacked 37 3 false
    [(0x33defbde799e3a98, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0xc21000004410120, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x180008000, .force 53 5 (.force 61 41 (.force 57 49 (.force 63 42 (.force 58 48 (.force 59 56 (.force 51 55 (.fork 60 54 62)))))))),
    (0xc000040000000000, .force 53 5 (.force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 26 15 (.force 56 11 (.fork 60 22 52)))))))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2022000000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2220000000001000,
     True.intro⟩

public theorem win_200003_2000408 : Winning 30 0x200003 0x2000408 :=
  nodePacked 37 2 false
    [(0x73defbde79de7254, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0xc210000040109a0, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x180008000, .force 61 41 (.force 53 5 (.force 57 49 (.force 63 42 (.force 60 62 (.force 40 20 (.force 51 54 (.force 59 55 (.fork 58 48 56))))))))),
    (0x8000040000000000, .force 53 5 (.force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 35 32 (.force 38 44 (.force 55 4 (.force 52 54 (.force 7 22 (.fork 39 23 36)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000804 : Winning 30 0x200003 0x2000804 :=
  nodePacked 37 3 false
    [(0x7fde7bde79de73d8, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x21000084018420, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8000840100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2002004 : Winning 30 0x200003 0x2002004 :=
  nodePacked 37 3 false
    [(0x7fde7bde79de5bd8, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x21000084018420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000840100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2004004 : Winning 30 0x200003 0x2004004 :=
  nodePacked 37 3 false
    [(0x7fde7bde79de3b98, .force 42 63 (.force 32 47 (.force 5 53 (.force 48 16 (.fork 15 10 26))))),
    (0x21000004010020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x100008000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 42 63 (.force 40 43 (.force 60 20 (.force 38 46 (.force 44 35 (.force 12 28 (.fork 4 8 55))))))))))),
    (0x8000840080000000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 15 26 (.fork 5 10 53)))))))))]
    [6, 10] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_222000000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2220000000001000,
     True.intro⟩

public theorem win_200003_2004008 : Winning 30 0x200003 0x2004008 :=
  nodePacked 37 2 false
    [(0x73defbde79de3ad4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0xc21000004010520, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x8000040080008000, .force 53 5 (.force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 35 32 (.force 38 44 (.force 55 4 (.force 52 54 (.force 7 22 (.fork 39 23 36))))))))))),
    (0x100000000, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
