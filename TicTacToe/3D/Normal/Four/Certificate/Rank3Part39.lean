module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_50000008 : Winning 30 0x200003 0x50000008 :=
  nodePacked 25 2 false
    [(0xddddfddd0dddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022280002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 42 63 (.fork 8 11 59))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4002000040004,
     True.intro⟩

public theorem win_200003_50100000 : Winning 30 0x200003 0x50100000 :=
  nodePacked 16 2 false
    [(0x7bde7bde0bce7bdc, .force 48 32 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x8420840000000420, .force 3 2 (.force 41 61 (.force 48 32 (.force 33 18 (.force 37 45 (.fork 26 15 31)))))),
    (0x1002120008000, .force 31 26 (.force 3 2 (.force 63 42 (.force 23 43 (.force 19 27 (.force 51 35 (.fork 17 18 34))))))),
    (0x4000000, .force 32 48 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 17 49 (.fork 34 35 51)))))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200013_d0000000100000,
     True.intro⟩

public theorem win_200003_50400000 : Winning 30 0x200003 0x50400000 :=
  nodePacked 25 2 false
    [(0xcfdddddf89995dd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x302222200000a228, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [18, 26, 29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7000000040000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d000000040000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_5000000040004,
     True.intro⟩

public theorem win_200003_60000004 : Winning 30 0x200003 0x60000004 :=
  nodePacked 37 3 false
    [(0xdfdddddd0dddddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x2002220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [28, 31] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_120000001000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_120010000000100,
     True.intro⟩

public theorem win_200003_60000008 : Winning 30 0x200003 0x60000008 :=
  nodePacked 37 2 false
    [(0x7bdefbde0bde7bd4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000020, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8401040104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [28, 31] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_100002001000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_100012000000100,
     True.intro⟩

public theorem win_200003_60100000 : Winning 30 0x200003 0x60100000 :=
  nodePacked 31 2 false
    [(0x7fde7bdf0ace7bdc, .force 26 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x21000015010420, .force 3 2 (.force 63 42 (.force 23 43 (.force 27 19 (.force 15 47 (.force 39 51 (.fork 7 11 55))))))),
    (0x802000008000, .force 16 26 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 23 27 (.fork 63 42 43))))))),
    (0x8000040000000000, .force 26 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_60400000 : Winning 30 0x200003 0x60400000 :=
  nodePacked 25 2 false
    [(0xea00400000445c, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 57 9 (.fork 56 26 58))))))),
    (0x9d15d9bf099b88a0, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x40000000100, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19))))))))),
    (0x6200220000002200, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x1000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 3 2 (.force 51 34 (.force 35 19 (.force 38 44 (.force 55 4 (.fork 63 42 59)))))))))))]
    [18, 26, 28, 31] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7000000000004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d000000000004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_5000000040004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_5000400000004,
     True.intro⟩

