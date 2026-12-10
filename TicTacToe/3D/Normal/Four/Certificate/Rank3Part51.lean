module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_88010000000 : Winning 30 0x200003 0x88010000000 :=
  nodePacked 35 2 false
    [(0x4777e133c5dde6ec, .force 41 61 (.force 63 42 (.force 38 44 (.force 55 4 (.force 51 59 (.force 17 34 (.fork 25 12 29))))))),
    (0x8880144008001910, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))),
    (0x8000422020000, .force 3 2 (.force 41 61 (.force 38 44 (.force 4 55 (.force 22 60 (.force 12 8 (.fork 6 9 54))))))),
    (0x3000020000000000, .force 42 63 (.force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_88040000000 : Winning 30 0x200003 0x88040000000 :=
  nodePacked 35 2 false
    [(0x5777a133bd5dee6c, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))))),
    (0x8880544000801190, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))),
    (0x8000402020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 38 44 (.force 4 55 (.force 12 8 (.fork 6 9 54))))))),
    (0x2000020000000000, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_90000000010 : Winning 30 0x200003 0x90000000010 :=
  nodePacked 37 2 false
    [(0xdfddd0ddfdddddcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20040000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220202022200, .force 42 63 (.force 5 53 (.force 15 10 (.force 48 26 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_90000000020 : Winning 30 0x200003 0x90000000020 :=
  nodePacked 51 2 false
    [(0x3020a000d0004, .force 42 63 (.force 34 17 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xfff4f0f1ffd0ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x40400020000, .force 41 61 (.force 3 2 (.force 19 35 (.force 22 60 (.force 25 28 (.force 9 57 (.fork 12 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_90000000400 : Winning 30 0x200003 0x90000000400 :=
  nodePacked 25 2 false
    [(0xddddf4ddddddd9dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_90000004000 : Winning 30 0x200003 0x90000004000 :=
  nodePacked 25 2 false
    [(0xddfdd4dddddd9ddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_90010000000 : Winning 30 0x200003 0x90010000000 :=
  nodePacked 25 2 false
    [(0xddddf4ddcddddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 8 4 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_90040000000 : Winning 30 0x200003 0x90040000000 :=
  nodePacked 37 2 false
    [(0xddddd4ddbddddddc, .force 41 61 (.force 5 53 (.force 13 9 (.force 49 25 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_a0000000010 : Winning 30 0x200003 0xa0000000010 :=
  nodePacked 17 2 false
    [(0x8000d000c, .force 49 33 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.fork 51 34 50))))))),
    (0xfff4f0f1ffd0ffe0, .force 3 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x200000000, .force 2 3 (.force 34 51 (.force 18 50 (.force 19 16 (.force 25 29 (.force 22 28 (.fork 42 62 63))))))),
    (0x8000400000000, .force 2 3 (.force 49 33 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))))),
    (0x3010000000000, .force 42 63 (.force 3 2 (.force 51 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_e0000010000,
     True.intro⟩

public theorem win_200003_a0000000020 : Winning 30 0x200003 0xa0000000020 :=
  nodePacked 17 2 false
    [(0x3000b0005000c, .force 51 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xfff4f0f0ffd8ffd0, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x400000000, .force 42 63 (.force 3 2 (.force 33 49 (.force 25 29 (.force 18 48 (.force 19 16 (.force 8 59 (.force 12 4 (.fork 51 35 38))))))))),
    (0x10000000000, .force 42 63 (.force 3 2 (.force 33 49 (.force 25 29 (.force 18 48 (.force 19 16 (.force 8 59 (.force 12 4 (.fork 51 34 35))))))))),
    (0x8000000000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 25 29 (.force 26 31 (.force 24 27 (.force 42 63 (.force 10 58 (.force 12 36 (.fork 8 4 59)))))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_e0000020000,
     True.intro⟩

public theorem win_200003_a0000004000 : Winning 30 0x200003 0xa0000004000 :=
  nodePacked 5 2 false
    [(0x10000003ad4, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x8408, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0xfffff0ffffdf0100, .force 3 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_e0000004000,
     True.intro⟩

public theorem win_200003_a0010000000 : Winning 30 0x200003 0xa0010000000 :=
  nodePacked 17 2 false
    [(0x3010300050004, .force 42 63 (.force 51 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))),
    (0x8000c00000008, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))))),
    (0xfff4f0f0efd8fff0, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_100e0000000000,
     True.intro⟩

public theorem win_200003_a0040000000 : Winning 30 0x200003 0xa0040000000 :=
  nodePacked 5 2 false
    [(0x10000003ad4, .force 42 63 (.force 15 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x8408, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0xfffff0ffbfdf4100, .force 3 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_e0040000000,
     True.intro⟩

public theorem win_200003_c0000000010 : Winning 30 0x200003 0xc0000000010 :=
  nodePacked 17 2 false
    [(0xddfdd1ddddddddcc, .force 41 61 (.force 49 33 (.force 25 29 (.force 9 57 (.fork 13 5 37))))),
    (0x2200202022002220, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x2000200000000, .force 41 61 (.force 3 2 (.force 51 34 (.force 35 19 (.force 38 44 (.fork 25 12 29))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_e0000010000,
     True.intro⟩

public theorem win_200003_c0000000020 : Winning 30 0x200003 0xc0000000020 :=
  nodePacked 17 2 false
    [(0x4003000b00050004, .force 51 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0xbff4f0f0ff98ffd0, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x10400000000, .force 41 61 (.force 33 49 (.force 25 29 (.force 3 2 (.force 18 48 (.force 19 16 (.fork 22 28 60))))))),
    (0x8000000000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.fork 41 45 61)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_e0000020000,
     True.intro⟩

public theorem win_200003_c0010000000 : Winning 30 0x200003 0xc0010000000 :=
  nodePacked 17 2 false
    [(0xddfdd1dd0ddddddc, .force 41 61 (.force 49 33 (.force 25 29 (.force 9 57 (.fork 13 5 37))))),
    (0x22002020e2002220, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x2000200000000, .force 41 61 (.force 3 2 (.force 51 34 (.force 35 19 (.force 38 44 (.fork 25 12 29))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_100e0000000000,
     True.intro⟩

public theorem win_200003_100000000014 : Winning 30 0x200003 0x100000000014 :=
  nodePacked 37 3 false
    [(0xdfddcdddfdddddc8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000000018 : Winning 30 0x200003 0x100000000018 :=
  nodePacked 5 2 false
    [(0x7bde6bdefbde7bc4, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8401840104018400, .force 37 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20002000000000, .force 9 13 (.force 41 61 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000000024 : Winning 30 0x200003 0x100000000024 :=
  nodePacked 25 3 false
    [(0x77f3abbbddd9eec8, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0xc404420061010, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0x8800040000000100, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000000028 : Winning 30 0x200003 0x100000000028 :=
  nodePacked 51 2 false
    [(0x7777abbbddddefc4, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x400422021010, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x8880044000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000000104 : Winning 30 0x200003 0x100000000104 :=
  nodePacked 37 3 false
    [(0xdddded95ddddded8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x2202024a22022000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000002004 : Winning 30 0x200003 0x100000002004 :=
  nodePacked 37 3 false
    [(0x3fde6bdf7b9e1b98, .force 5 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x20000000400020, .force 41 61 (.force 45 33 (.force 42 63 (.force 40 43 (.force 60 20 (.force 32 47 (.force 15 30 (.fork 48 16 26)))))))),
    (0xc440, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 51 34 (.force 63 42 (.fork 48 50 58))))))),
    (0xc001840084010000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000004004 : Winning 30 0x200003 0x100000004004 :=
  nodePacked 10 3 false
    [(0x7bfeebde7bde3bd8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 8 9 (.force 59 25 (.fork 43 27 40))))))),
    (0x8401040184010000, .force 5 15 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000004008 : Winning 30 0x200003 0x100000004008 :=
  nodePacked 25 2 false
    [(0x7777abbbddddafe4, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x8888444400001010, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000010004 : Winning 30 0x200003 0x100000010004 :=
  nodePacked 25 3 false
    [(0xddfdeddddddcddd8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000010008 : Winning 30 0x200003 0x100000010008 :=
  nodePacked 25 2 false
    [(0xddddeddddddcddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000020004 : Winning 30 0x200003 0x100000020004 :=
  nodePacked 37 3 false
    [(0x7bde6bdf7bd03b98, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x2000000000c460, .force 41 61 (.force 33 45 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 48 18 (.fork 32 16 47)))))))),
    (0x84018400840d0000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000020008 : Winning 30 0x200003 0x100000020008 :=
  nodePacked 15 2 false
    [(0x7fde63defb5c7bd4, .force 5 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x420, .force 61 41 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 60 62 (.force 40 20 (.force 45 30 (.force 13 29 (.force 25 49 (.force 24 27 (.force 8 56 (.fork 12 4 14))))))))))))),
    (0x21802104810000, .force 61 41 (.force 63 42 (.force 60 62 (.force 45 30 (.force 13 29 (.fork 5 9 10)))))),
    (0x80000c0000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000100010 : Winning 30 0x200003 0x100000100010 :=
  nodePacked 37 2 false
    [(0x7fce6bcefbce7bcc, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8001840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_80b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8070000,
     True.intro⟩

public theorem win_200003_100000100020 : Winning 30 0x200003 0x100000100020 :=
  nodePacked 17 2 false
    [(0x3000b0005000c, .force 25 29 (.force 42 63 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0xfff4eff0ffc8ffd0, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x8000400000000, .force 25 29 (.force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 42 63 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000104000 : Winning 30 0x200003 0x100000104000 :=
  nodePacked 37 2 false
    [(0xdfddcdddfdcd9ddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000110000 : Winning 30 0x200003 0x100000110000 :=
  nodePacked 12 2 false
    [(0x7f77abbbeccceeec, .force 4 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8088444402020000, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_800070000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000b0000,
     True.intro⟩

public theorem win_200003_100000120000 : Winning 30 0x200003 0x100000120000 :=
  nodePacked 15 2 false
    [(0x7bfeebde7bcc7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8401042184010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000400010 : Winning 30 0x200003 0x100000400010 :=
  nodePacked 37 2 false
    [(0x7fde6bdebb9a7bcc, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8001840144058400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000400020 : Winning 30 0x200003 0x100000400020 :=
  nodePacked 51 2 false
    [(0x77f7abbbdd9deecc, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800444000000110, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0x422021000, .force 2 3 (.force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000404000 : Winning 30 0x200003 0x100000404000 :=
  nodePacked 25 2 false
    [(0xddddeddddd9d9ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000410000 : Winning 30 0x200003 0x100000410000 :=
  nodePacked 25 2 false
    [(0xddddcddddd9cdfdc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2222222200002020, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000420000 : Winning 30 0x200003 0x100000420000 :=
  nodePacked 15 2 false
    [(0x7bdeebde7b9c7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421002184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x40000000000, .force 5 10 (.force 9 13 (.force 37 53 (.force 26 48 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100002000004 : Winning 30 0x200003 0x100002000004 :=
  nodePacked 37 3 false
    [(0x7bde6bdf79de3b98, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x2000000000c460, .force 41 61 (.force 33 45 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 48 18 (.fork 32 16 47)))))))),
    (0x8401840084010000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100010000004 : Winning 30 0x200003 0x100010000004 :=
  nodePacked 12 3 false
    [(0x7777abbfcdddeee8, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888000000000110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 57 (.force 3 6 (.force 23 43 (.fork 22 20 60)))))))),
    (0x440020020000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.force 6 3 (.fork 5 7 13))))))),
    (0x4002000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 40 43 (.force 56 24 (.force 26 11 (.force 16 31 (.force 48 32 (.fork 60 20 52))))))))),
    (0x8000000000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 51 25 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.force 20 52 (.force 60 40 (.fork 22 3 23)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100010000008 : Winning 30 0x200003 0x100010000008 :=
  nodePacked 37 2 false
    [(0x6fde63deeb5e6bd4, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x80018c0104818400, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [12, 60] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_200b000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_200d000000,
     True.intro⟩

public theorem win_200003_100010001000 : Winning 30 0x200003 0x100010001000 :=
  nodePacked 60 2 false
    [(0xfffe9ffefdfeffc, .force 63 42 (.fork 61 41 62)),
    (0x2000020000000000, .force 3 2 (.force 20 40 (.force 23 22 (.fork 63 42 43)))),
    (0xc000040000000000, .force 41 61 (.fork 3 2 22))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100010100000 : Winning 30 0x200003 0x100010100000 :=
  nodePacked 16 2 false
    [(0x6bde6bde0bce6bdc, .force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.fork 48 32 37))))),
    (0x8020e4008420, .force 48 32 (.force 3 2 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x21000000000000, .force 3 2 (.force 41 61 (.force 42 63 (.force 26 31 (.force 11 56 (.force 15 7 (.fork 10 5 58)))))))]
    [12, 60] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_7000000020000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200013_e000000020000,
     True.intro⟩

public theorem win_200003_100010400000 : Winning 30 0x200003 0x100010400000 :=
  nodePacked 25 2 false
    [(0x6777ebbb0d9deeec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x88880444c0000110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [12, 60] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000040440000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000044040000,
     True.intro⟩

public theorem win_200003_100020000004 : Winning 30 0x200003 0x100020000004 :=
  nodePacked 37 3 false
    [(0xdfddcdddddddddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 41 61 (.force 45 33 (.force 60 30 (.fork 40 20 43)))))))),
    (0x2002220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100040000004 : Winning 30 0x200003 0x100040000004 :=
  nodePacked 25 3 false
    [(0xddddeddd9dddddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100040000008 : Winning 30 0x200003 0x100040000008 :=
  nodePacked 25 2 false
    [(0xddddeddd9dddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100040100000 : Winning 30 0x200003 0x100040100000 :=
  nodePacked 12 2 false
    [(0x7f77abbf9dcdeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100040400000 : Winning 30 0x200003 0x100040400000 :=
  nodePacked 26 2 false
    [(0x7bdeebde0b9e7bdc, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x421000130000420, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x2000008000, .force 16 31 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x8000000080010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.fork 5 10 53)))))),
    (0x40000000000, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100100000004 : Winning 30 0x200003 0x100100000004 :=
  nodePacked 25 3 false
    [(0x7777eaaaddddeee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8888044400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [36, 40] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000070000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_200000e0000000,
     True.intro⟩

public theorem win_200003_102000000004 : Winning 30 0x200003 0x102000000004 :=
  nodePacked 25 3 false
    [(0x7777eb9bddddeee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8880044000001110, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x8000420020000, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120000000010 : Winning 30 0x200003 0x120000000010 :=
  nodePacked 37 2 false
    [(0x7bde69977bde7bcc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 29 25 (.force 32 16 (.fork 34 35 51))))))))),
    (0x8401840084010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38)))))))]
    [35, 38] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8008028000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000008028000,
     True.intro⟩

public theorem win_200003_120000000020 : Winning 30 0x200003 0x120000000020 :=
  nodePacked 38 2 false
    [(0x7777a9bfddddeecc, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888000022021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x40000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 22 54 (.force 23 20 (.force 25 51 (.force 29 17 (.fork 63 43 46))))))))),
    (0x8000400000000000, .force 3 2 (.force 4 55 (.force 12 8 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120000000400 : Winning 30 0x200003 0x120000000400 :=
  nodePacked 38 2 false
    [(0x7d77a9bbfddde0ec, .force 4 55 (.force 12 8 (.force 51 25 (.force 42 63 (.fork 34 17 46))))),
    (0x80000000000010, .force 2 3 (.force 42 63 (.force 22 62 (.force 54 6 (.force 34 46 (.force 51 17 (.force 60 57 (.fork 20 23 40)))))))),
    (0x208400402021b00, .force 55 4 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 39 (.force 52 37 (.fork 54 6 53)))))))),
    (0x40000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.fork 6 7 9))))))))),
    (0x8000000000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 51 25 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120000004000 : Winning 30 0x200003 0x120000004000 :=
  nodePacked 38 2 false
    [(0x7777a9bfddddaeec, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80000002000110, .force 42 63 (.force 34 46 (.force 51 17 (.force 2 3 (.force 50 18 (.force 48 49 (.force 16 32 (.force 26 31 (.force 10 58 (.fork 15 5 37)))))))))),
    (0x1000, .force 55 4 (.force 3 2 (.force 63 42 (.force 51 59 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))))),
    (0x8808440020020000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120000010000 : Winning 30 0x200003 0x120000010000 :=
  nodePacked 38 2 false
    [(0x7d77a9bbfddcecec, .force 4 55 (.force 12 8 (.force 51 25 (.force 42 63 (.fork 34 17 46))))),
    (0x288000002021310, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8000440400000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120000020000 : Winning 30 0x200003 0x120000020000 :=
  nodePacked 37 2 false
    [(0x7fde60977bdc7bdc, .force 5 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x20000000000420, .force 2 3 (.force 42 63 (.force 32 47 (.force 48 16 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 2 3 (.force 42 63 (.force 8 59 (.force 22 62 (.force 7 52 (.fork 4 6 12))))))))),
    (0x80018d0084010000, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [35, 38] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8008008010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000008008010,
     True.intro⟩

public theorem win_200003_120010000000 : Winning 30 0x200003 0x120010000000 :=
  nodePacked 12 2 false
    [(0x7777a9b7cdddeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 6 9 (.force 22 54 (.fork 23 20 43)))))))),
    (0x8888440022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [35, 38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_104800080000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_24800080000,
     True.intro⟩

public theorem win_200003_120040000000 : Winning 30 0x200003 0x120040000000 :=
  nodePacked 38 2 false
    [(0x7777a9bf9dddeeec, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888000022021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8000440000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120400000000 : Winning 30 0x200003 0x120400000000 :=
  nodePacked 38 2 false
    [(0x7777a9bbddddeeec, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x10, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 6 54 (.force 10 14 (.force 5 15 (.force 37 53 (.force 13 9 (.force 25 49 (.force 19 28 (.force 31 27 (.fork 26 16 58))))))))))))),
    (0x22021100, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 10 14 (.force 4 55 (.fork 5 7 15))))))),
    (0x8808440000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))),
    (0x80000000000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140000000010 : Winning 30 0x200003 0x140000000010 :=
  nodePacked 48 2 false
    [(0x400400060044000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 24 27 (.force 29 17 (.fork 61 41 45))))))))),
    (0xbff0ebf0ff98ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xa000900030000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140000000020 : Winning 30 0x200003 0x140000000020 :=
  nodePacked 51 2 false
    [(0x4003000a000d0004, .force 41 61 (.force 17 34 (.force 25 29 (.force 57 9 (.force 60 54 (.force 22 3 (.fork 20 23 40))))))),
    (0x400008, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0xbff4abb1ff90ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x404400020000, .force 3 2 (.force 19 35 (.force 41 61 (.force 22 60 (.force 23 20 (.force 27 31 (.force 39 15 (.force 55 7 (.fork 63 43 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140000004000 : Winning 30 0x200003 0x140000004000 :=
  nodePacked 37 2 false
    [(0xddddc9dfdddd9ddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140000010000 : Winning 30 0x200003 0x140000010000 :=
  nodePacked 37 2 false
    [(0xd7ddc9ddfddcdcdc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2802220202020100, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
