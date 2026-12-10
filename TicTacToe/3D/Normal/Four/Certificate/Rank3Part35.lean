module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_2010008 : Winning 30 0x200003 0x2010008 :=
  nodePacked 5 2 false
    [(0x52fdd8dfd8de00d4, .force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63)))))),
    (0xc00040000002b00, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x100000004008400, .force 9 13 (.force 37 53 (.force 41 61 (.force 42 63 (.force 43 40 (.force 45 33 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))))),
    (0x2212021005000, .force 10 15 (.force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.fork 9 8 13)))))),
    (0x8000000000000000, .force 37 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 48 26 (.force 60 30 (.force 20 40 (.force 52 56 (.fork 22 7 23)))))))))]
    [41, 61] (by decide +kernel)
    ⟨moveForcesPacked 9 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2010b1_2000028148)),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_2000101400,
     True.intro⟩

public theorem win_200003_2020008 : Winning 30 0x200003 0x2020008 :=
  nodePacked 26 2 false
    [(0x7bfe73de795c7bd4, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x40000000420, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0x8000, .force 16 31 (.force 61 41 (.force 48 32 (.force 63 42 (.force 53 58 (.force 57 49 (.force 60 62 (.force 52 56 (.fork 54 51 55))))))))),
    (0x802180010000, .force 41 61 (.force 11 56 (.force 42 63 (.force 10 58 (.force 9 8 (.fork 5 13 15)))))),
    (0x401000000800000, .force 31 16 (.force 61 41 (.force 63 42 (.force 15 47 (.force 5 10 (.force 60 62 (.force 45 30 (.fork 13 9 29)))))))),
    (0x80000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 58 63))))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2100004 : Winning 30 0x200003 0x2100004 :=
  nodePacked 37 3 false
    [(0x7bde7bdef9ce3b98, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x421000004014460, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x8000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 42 47 63)))))),
    (0x8000840100000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 22 3 (.force 52 7 (.fork 48 26 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2100010 : Winning 30 0x200003 0x2100010 :=
  nodePacked 37 2 false
    [(0x7bce7bcef9ce7bcc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x420000004008420, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 42 63 (.fork 32 16 47)))))),
    (0x8001840100010000, .force 5 53 (.force 15 10 (.force 9 13 (.force 3 2 (.force 7 11 (.force 41 61 (.fork 22 52 60)))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b1000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_71000,
     True.intro⟩

public theorem win_200003_2100020 : Winning 30 0x200003 0x2100020 :=
  nodePacked 48 2 false
    [(0xc, .force 32 16 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 17 49 (.fork 34 35 51))))))),
    (0xfff4fff0ecc0ffd0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 61 41 (.force 63 42 (.force 53 58 (.force 3 2 (.force 33 18 (.fork 49 17 57)))))),
    (0xa000e110e0000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 3 2 (.fork 60 22 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2100400 : Winning 30 0x200003 0x2100400 :=
  nodePacked 48 2 false
    [(0x7bde7bde79ce7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2104000 : Winning 30 0x200003 0x2104000 :=
  nodePacked 15 2 false
    [(0x7bdefbde79ce3bdc, .force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0x8421042184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2110000 : Winning 30 0x200003 0x2110000 :=
  nodePacked 26 2 false
    [(0x5adc79df68ce00dc, .force 42 63 (.force 10 58 (.force 5 15 (.force 9 13 (.force 11 8 (.fork 41 56 61)))))),
    (0x212380208000bb20, .force 42 63 (.force 58 10 (.force 2 3 (.force 62 22 (.force 50 54 (.force 38 14 (.fork 34 18 46))))))),
    (0x8400040000004400, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x20000000000, .force 3 2 (.force 42 63 (.force 10 58 (.force 5 15 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_b8,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_78,
     True.intro⟩

public theorem win_200003_2120000 : Winning 30 0x200003 0x2120000 :=
  nodePacked 15 2 false
    [(0x7bde7bdef9cc7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2400010 : Winning 30 0x200003 0x2400010 :=
  nodePacked 37 2 false
    [(0x7bde7bdf69967bcc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000084018420, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 42 47 63)))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7))))))),
    (0x8020800000000000, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x1000000000000, .force 41 61 (.force 33 45 (.force 17 49 (.force 42 63 (.force 32 47 (.fork 34 35 51))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001000021000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000001021000,
     True.intro⟩

public theorem win_200003_2400020 : Winning 30 0x200003 0x2400020 :=
  nodePacked 37 2 false
    [(0x100000005000c, .force 41 61 (.force 33 45 (.force 17 49 (.force 42 63 (.force 32 47 (.fork 34 35 51)))))),
    (0xffe59dc6d927fd0, .force 42 63 (.force 3 2 (.force 41 61 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))),
    (0xd000840080008000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x100000000, .force 41 61 (.force 33 45 (.force 17 49 (.force 3 2 (.force 51 34 (.force 19 35 (.fork 18 16 48))))))),
    (0x200000000, .force 41 61 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 40 43 (.force 60 20 (.force 56 52 (.fork 26 11 15))))))))),
    (0x2000220000000000, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001000001002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000001001002,
     True.intro⟩

public theorem win_200003_2400400 : Winning 30 0x200003 0x2400400 :=
  nodePacked 37 2 false
    [(0x421000004000024, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x33defbde69967ad8, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x800000180018100, .force 53 5 (.force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.fork 63 42 58)))))),
    (0xc000040000000000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2001001000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2001000001001000,
     True.intro⟩

public theorem win_200003_2404000 : Winning 30 0x200003 0x2404000 :=
  nodePacked 37 2 false
    [(0x421000004010464, .force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x7bde7bdf69963b98, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8000840080008000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_201001000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_201000001001000,
     True.intro⟩

public theorem win_200003_2410000 : Winning 30 0x200003 0x2410000 :=
  nodePacked 37 2 false
    [(0x2000000000fffc, .force 41 61 (.force 45 33 (.force 42 63 (.force 47 32 (.force 43 40 (.force 35 39 (.fork 44 38 46))))))),
    (0xffdfffdfed960000, .force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001000101000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000001101000,
     True.intro⟩

public theorem win_200003_2420000 : Winning 30 0x200003 0x2420000 :=
  nodePacked 37 2 false
    [(0x2000000000fffc, .force 42 63 (.force 47 32 (.force 41 61 (.force 45 33 (.force 43 40 (.force 35 39 (.fork 44 38 46))))))),
    (0xffdfffdfed950000, .force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001000001010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000001001010,
     True.intro⟩

public theorem win_200003_2800004 : Winning 30 0x200003 0x2800004 :=
  nodePacked 37 3 false
    [(0x21000084018428, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x7fde73de795e7bd0, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x8000880100000000, .force 5 53 (.force 9 13 (.force 15 10 (.force 48 26 (.force 41 61 (.force 45 33 (.force 60 30 (.force 52 56 (.fork 22 3 7))))))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 22 3 (.force 52 7 (.fork 48 26 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000014 : Winning 30 0x200003 0x4000014 :=
  nodePacked 25 3 false
    [(0xddfdddddd9ddddc8, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2000000000020, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x200020000000200, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 51 34 (.force 63 42 (.fork 48 50 58))))))),
    (0x2000, .force 17 29 (.force 49 33 (.force 61 41 (.force 53 57 (.force 51 34 (.force 63 42 (.fork 48 50 58))))))),
    (0x202220020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))),
    (0x2000000000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 12 38 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000018 : Winning 30 0x200003 0x4000018 :=
  nodePacked 25 2 false
    [(0xddfcddddd9d9ddc4, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200020000000220, .force 42 63 (.force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 37 13 47))))))),
    (0x2000, .force 17 29 (.force 61 41 (.force 51 34 (.force 63 42 (.force 60 62 (.force 57 54 (.fork 49 33 53))))))),
    (0x1202220060000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))),
    (0x2000000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 40 20 (.fork 42 43 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000024 : Winning 30 0x200003 0x4000024 :=
  nodePacked 38 3 false
    [(0x7777bbbfd9ddeec8, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888000022021110, .force 41 61 (.force 35 44 (.force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.fork 34 33 46))))))),
    (0x8000440000000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000028 : Winning 30 0x200003 0x4000028 :=
  nodePacked 38 2 false
    [(0x7f77b3bbd95deec4, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x88000022821110, .force 41 61 (.force 35 44 (.force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.fork 34 33 46))))))),
    (0x8000480400000000, .force 4 55 (.force 12 8 (.force 51 25 (.force 41 61 (.force 44 35 (.force 60 28 (.force 54 57 (.force 22 6 (.fork 20 23 40))))))))),
    (0x40000000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000104 : Winning 30 0x200003 0x4000104 :=
  nodePacked 25 3 false
    [(0xddddfdddd9dddcd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 3 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4002004 : Winning 30 0x200003 0x4002004 :=
  nodePacked 38 3 false
    [(0x7777bbbbf9ddcee8, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x80000000001110, .force 42 63 (.force 46 34 (.force 41 61 (.force 40 43 (.force 44 35 (.force 32 36 (.fork 47 37 45))))))),
    (0x8808440402020000, .force 4 55 (.force 41 61 (.force 44 35 (.force 12 8 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4010008 : Winning 30 0x200003 0x4010008 :=
  nodePacked 25 2 false
    [(0xddddfdddd9dcddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4020004 : Winning 30 0x200003 0x4020004 :=
  nodePacked 5 3 false
    [(0x8ffd9ff09991098, .force 13 9 (.force 15 10 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 63 42 62)))))),
    (0xc440, .force 9 13 (.force 37 53 (.force 41 61 (.force 42 63 (.force 43 40 (.force 45 33 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))))),
    (0xc1000000b2002b00, .force 37 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x1000220040440000, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 42 63 (.force 8 59 (.fork 12 4 14))))))),
    (0x40000000000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 3 6 (.force 41 61 (.force 22 60 (.force 20 23 (.force 25 57 (.force 19 28 (.fork 51 35 38))))))))))),
    (0x200000000000000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 3 6 (.force 42 63 (.force 25 59 (.force 41 61 (.force 60 22 (.fork 40 20 43)))))))))),
    (0x400000000000000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 3 6 (.force 42 63 (.force 25 59 (.fork 41 57 61)))))))),
    (0x2000000000000000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 3 6 (.force 42 63 (.force 25 59 (.force 41 57 (.force 60 22 (.fork 40 20 43))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4100010 : Winning 30 0x200003 0x4100010 :=
  nodePacked 5 2 false
    [(0xddcdddcdf9cdddcc, .force 37 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x2022200, .force 3 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x2200000000, .force 2 3 (.force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.fork 10 11 15))))))),
    (0x2200220000000000, .force 53 37 (.force 3 2 (.force 63 42 (.force 48 58 (.force 10 15 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))),
    (0x22000000000000, .force 2 3 (.force 13 9 (.force 15 10 (.force 12 14 (.force 61 41 (.force 29 45 (.fork 63 42 46)))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_1004100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_10000004100010,
     True.intro⟩

public theorem win_200003_4100020 : Winning 30 0x200003 0x4100020 :=
  nodePacked 51 2 false
    [(0x7f77bbbbd9cdeecc, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080444022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4120000 : Winning 30 0x200003 0x4120000 :=
  nodePacked 5 2 false
    [(0xbe5c, .force 42 63 (.force 37 53 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46)))))))),
    (0xfffeffdffbcd4080, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x1002000000100, .force 3 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4400010 : Winning 30 0x200003 0x4400010 :=
  nodePacked 5 2 false
    [(0xcedddddf9999d5c4, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x1000220000000008, .force 13 9 (.force 15 10 (.force 12 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))),
    (0x100000022022a00, .force 3 2 (.force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45))))))),
    (0x22002000000000, .force 2 3 (.force 13 9 (.force 63 42 (.force 61 41 (.force 60 62 (.force 45 29 (.fork 15 10 30))))))),
    (0x2000000000000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 3 2 (.force 51 34 (.force 42 63 (.force 32 47 (.fork 48 16 50)))))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_4440010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_44400010,
     True.intro⟩

