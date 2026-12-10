module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_20000008040 : Winning 30 0x200003 0x20000008040 :=
  nodePacked 51 2 false
    [(0x77f739bb5ddd6eac, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800c440a2001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 55 59 (.force 19 35 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000008100 : Winning 30 0x200003 0x20000008100 :=
  nodePacked 25 2 false
    [(0x7777b0bbdddd6eec, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x88804d4000001010, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x20020000, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 19 28 (.force 31 27 (.force 16 26 (.force 32 48 (.force 37 47 (.force 13 49 (.fork 5 9 53))))))))))),
    (0x8000400000000, .force 17 29 (.force 33 49 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000a000 : Winning 30 0x200003 0x2000000a000 :=
  nodePacked 12 2 false
    [(0x7f77b0bbdddd4eec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x80000000000110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0x80084d0420020000, .force 4 8 (.force 38 55 (.force 3 2 (.force 6 9 (.force 22 54 (.force 20 23 (.force 52 36 (.fork 7 5 37)))))))),
    (0x2000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 4 8 (.force 55 38 (.force 7 39 (.force 5 6 (.fork 37 52 53))))))))),
    (0x4000000000, .force 8 4 (.force 2 3 (.force 42 63 (.force 25 59 (.force 17 29 (.force 22 62 (.force 19 28 (.force 18 16 (.fork 34 50 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000040100 : Winning 30 0x200003 0x20000040100 :=
  nodePacked 37 2 false
    [(0x7fde79de7bd07adc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000420, .force 42 63 (.force 32 47 (.force 48 16 (.force 2 3 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12)))))))),
    (0x80018401840b0000, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000042000 : Winning 30 0x200003 0x20000042000 :=
  nodePacked 51 2 false
    [(0x7f77b9bbddd0ceec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x404022030110, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47))))))),
    (0x1000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15))))))),
    (0x8080000000080000, .force 2 3 (.force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 12 38 (.force 24 36 (.force 26 27 (.fork 16 31 32))))))))),
    (0x400000000, .force 2 3 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 17 29 (.force 49 33 (.force 48 50 (.force 53 58 (.force 54 52 (.fork 57 60 61))))))))))),
    (0x40000000000, .force 2 3 (.force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.force 54 52 (.fork 57 60 61)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000082000 : Winning 30 0x200003 0x20000082000 :=
  nodePacked 48 2 false
    [(0x7bdef0de7bd65bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x84200d0084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000100004 : Winning 30 0x200003 0x20000100004 :=
  nodePacked 5 3 false
    [(0x7bde79defbce3b98, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x20002000000040, .force 10 15 (.force 9 13 (.force 8 11 (.force 12 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))))),
    (0xc400, .force 63 42 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59)))))))),
    (0x8401840104010000, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000100008 : Winning 30 0x200003 0x20000100008 :=
  nodePacked 25 2 false
    [(0x67f7b1bbdd0deee4, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x88004c4000801110, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 48 50 (.fork 32 16 47))))))))),
    (0x8000400000000, .force 63 42 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))))))]
    [17, 22, 60] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2000018002,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1002000018000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2004018000,
     True.intro⟩