public theorem win_200003_70000000 : Winning 30 0x200003 0x70000000 :=
  nodePacked 31 2 false
    [(0x7bde7bde0bde7bdc, .force 63 42 (.force 15 47 (.force 5 10 (.force 37 53 (.fork 26 16 48))))),
    (0x421802104018420, .force 3 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 26 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 37 48 (.fork 5 10 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000014 : Winning 30 0x200003 0x80000014 :=
  nodePacked 37 3 false
    [(0xdfdddddf5dddddc8, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x2002220022022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000018 : Winning 30 0x200003 0x80000018 :=
  nodePacked 37 2 false
    [(0xdfdddddd5dddddc4, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000024 : Winning 30 0x200003 0x80000024 :=
  nodePacked 17 3 false
    [(0x77f37bbb0dd96ec8, .force 25 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x800800072049110, .force 33 49 (.force 41 61 (.force 34 51 (.force 35 32 (.force 38 44 (.fork 42 46 63)))))),
    (0xc000400000000, .force 25 29 (.force 49 33 (.force 41 61 (.force 57 9 (.force 42 63 (.force 59 8 (.force 56 58 (.force 11 26 (.fork 43 27 40))))))))),
    (0x8000044000000000, .force 51 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000028 : Winning 30 0x200003 0x80000028 :=
  nodePacked 51 2 false
    [(0x7777fbbb5dddee04, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x44220211d0, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x40000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 37 13 (.force 38 12 (.force 39 36 (.fork 15 26 27))))))))),
    (0x8080000000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 37 13 (.force 12 38 (.force 8 4 (.fork 42 47 59))))))))),
    (0x800000000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 37 13 (.force 12 38 (.force 8 4 (.fork 42 47 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000104 : Winning 30 0x200003 0x80000104 :=
  nodePacked 17 3 false
    [(0xdddddddd5ddddcd8, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.fork 25 13 29))))),
    (0x2222222200002220, .force 51 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x22000000, .force 33 49 (.force 41 61 (.force 34 51 (.force 35 32 (.force 38 44 (.fork 42 46 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80002004 : Winning 30 0x200003 0x80002004 :=
  nodePacked 37 3 false
    [(0x7fde7bde7bde1b98, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x2100000401c460, .force 42 63 (.force 47 32 (.force 41 61 (.force 45 33 (.force 43 40 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000840100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80004004 : Winning 30 0x200003 0x80004004 :=
  nodePacked 5 3 false
    [(0xdfdddddf5ddd9998, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x220000000040, .force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))))))),
    (0x22022200, .force 37 53 (.force 41 61 (.force 42 63 (.force 40 43 (.force 45 33 (.force 60 20 (.fork 15 10 30))))))),
    (0x22002000000000, .force 9 13 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x2000000000000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 48 18 (.fork 32 16 47)))))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_80004404,
     True.intro⟩

public theorem win_200003_80004008 : Winning 30 0x200003 0x80004008 :=
  nodePacked 25 2 false
    [(0xddddfddd5ddd9dd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010004 : Winning 30 0x200003 0x80010004 :=
  nodePacked 25 3 false
    [(0xddddfddd5ddcddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010008 : Winning 30 0x200003 0x80010008 :=
  nodePacked 25 2 false
    [(0xddddfddd5ddcddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020004 : Winning 30 0x200003 0x80020004 :=
  nodePacked 15 3 false
    [(0x7fde7bde7bdc3b98, .force 5 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x4460, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26)))))))),
    (0x21802100010000, .force 61 41 (.force 5 10 (.force 13 9 (.force 45 29 (.force 63 42 (.fork 60 30 62)))))),
    (0x8000040004000000, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020008 : Winning 30 0x200003 0x80020008 :=
  nodePacked 5 2 false
    [(0x7fde73de7b5c7bd4, .force 15 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x8400, .force 9 13 (.force 37 53 (.force 41 61 (.force 42 63 (.force 47 32 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))))),
    (0x21802104810000, .force 13 9 (.force 61 41 (.force 45 29 (.force 63 42 (.force 60 62 (.fork 15 10 30)))))),
    (0x80000c0000000000, .force 37 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80100010 : Winning 30 0x200003 0x80100010 :=
  nodePacked 37 2 false
    [(0x7fce7bce7bce7bcc, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))),
    (0x8001840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_100000b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_10000070000,
     True.intro⟩

public theorem win_200003_80100020 : Winning 30 0x200003 0x80100020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xfff0fff17fc0ffd0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80104000 : Winning 30 0x200003 0x80104000 :=
  nodePacked 25 2 false
    [(0xdfdddddf5dcd9ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80110000 : Winning 30 0x200003 0x80110000 :=
  nodePacked 25 2 false
    [(0x7777fbbb0cccefec, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x8888044440001010, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4000b0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400070000,
     True.intro⟩

public theorem win_200003_80120000 : Winning 30 0x200003 0x80120000 :=
  nodePacked 15 2 false
    [(0x7fde7bde7bcc7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 48 26 (.fork 32 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 22 60 (.force 26 56 (.force 48 37 (.fork 18 30 33))))))),
    (0x8021842104010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80400010 : Winning 30 0x200003 0x80400010 :=
  nodePacked 37 2 false
    [(0x7bde7bde7b9e7bcc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x8401840104018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80400020 : Winning 30 0x200003 0x80400020 :=
  nodePacked 51 2 false
    [(0x4003000a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xbff4fbf17f90ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25)))))),
    (0x40000000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.fork 3 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80404000 : Winning 30 0x200003 0x80404000 :=
  nodePacked 37 2 false
    [(0xdfdddddd5d9d9ddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2002220222022200, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80410000 : Winning 30 0x200003 0x80410000 :=
  nodePacked 25 2 false
    [(0xddcdfddd5d9cdd5c, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x22320222000022a0, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80420000 : Winning 30 0x200003 0x80420000 :=
  nodePacked 15 2 false
    [(0x7bde7bde7b9c7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26)))))))),
    (0x8421802104010000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11))))),
    (0x40000000000, .force 5 10 (.force 9 13 (.force 37 53 (.force 26 48 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_90000004 : Winning 30 0x200003 0x90000004 :=
  nodePacked 29 3 false
    [(0xdfdddddf4dddddd8, .force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x2020000, .force 63 42 (.force 12 46 (.force 61 41 (.force 13 45 (.force 15 14 (.fork 5 9 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_90000008 : Winning 30 0x200003 0x90000008 :=
  nodePacked 29 2 false
    [(0x7f77bbbb4dddeee4, .force 25 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444400001110, .force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020000, .force 63 42 (.force 61 41 (.force 13 45 (.force 12 46 (.force 15 14 (.fork 5 9 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_90100000 : Winning 30 0x200003 0x90100000 :=
  nodePacked 25 2 false
    [(0xdfdddddf4cccdddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [16, 24, 29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400070000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4000d0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400050004,
     True.intro⟩

public theorem win_200003_90400000 : Winning 30 0x200003 0x90400000 :=
  nodePacked 25 2 false
    [(0xcfdddddf4d9dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000002228, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000400040004,
     True.intro⟩

public theorem win_200003_a0000004 : Winning 30 0x200003 0xa0000004 :=
  nodePacked 37 3 false
    [(0xdfdddddd0dddddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 47 32 (.force 43 40 (.force 35 39 (.fork 44 38 46))))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20010001000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_120010000000100,
     True.intro⟩

public theorem win_200003_b0000000 : Winning 30 0x200003 0xb0000000 :=
  nodePacked 30 2 false
    [(0x8, .force 63 42 (.force 61 41 (.force 60 62 (.force 15 45 (.force 5 10 (.force 37 53 (.force 13 9 (.force 25 49 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))))))),
    (0x4fffc1ff0f0fcff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x3000200000003000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 18 26 (.force 33 48 (.force 17 49 (.force 51 34 (.fork 19 16 35))))))))),
    (0xc0000900000, .force 3 2 (.force 41 61 (.force 22 60 (.force 18 26 (.force 33 48 (.force 17 49 (.force 51 34 (.fork 19 16 35)))))))),
    (0x400000, .force 2 3 (.force 63 42 (.force 61 41 (.force 60 62 (.force 15 45 (.force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 37 53 (.force 40 20 (.force 24 56 (.fork 48 26 36))))))))))))),
    (0x120000000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 26 18 (.force 10 58 (.force 15 5 (.force 60 45 (.fork 20 23 40))))))))]
    [2, 63] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_224001_20000444,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_224001_40000000444,
     True.intro⟩

public theorem win_200003_c0000004 : Winning 30 0x200003 0xc0000004 :=
  nodePacked 29 3 false
    [(0xcfdddddf1ddd5dd8, .force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x302222200000a220, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x2020000, .force 61 41 (.force 13 45 (.force 63 42 (.force 12 46 (.force 15 14 (.force 62 60 (.fork 5 9 10)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_c0000008 : Winning 30 0x200003 0xc0000008 :=
  nodePacked 29 2 false
    [(0xcfdddddf1d9d5dd4, .force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x302222200040a220, .force 25 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x2020000, .force 61 41 (.force 13 45 (.force 63 42 (.force 12 46 (.force 8 4 (.force 60 62 (.force 14 15 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_c0100000 : Winning 30 0x200003 0xc0100000 :=
  nodePacked 29 2 false
    [(0xcfdddddf1dcd5ddc, .force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x302222200000a220, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x2020000, .force 61 41 (.force 13 45 (.force 9 5 (.force 3 2 (.force 12 6 (.fork 63 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_c0400000 : Winning 30 0x200003 0xc0400000 :=
  nodePacked 25 2 false
    [(0xcfdddddf19995dd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x302222200000a228, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [18, 26, 29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7000400000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d000400000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_5000400000004,
     True.intro⟩

public theorem win_200003_d0000000 : Winning 30 0x200003 0xd0000000 :=
  nodePacked 29 2 false
    [(0x30000a0000d0000c, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xffff1ff0f0ffff0, .force 41 61 (.force 3 2 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0xc000040000000000, .force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_e0000000 : Winning 30 0x200003 0xe0000000 :=
  nodePacked 28 2 false
    [(0x400004, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 12 44 (.force 4 8 (.force 38 55 (.force 51 25 (.fork 34 17 46))))))))),
    (0x8, .force 61 41 (.force 63 42 (.force 60 62 (.force 40 20 (.force 44 12 (.force 32 36 (.force 48 16 (.force 52 56 (.force 53 58 (.force 57 49 (.fork 54 51 55))))))))))),
    (0x4fffd1ff0f0f5ff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x220000002000, .force 2 3 (.force 42 63 (.force 22 62 (.force 25 19 (.force 8 59 (.force 12 4 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000080000908000, .force 41 61 (.force 3 2 (.force 60 22 (.force 12 44 (.force 4 8 (.force 9 6 (.force 38 55 (.fork 25 51 57)))))))),
    (0x40000000000, .force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 16 24 (.force 48 32 (.force 18 33 (.fork 19 17 25)))))))),
    (0x3000000000000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 25 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000104 : Winning 30 0x200003 0x100000104 :=
  nodePacked 25 3 false
    [(0xdfdddddedddddcd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 3 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000204 : Winning 30 0x200003 0x100000204 :=
  nodePacked 25 3 false
    [(0x7777fbbaddddece8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x8888044000001110, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x420020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 40 43 (.force 60 20 (.force 28 44 (.fork 22 3 19))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000404 : Winning 30 0x200003 0x100000404 :=
  nodePacked 5 3 false
    [(0xdfdddddcfddd9098, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x2022300, .force 37 53 (.force 41 61 (.force 45 33 (.force 42 63 (.force 40 43 (.force 60 20 (.force 15 30 (.force 48 26 (.force 52 56 (.fork 22 3 7)))))))))),
    (0x2000000800, .force 42 63 (.force 9 13 (.force 41 61 (.force 25 57 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34)))))))),
    (0x220200000000, .force 37 53 (.force 42 63 (.force 13 9 (.force 25 49 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34)))))))),
    (0x22000000000000, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55)))))))),
    (0x2000000000000000, .force 13 9 (.force 37 53 (.force 42 63 (.force 49 25 (.force 33 17 (.force 41 45 (.force 40 43 (.force 60 20 (.force 3 22 (.force 48 18 (.force 26 15 (.fork 56 11 52))))))))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_100000444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_100004404,
     True.intro⟩

public theorem win_200003_100000408 : Winning 30 0x200003 0x100000408 :=
  nodePacked 25 2 false
    [(0xddddfddcddddd9d4, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.force 56 26 (.fork 57 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000804 : Winning 30 0x200003 0x100000804 :=
  nodePacked 25 3 false
    [(0xddddfddcddddd5d8, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 41 61 (.force 57 9 (.force 60 54 (.fork 40 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100001004 : Winning 30 0x200003 0x100001004 :=
  nodePacked 37 3 false
    [(0xdfdddddcddddcdd8, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 3 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))))),
    (0x2002220222022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100002004 : Winning 30 0x200003 0x100002004 :=
  nodePacked 38 3 false
    [(0x7777bbbafdddcee8, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x80000000001110, .force 42 63 (.force 41 61 (.force 35 44 (.force 40 43 (.force 60 20 (.force 3 22 (.force 51 19 (.fork 34 17 46)))))))),
    (0x8808440002020000, .force 4 55 (.force 41 61 (.force 44 35 (.force 12 8 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x400000000, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100004004 : Winning 30 0x200003 0x100004004 :=
  nodePacked 10 3 false
    [(0xdfdddddedddd19d8, .force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x220202002a020, .force 42 63 (.force 26 58 (.force 41 61 (.force 11 56 (.force 8 9 (.force 59 25 (.fork 43 27 40))))))),
    (0x2000200, .force 15 5 (.force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 3 7 (.force 40 43 (.fork 60 20 22)))))))),
    (0x20000000000, .force 5 15 (.force 42 63 (.force 13 9 (.force 37 53 (.force 25 49 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))))))),
    (0x20000000000000, .force 5 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))))))),
    (0x2000000000000000, .force 5 15 (.force 13 9 (.force 37 53 (.force 42 63 (.force 49 25 (.force 33 17 (.force 41 45 (.force 40 43 (.force 60 20 (.force 3 22 (.force 26 58 (.force 48 18 (.fork 56 11 52)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100004008 : Winning 30 0x200003 0x100004008 :=
  nodePacked 25 2 false
    [(0xddddfddcdddd9dd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100008004 : Winning 30 0x200003 0x100008004 :=
  nodePacked 25 3 false
    [(0xddddfddcdddd5dd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 59 8 (.force 56 58 (.force 11 26 (.fork 43 27 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100100400 : Winning 30 0x200003 0x100100400 :=
  nodePacked 25 2 false
    [(0xdfdddddeddcdd9dc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100104000 : Winning 30 0x200003 0x100104000 :=
  nodePacked 25 2 false
    [(0xdfdddddeddcd9ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100400400 : Winning 30 0x200003 0x100400400 :=
  nodePacked 25 2 false
    [(0x7777fbbadd9deaec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8888044400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100404000 : Winning 30 0x200003 0x100404000 :=
  nodePacked 25 2 false
    [(0xddddfddcdd9d9ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_101000004 : Winning 30 0x200003 0x101000004 :=
  nodePacked 25 3 false
    [(0xdfdddddedcddddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_102000004 : Winning 30 0x200003 0x102000004 :=
  nodePacked 37 3 false
    [(0x7bde7bde79de3b98, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))))),
    (0xc440, .force 53 5 (.force 61 41 (.force 57 49 (.force 63 42 (.force 58 48 (.force 59 56 (.force 51 55 (.fork 60 54 62)))))))),
    (0x8401840084010000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_104000004 : Winning 30 0x200003 0x104000004 :=
  nodePacked 25 3 false
    [(0x7777fbbad9ddeee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8888044400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_108000004 : Winning 30 0x200003 0x108000004 :=
  nodePacked 25 3 false
    [(0xdfddddded5ddddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 43 40 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_110000004 : Winning 30 0x200003 0x110000004 :=
  nodePacked 25 3 false
    [(0xdfdddddecdddddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_110000008 : Winning 30 0x200003 0x110000008 :=
  nodePacked 25 2 false
    [(0xcfdddddecd9dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000402220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_110100000 : Winning 30 0x200003 0x110100000 :=
  nodePacked 25 2 false
    [(0xdfdddddeccccdddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [16, 24] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20070000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_200d0000,
     True.intro⟩

public theorem win_200003_110400000 : Winning 30 0x200003 0x110400000 :=
  nodePacked 25 2 false
    [(0xcfdddddecd9dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000002228, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