public theorem win_200003_4400020 : Winning 30 0x200003 0x4400020 :=
  nodePacked 25 2 false
    [(0x77f7bbbb9999eecc, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8800040000001110, .force 17 29 (.force 61 41 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x404420020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 3 2 (.force 8 59 (.fork 12 4 6)))))),
    (0x8000000000000, .force 3 2 (.force 41 61 (.force 42 63 (.force 9 57 (.force 12 6 (.fork 8 4 59))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b000000000010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d000000000010,
     True.intro⟩

public theorem win_200003_4420000 : Winning 30 0x200003 0x4420000 :=
  nodePacked 37 2 false
    [(0x2000000000fefc, .force 41 61 (.force 45 33 (.force 42 63 (.force 47 32 (.force 43 40 (.force 35 39 (.fork 44 38 46))))))),
    (0xbfdffbdfbb990100, .force 3 2 (.force 5 53 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))),
    (0x4000040000000000, .force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1011000000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1101000000000010,
     True.intro⟩

public theorem win_200003_6000004 : Winning 30 0x200003 0x6000004 :=
  nodePacked 17 3 false
    [(0xc01d9d0f0d9f7f8, .force 49 33 (.force 51 34 (.force 61 41 (.force 57 53 (.force 60 54 (.fork 63 42 62)))))),
    (0x376202300040800, .force 34 51 (.force 41 61 (.force 42 63 (.force 38 46 (.force 40 43 (.force 44 35 (.force 60 20 (.force 12 28 (.fork 4 8 55))))))))),
    (0x88000400000000, .force 33 49 (.force 41 61 (.force 37 45 (.force 42 63 (.force 32 47 (.force 48 16 (.force 40 43 (.force 60 20 (.fork 3 18 22))))))))),
    (0x800000000, .force 33 49 (.force 34 51 (.force 41 61 (.force 37 45 (.force 53 5 (.force 42 63 (.force 38 46 (.force 39 36 (.force 55 4 (.force 7 23 (.fork 52 22 54))))))))))),
    (0x7000020000000000, .force 33 49 (.force 34 51 (.force 32 35 (.force 42 63 (.force 37 47 (.force 38 46 (.force 39 36 (.force 53 5 (.force 55 4 (.force 7 23 (.fork 52 22 54))))))))))),
    (0x40000000000, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 41 61 (.force 22 60 (.force 23 20 (.force 37 45 (.force 53 5 (.fork 63 43 58))))))))))),
    (0x8000000000000000, .force 33 49 (.force 41 61 (.force 37 45 (.force 53 5 (.force 34 51 (.force 35 32 (.force 38 44 (.force 55 4 (.force 52 54 (.force 7 22 (.fork 39 23 36)))))))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_7000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_e000000004,
     True.intro⟩

public theorem win_200003_8000014 : Winning 30 0x200003 0x8000014 :=
  nodePacked 37 3 false
    [(0xdfdddddfd5ddddc8, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220022022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000018 : Winning 30 0x200003 0x8000018 :=
  nodePacked 37 2 false
    [(0x7bde7bdf73de7bc4, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x8401840084018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000024 : Winning 30 0x200003 0x8000024 :=
  nodePacked 38 3 false
    [(0x7f77bbbbd5ddeec8, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x80000000001110, .force 41 61 (.force 35 44 (.force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.fork 34 33 46))))))),
    (0x8008440422020000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000028 : Winning 30 0x200003 0x8000028 :=
  nodePacked 51 2 false
    [(0x77f7f3bbd55deec4, .force 17 34 (.force 25 29 (.force 42 63 (.force 12 38 (.fork 8 4 59))))),
    (0x4422821110, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x88000c0000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000104 : Winning 30 0x200003 0x8000104 :=
  nodePacked 37 3 false
    [(0xddddfdddd5ddded8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2202020222022000, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8002004 : Winning 30 0x200003 0x8002004 :=
  nodePacked 37 3 false
    [(0x7fde7bde73de5bd8, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 47 32 (.force 44 46 (.force 35 38 (.fork 43 39 40))))))),
    (0x8001840184010000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8004004 : Winning 30 0x200003 0x8004004 :=
  nodePacked 10 3 false
    [(0x7bfefbde73de3bd8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 8 9 (.force 12 4 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.fork 25 51 59))))))))))),
    (0x8401040184010000, .force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8004008 : Winning 30 0x200003 0x8004008 :=
  nodePacked 37 2 false
    [(0x7bdefbde73de3bd4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x8401040184018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8010004 : Winning 30 0x200003 0x8010004 :=
  nodePacked 25 3 false
    [(0xddddfdddd5dcdfd8, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 43 40 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8010008 : Winning 30 0x200003 0x8010008 :=
  nodePacked 17 2 false
    [(0x77f7bbbbd5dceee4, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 25 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x22000000, .force 33 49 (.force 41 61 (.force 34 51 (.force 35 32 (.force 38 44 (.fork 42 46 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8020004 : Winning 30 0x200003 0x8020004 :=
  nodePacked 26 3 false
    [(0x7bdefbde73dc7bd8, .force 42 63 (.force 10 58 (.force 15 5 (.force 48 37 (.fork 16 31 32))))),
    (0x8420042000008420, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x1000180010000, .force 41 61 (.force 56 11 (.force 42 63 (.force 58 10 (.force 59 57 (.force 8 25 (.fork 40 24 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8020008 : Winning 30 0x200003 0x8020008 :=
  nodePacked 15 2 false
    [(0x7bde7bdf73dc7bd4, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421002004010420, .force 61 41 (.force 63 42 (.force 60 62 (.force 45 30 (.force 29 13 (.force 47 31 (.fork 46 12 44))))))),
    (0x8000840080000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8100010 : Winning 30 0x200003 0x8100010 :=
  nodePacked 37 2 false
    [(0x7fce7bcf73ce7bcc, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8001840084018400, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000000b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_100000070000,
     True.intro⟩

public theorem win_200003_8100020 : Winning 30 0x200003 0x8100020 :=
  nodePacked 51 2 false
    [(0x77f7fbbbd5cdeecc, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))),
    (0x8800044022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8104000 : Winning 30 0x200003 0x8104000 :=
  nodePacked 25 2 false
    [(0xdfdddddfd5cd9ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8110000 : Winning 30 0x200003 0x8110000 :=
  nodePacked 26 2 false
    [(0x1100224044808c, .force 41 61 (.force 56 11 (.force 42 63 (.force 58 10 (.force 59 57 (.force 8 25 (.fork 40 24 43))))))),
    (0xceeefddda28a7770, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x3100020000000800, .force 42 63 (.force 10 58 (.force 2 3 (.force 14 6 (.force 50 38 (.force 18 34 (.fork 22 30 62)))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8b0,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_870,
     True.intro⟩

public theorem win_200003_8120000 : Winning 30 0x200003 0x8120000 :=
  nodePacked 15 2 false
    [(0x7bfefbde73cc7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 63 42 (.fork 31 16 47)))))),
    (0x8401042184010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8400010 : Winning 30 0x200003 0x8400010 :=
  nodePacked 37 2 false
    [(0xdfddddddd59dddcc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8400020 : Winning 30 0x200003 0x8400020 :=
  nodePacked 51 2 false
    [(0x7f77bbbbd59deecc, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x400422021110, .force 2 3 (.force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))),
    (0x8080044000000000, .force 2 3 (.force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8404000 : Winning 30 0x200003 0x8404000 :=
  nodePacked 37 2 false
    [(0x7fde7bde739e3bdc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 3 2 (.fork 33 18 45)))))),
    (0x8001840184018400, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8410000 : Winning 30 0x200003 0x8410000 :=
  nodePacked 25 2 false
    [(0xddfdddddd59cdddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8420000 : Winning 30 0x200003 0x8420000 :=
  nodePacked 15 2 false
    [(0x7bde7bdef39c7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x421002100010420, .force 2 3 (.force 63 42 (.force 47 31 (.force 61 41 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44)))))))),
    (0x8000840004000000, .force 2 3 (.force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000c : Winning 30 0x200003 0x1000000c :=
  nodePacked 25 4 false
    [(0xddddfdddcdddddd0, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000014 : Winning 30 0x200003 0x10000014 :=
  nodePacked 37 3 false
    [(0xdfdddddfcdddddc8, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220022022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000018 : Winning 30 0x200003 0x10000018 :=
  nodePacked 37 2 false
    [(0xdfddddddcdddddc4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000024 : Winning 30 0x200003 0x10000024 :=
  nodePacked 25 3 false
    [(0x3f77bbbfcd9deec8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x88404020421010, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))),
    (0xc000040000000100, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000028 : Winning 30 0x200003 0x10000028 :=
  nodePacked 51 2 false
    [(0x7777bbbb0dddefc4, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x4044e2021010, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x8880040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000044 : Winning 30 0x200003 0x10000044 :=
  nodePacked 10 3 false
    [(0x7bfefbde6bde7b08, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x8401040184010090, .force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000048 : Winning 30 0x200003 0x10000048 :=
  nodePacked 12 2 false
    [(0x7f77bbbbcdddeea4, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x88000002020110, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 15 14 (.fork 5 9 10)))))),
    (0x404420000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37)))))))),
    (0x8000000000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 51 25 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.force 20 52 (.fork 40 32 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000084 : Winning 30 0x200003 0x10000084 :=
  nodePacked 25 3 false
    [(0xdfdddddfcddddd58, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000088 : Winning 30 0x200003 0x10000088 :=
  nodePacked 15 2 false
    [(0x7bde7bdf6bde7b54, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20002000000420, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x8401840084010000, .force 41 61 (.force 5 10 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000104 : Winning 30 0x200003 0x10000104 :=
  nodePacked 37 3 false
    [(0xddddfdddcdddded8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2202020222022000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000108 : Winning 30 0x200003 0x10000108 :=
  nodePacked 37 2 false
    [(0xdfddddddcddddcd4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