public theorem win_200003_20000100040 : Winning 30 0x200003 0x20000100040 :=
  nodePacked 48 2 false
    [(0x7bdef0de7bce7f9c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x84200d2084008020, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000100080 : Winning 30 0x200003 0x20000100080 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xfffffdffffcf0000, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000100100 : Winning 30 0x200003 0x20000100100 :=
  nodePacked 17 2 false
    [(0x3000b0005000c, .force 25 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0xfff4fdf0ffc8fef0, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x8000400000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000100200 : Winning 30 0x200003 0x20000100200 :=
  nodePacked 37 2 false
    [(0x79def0de79ce7ddc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x420090004000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x80008000, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x1000100010000, .force 3 2 (.force 5 53 (.force 63 42 (.force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))))),
    (0x8000000000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))]
    [25, 42, 57] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1b000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_800000000001a000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1e000,
     True.intro⟩

public theorem win_200003_20000100800 : Winning 30 0x200003 0x20000100800 :=
  nodePacked 26 2 false
    [(0x7bfe79de7bce73dc, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x1802180010020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x8400040000008400, .force 16 31 (.force 3 2 (.force 48 32 (.force 33 18 (.force 17 49 (.force 25 29 (.force 24 27 (.force 12 36 (.fork 51 34 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000101000 : Winning 30 0x200003 0x20000101000 :=
  nodePacked 37 2 false
    [(0x7bde39dedbce6bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x420000004000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 29 25 (.force 32 16 (.fork 34 35 51))))))))),
    (0x8000c00120010000, .force 5 53 (.force 13 9 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.fork 49 17 25))))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.force 27 39 (.fork 26 24 48)))))))),
    (0x1000000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.force 15 10 (.force 63 42 (.force 31 47 (.force 30 28 (.fork 45 60 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000102000 : Winning 30 0x200003 0x20000102000 :=
  nodePacked 51 2 false
    [(0x7f77b9bbddcdceec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080444020001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x402020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000108000 : Winning 30 0x200003 0x20000108000 :=
  nodePacked 51 2 false
    [(0x7777b0bbddcd6fec, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x88804d4022001010, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.force 54 6 (.force 52 53 (.force 7 37 (.fork 23 39 43)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000400100 : Winning 30 0x200003 0x20000400100 :=
  nodePacked 17 2 false
    [(0x6777b9bbdd9deee4, .force 51 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880440022001010, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x1008004400000000, .force 3 2 (.force 49 33 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.force 26 48 (.force 27 24 (.force 31 16 (.force 23 19 (.fork 63 42 43)))))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_20100400008,
     True.intro⟩

public theorem win_200003_20000402000 : Winning 30 0x200003 0x20000402000 :=
  nodePacked 25 2 false
    [(0x47f799bbdd9dcee4, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8800440000001110, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x3000200420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))))))),
    (0x8004000000000, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58)))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1002000008040,
     True.intro⟩

public theorem win_200003_20000500000 : Winning 30 0x200003 0x20000500000 :=
  nodePacked 25 2 false
    [(0x67f7b9bbdd8deee4, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8800444000001110, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x1000000420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1002000018000,
     True.intro⟩

public theorem win_200003_20000800004 : Winning 30 0x200003 0x20000800004 :=
  nodePacked 5 3 false
    [(0x7bde79df7b5e3b98, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0xc440, .force 37 53 (.force 63 42 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))))),
    (0x8401840084010000, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))),
    (0x20002000000000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000800040 : Winning 30 0x200003 0x20000800040 :=
  nodePacked 48 2 false
    [(0xe000e0006440c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xfff0fdf0ff58bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000800080 : Winning 30 0x200003 0x20000800080 :=
  nodePacked 37 2 false
    [(0x800c, .force 63 42 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))))),
    (0x20000000003f70, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xff5ffd5fff5f4000, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b00008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_700008000,
     True.intro⟩

public theorem win_200003_20000800100 : Winning 30 0x200003 0x20000800100 :=
  nodePacked 37 2 false
    [(0x800c, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12)))))))),
    (0x20000000003ef0, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xffdffddfff5f4000, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000800200 : Winning 30 0x200003 0x20000800200 :=
  nodePacked 25 2 false
    [(0x7f77b0bfdd5decec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x80804d4000001110, .force 17 29 (.force 33 49 (.force 51 34 (.force 3 2 (.force 18 48 (.fork 19 16 35)))))),
    (0x20000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_100008082,
     True.intro⟩

public theorem win_200003_20000800800 : Winning 30 0x200003 0x20000800800 :=
  nodePacked 26 2 false
    [(0x7fde70df7b5e73dc, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x8020000000000420, .force 16 31 (.force 3 2 (.force 48 32 (.force 15 37 (.force 33 18 (.force 17 49 (.force 25 29 (.force 27 24 (.fork 51 34 39))))))))),
    (0x8000, .force 16 31 (.force 3 2 (.force 48 32 (.force 63 42 (.force 53 58 (.force 33 18 (.force 17 49 (.force 29 25 (.force 12 46 (.force 9 6 (.fork 5 13 37))))))))))),
    (0x2000010000, .force 3 2 (.force 42 63 (.force 10 58 (.force 5 15 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))))))),
    (0x800080000000, .force 3 2 (.force 42 63 (.force 10 58 (.force 15 5 (.force 48 37 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))),
    (0xd0000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 33 18 (.fork 49 17 25)))))))),
    (0x1000000000000, .force 31 16 (.force 2 3 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.fork 38 50 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000801000 : Winning 30 0x200003 0x20000801000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xfff0fdf0ff58eff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x10000, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))))))),
    (0x100000000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 16 31 (.force 19 17 (.force 22 30 (.force 52 7 (.force 55 54 (.fork 51 35 59))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000802000 : Winning 30 0x200003 0x20000802000 :=
  nodePacked 48 2 false
    [(0x7bdef0de7b5e5bdc, .force 63 42 (.force 53 58 (.force 16 32 (.force 37 5 (.fork 26 15 31))))),
    (0x84200d2084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000808000 : Winning 30 0x200003 0x20000808000 :=
  nodePacked 51 2 false
    [(0x7777b9bbdd5d0fec, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444022007010, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x20000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.force 54 6 (.force 53 52 (.force 48 58 (.force 16 32 (.force 49 50 (.fork 37 5 13))))))))))))),
    (0x400000000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 17 29 (.force 18 16 (.fork 33 48 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000900000 : Winning 30 0x200003 0x20000900000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xfffffdffff4f0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000c00000 : Winning 30 0x200003 0x20000c00000 :=
  nodePacked 5 2 false
    [(0x4000000000003ad4, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0xbffff9ffff1f4100, .force 3 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x8400, .force 37 53 (.force 42 63 (.force 47 32 (.force 13 9 (.force 25 49 (.force 8 59 (.force 17 29 (.force 51 34 (.fork 12 4 38))))))))),
    (0x40000000000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_20000c00008,
     True.intro⟩

public theorem win_200003_20001000100 : Winning 30 0x200003 0x20001000100 :=
  nodePacked 26 2 false
    [(0x7ade78de7ade7edc, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x21802180018020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x400040000000000, .force 3 2 (.force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 33 18 (.fork 49 17 25)))))))),
    (0x8000000000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 15 37 (.force 5 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_88000000800080,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8008000800080,
     True.intro⟩

public theorem win_200003_20001002000 : Winning 30 0x200003 0x20001002000 :=
  nodePacked 51 2 false
    [(0x7f77b9bbdcddceec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080440022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x4400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20001008000 : Winning 30 0x200003 0x20001008000 :=
  nodePacked 51 2 false
    [(0x7777b0bbdcdd6fec, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x88804d0022001010, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 55 59 (.force 19 35 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43)))))))),
    (0x4000000000, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20001100000 : Winning 30 0x200003 0x20001100000 :=
  nodePacked 25 2 false
    [(0x800000000000c, .force 63 42 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))))),
    (0xfff4fdf0ccc8fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x3000f20060000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [16, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b8000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d8000,
     True.intro⟩

public theorem win_200003_20001800000 : Winning 30 0x200003 0x20001800000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xfffffdfffe5f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20002000040 : Winning 30 0x200003 0x20002000040 :=
  nodePacked 48 2 false
    [(0x79de79de79de7d0c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x84208420840080b0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_7001000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e001000000,
     True.intro⟩

public theorem win_200003_20002000080 : Winning 30 0x200003 0x20002000080 :=
  nodePacked 9 2 false
    [(0x200000000195c, .force 42 63 (.force 5 13 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))),
    (0x2020, .force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 32 33 (.force 37 47 (.force 39 36 (.force 15 27 (.fork 48 16 26))))))))))))),
    (0x400, .force 5 13 (.force 3 2 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))),
    (0xfffdfddffddf4000, .force 5 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x8000, .force 5 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 37 53 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.fork 32 33 47))))))))))),
    (0x2000000000, .force 13 5 (.force 3 2 (.force 12 6 (.force 4 8 (.force 14 15 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 33 32 (.force 50 26 (.fork 48 18 49)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20002002000 : Winning 30 0x200003 0x20002002000 :=
  nodePacked 37 2 false
    [(0x7dde79de79de59dc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000004000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0x8001840180010000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d200,
     True.intro⟩

public theorem win_200003_20002040000 : Winning 30 0x200003 0x20002040000 :=
  nodePacked 5 2 false
    [(0x3040004000059dc, .force 9 13 (.force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26)))))),
    (0x400a400, .force 2 3 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0xfcfbfdfbf9db0000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_20002040200,
     True.intro⟩

public theorem win_200003_20002100000 : Winning 30 0x200003 0x20002100000 :=
  nodePacked 9 2 false
    [(0x1100010000059dc, .force 42 63 (.force 5 13 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))),
    (0x2020, .force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 32 33 (.force 37 47 (.force 36 39 (.fork 48 16 24)))))))))))),
    (0x400, .force 5 13 (.force 3 2 (.force 37 53 (.force 42 63 (.force 6 12 (.force 7 4 (.force 32 47 (.force 48 16 (.fork 15 11 26))))))))),
    (0x8000, .force 5 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 37 53 (.force 38 55 (.force 36 39 (.force 42 63 (.force 34 46 (.force 48 24 (.fork 32 16 47))))))))))),
    (0xfeeffdeff9cf0000, .force 3 2 (.force 12 6 (.force 8 4 (.force 10 11 (.fork 5 13 15))))),
    (0x4000000, .force 5 13 (.force 3 2 (.force 37 53 (.force 42 63 (.force 6 12 (.force 7 4 (.force 32 47 (.force 48 16 (.fork 15 10 11)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20002800000 : Winning 30 0x200003 0x20002800000 :=
  nodePacked 37 2 false
    [(0x79de79df795e79dc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x8401840084010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_10000b000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_10000d000,
     True.intro⟩

public theorem win_200003_20003000000 : Winning 30 0x200003 0x20003000000 :=
  nodePacked 26 2 false
    [(0x79de79de78de7ddc, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x21802180018020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 3 2 (.force 18 33 (.force 22 30 (.force 52 7 (.force 60 56 (.fork 20 23 40))))))))),
    (0x8400000000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 15 37 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000000080088,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000800000088,
     True.intro⟩

public theorem win_200003_20004000100 : Winning 30 0x200003 0x20004000100 :=
  nodePacked 25 2 false
    [(0x7677b9bbd9dde6ec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 3 2 (.force 17 29 (.force 33 49 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000400000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 2 3 (.force 42 63 (.force 32 47 (.force 22 62 (.force 19 28 (.fork 16 18 48)))))))))]
    [11, 17, 29, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008000808000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000808002,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000808004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000008808000,
     True.intro⟩

public theorem win_200003_20004002000 : Winning 30 0x200003 0x20004002000 :=
  nodePacked 25 2 false
    [(0x7a77b0bfd9ddc2ec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x84804d4000001510, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x20020000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 29 17 (.force 3 2 (.force 63 42 (.force 12 46 (.force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.fork 23 20 43)))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008000008040,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000008008040,
     True.intro⟩

public theorem win_200003_20004100000 : Winning 30 0x200003 0x20004100000 :=
  nodePacked 25 2 false
    [(0x76f7b9bbd9cde6ec, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8800444000001110, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 2 3 (.force 42 63 (.force 32 47 (.force 22 62 (.force 19 28 (.fork 16 18 48)))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008000018000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000008018000,
     True.intro⟩

public theorem win_200003_20004800000 : Winning 30 0x200003 0x20004800000 :=
  nodePacked 25 2 false
    [(0x7677b9bbd95de7ec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 29 17 (.force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 53 37 (.force 8 4 (.fork 10 11 15)))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008100008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000108008000,
     True.intro⟩

public theorem win_200003_20008000004 : Winning 30 0x200003 0x20008000004 :=
  nodePacked 17 3 false
    [(0x7773b9bbd5d9efe8, .force 51 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 49 33 (.force 51 34 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.fork 48 26 50))))))),
    (0x22040000, .force 34 51 (.force 33 49 (.force 32 35 (.force 48 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26)))))))),
    (0xc000400000000, .force 63 42 (.force 49 33 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008000008 : Winning 30 0x200003 0x20008000008 :=
  nodePacked 37 2 false
    [(0x6bdef0de739e7bd4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x8400, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x84010d0184010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38))))))),
    (0x20000000000000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 5 10 (.force 13 9 (.force 25 49 (.force 12 14 (.fork 8 4 59)))))))))]
    [5, 22, 60] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_102000008002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1102000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_102004008000,
     True.intro⟩

public theorem win_200003_20008000040 : Winning 30 0x200003 0x20008000040 :=
  nodePacked 51 2 false
    [(0x7f77b9bbd5ddeeac, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080444022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 55 59 (.force 19 35 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008000080 : Winning 30 0x200003 0x20008000080 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0xfff0fdf0f7d8ff70, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008000100 : Winning 30 0x200003 0x20008000100 :=
  nodePacked 26 2 false
    [(0x7bded9dc73de7adc, .force 42 63 (.force 10 58 (.force 15 5 (.force 48 37 (.fork 16 31 32))))),
    (0x21202380018020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x8400040000000400, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008000200 : Winning 30 0x200003 0x20008000200 :=
  nodePacked 25 2 false
    [(0x800080000000c, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))))),
    (0xfff0fdf0d5d8fdf0, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x7000720070000, .force 42 63 (.force 8 59 (.force 12 4 (.force 2 3 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008000800 : Winning 30 0x200003 0x20008000800 :=
  nodePacked 26 2 false
    [(0x77de70df73de73dc, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x21812080010020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x8000040000008400, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_808000008000800,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8080008000800,
     True.intro⟩

public theorem win_200003_20008001000 : Winning 30 0x200003 0x20008001000 :=
  nodePacked 26 2 false
    [(0x7fde70de73de6bdc, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.fork 37 48 53))))),
    (0x21812180018020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x80000c0000000400, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008002000 : Winning 30 0x200003 0x20008002000 :=
  nodePacked 48 2 false
    [(0x7fde79de73de5bdc, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0x8020842084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008008000 : Winning 30 0x200003 0x20008008000 :=
  nodePacked 51 2 false
    [(0x7f7739bb55dd6eec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080c440a2001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008040000 : Winning 30 0x200003 0x20008040000 :=
  nodePacked 12 2 false
    [(0x7777b0bfd5d9eeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x88884d4022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008080000 : Winning 30 0x200003 0x20008080000 :=
  nodePacked 25 2 false
    [(0x800000000000c, .force 42 63 (.force 17 29 (.force 49 33 (.force 37 13 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))))),
    (0xfff0fdf05550fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x7000f20070000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [23, 31] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b00008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e00008000,
     True.intro⟩

public theorem win_200003_20008100000 : Winning 30 0x200003 0x20008100000 :=
  nodePacked 12 2 false
    [(0x7777b9bbf5cdeeec, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x8888444402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20008400000 : Winning 30 0x200003 0x20008400000 :=
  nodePacked 37 2 false
    [(0x6bde79def39e7bd4, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x1020000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x8401840104010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38)))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1102000008000,
     True.intro⟩

public theorem win_200003_20008800000 : Winning 30 0x200003 0x20008800000 :=
  nodePacked 25 2 false
    [(0x800000000000c, .force 63 42 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))))),
    (0xfff0fdf05550fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x7000f20070000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [19, 31] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b00008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d00008000,
     True.intro⟩

public theorem win_200003_2000a000000 : Winning 30 0x200003 0x2000a000000 :=
  nodePacked 26 2 false
    [(0x75de70df71de78dc, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x821812080018120, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x400, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 23 20 (.force 37 15 (.force 53 5 (.fork 63 42 43))))))))),
    (0x40000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 23 20 (.force 37 15 (.force 53 5 (.fork 63 43 58))))))))),
    (0x80000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 23 20 (.force 37 15 (.force 53 5 (.fork 63 42 58))))))))),
    (0x8000000000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 15 37 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000000080808,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000800000808,
     True.intro⟩

public theorem win_200003_2000c000000 : Winning 30 0x200003 0x2000c000000 :=
  nodePacked 25 2 false
    [(0x7677b9bbd1dde7ec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 2 3 (.force 42 63 (.force 32 47 (.force 22 62 (.force 19 28 (.fork 16 18 48)))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008800008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000808008000,
     True.intro⟩

public theorem win_200003_20020000008 : Winning 30 0x200003 0x20020000008 :=
  nodePacked 37 2 false
    [(0x6bde79dd5b9a7bd4, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 5 53 (.force 13 9 (.force 25 49 (.force 12 14 (.fork 8 4 59))))))))),
    (0x8400840284050000, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))),
    (0x1000000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))),
    (0x20000000000000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 5 10 (.force 13 9 (.force 25 49 (.force 12 14 (.fork 8 4 59)))))))))]
    [5, 15, 22, 60] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2000008102,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_22000008100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1002000008100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2004008100,
     True.intro⟩

end TicTacToe.Qubic
