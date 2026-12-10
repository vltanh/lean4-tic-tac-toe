module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_20000000080400 : Winning 30 0x29 0x20000000080400 :=
  nodePacked 60 1 false
    [(0x4, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 44 35 (.force 32 36 (.force 46 34 (.fork 47 37 45))))))))))))),
    (0xfdff8ffff07fbd0, .force 2 1 (.force 20 40 (.force 22 41 (.force 42 62 (.fork 21 23 63))))),
    (0xc000050000b00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 30 45 (.force 22 41 (.force 26 18 (.fork 37 48 52))))))))),
    (0x20000400000, .force 1 2 (.force 9 13 (.force 20 40 (.force 6 12 (.force 4 7 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))))),
    (0x2000000000000000, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 44 35 (.force 32 36 (.force 46 34 (.fork 47 37 45)))))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_2000001000000024,
     True.intro⟩

public theorem win_29_20000000081000 : Winning 30 0x29 0x20000000081000 :=
  nodePacked 22 1 false
    [(0xe000050000b00006, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0xfdff8ffff07efd0, .force 60 41 (.force 2 1 (.force 20 40 (.force 42 62 (.fork 21 23 63))))),
    (0x1000020000000000, .force 15 10 (.force 2 1 (.force 7 11 (.force 37 52 (.force 42 62 (.force 32 47 (.fork 48 16 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000000100004 : Winning 30 0x29 0x20000000100004 :=
  nodePacked 33 1 false
    [(0xebcad9d9bbab3312, .force 48 18 (.force 15 10 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0x40, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 11 7 (.force 41 45 (.force 42 47 (.fork 21 61 63))))))))))))),
    (0x80, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6))))))))),
    (0x400, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))))))))),
    (0x800, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 10 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))))))))),
    (0x1410260044404000, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x40000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))))))))),
    (0x400000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 49 17 (.force 48 18 (.force 50 51 (.force 37 26 (.force 41 45 (.fork 22 52 60))))))))))),
    (0x2000000000, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))))),
    (0x1000000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 17 49 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))))))),
    (0x4000000000000, .force 18 48 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 17 49 (.force 51 34 (.fork 19 16 35)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20209_8000020100004,
     True.intro⟩

public theorem win_29_20000000100010 : Winning 30 0x29 0x20000000100010 :=
  nodePacked 21 1 false
    [(0x73c7736773477346, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xc0888888c888880, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 63 42 (.force 29 46 (.fork 25 17 57))))))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.force 41 61 (.force 60 22 (.force 57 25 (.force 51 54 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20001000100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_30000000100010,
     True.intro⟩

public theorem win_29_20000000100040 : Winning 30 0x29 0x20000000100040 :=
  nodePacked 48 1 false
    [(0xc000d000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 11 7 (.force 41 45 (.force 42 47 (.fork 21 61 63))))))))))))),
    (0xffd2fff0ffe0ff90, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.force 41 56 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000000100200 : Winning 30 0x29 0x20000000100200 :=
  nodePacked 41 1 false
    [(0xc0000d0000a00006, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 22 60 (.fork 18 30 33)))))),
    (0x2fdff0ffff0ffdd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000000100400 : Winning 30 0x29 0x20000000100400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))))))))),
    (0xffd2fff0ffe0fbd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x80009000b0000, .force 1 2 (.force 33 18 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 41 45 (.fork 22 52 60))))))))),
    (0x4000600040000, .force 1 2 (.force 32 16 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 63 (.force 41 61 (.fork 22 52 60)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_420100002,
     True.intro⟩

public theorem win_29_20000000101000 : Winning 30 0x29 0x20000000101000 :=
  nodePacked 41 1 false
    [(0xc0001d0010a00006, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60)))))),
    (0x2fdfe0ffef0fefd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000000200002 : Winning 30 0x29 0x20000000200002 :=
  nodePacked 41 2 false
    [(0xeedefdddbb9b7354, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x101002244040000, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 60 (.force 38 54 (.force 35 44 (.force 51 19 (.fork 12 9 25)))))))),
    (0x1000000000000000, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 33 18 (.force 32 16 (.force 35 34 (.force 38 44 (.force 50 14 (.fork 51 19 49))))))))))]
    [7, 10, 11, 15, 22] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_200020000000102,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_200020000000042,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200249_200020000001012),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_200020000001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_200060000000002,
     True.intro⟩

public theorem win_29_20000000200004 : Winning 30 0x29 0x20000000200004 :=
  nodePacked 12 1 false
    [(0xffdfffffffdfec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20000000200044,
     True.intro⟩

public theorem win_29_20000000200010 : Winning 30 0x29 0x20000000200010 :=
  nodePacked 38 1 false
    [(0x40, .force 1 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 50 (.force 41 56 (.force 44 35 (.force 22 60 (.force 18 30 (.fork 48 33 37))))))))))),
    (0xcd95edb7ed9f8980, .force 1 2 (.force 9 13 (.force 12 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x120a100812003200, .force 10 15 (.force 2 1 (.force 14 6 (.force 26 50 (.force 42 58 (.force 46 34 (.fork 62 22 30))))))),
    (0x2040020000404000, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))))]
    [1, 2, 10] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_200020000000802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_200020000000082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_200020000000042,
     True.intro⟩

public theorem win_29_20000000200040 : Winning 30 0x29 0x20000000200040 :=
  nodePacked 48 1 false
    [(0xc000d000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 37 (.force 38 50 (.force 41 56 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))))))))))),
    (0xffd2fff0ffd0ff90, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000000200200 : Winning 30 0x29 0x20000000200200 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33)))))),
    (0xffd2fff0ffd0fdd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000000200400 : Winning 30 0x29 0x20000000200400 :=
  nodePacked 12 1 false
    [(0x8ccf8cef8ccfe006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20000000200440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20000000200440,
     True.intro⟩

public theorem win_29_20000000201000 : Winning 30 0x29 0x20000000201000 :=
  nodePacked 48 1 false
    [(0xc004d020b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0xffd2ffb0fdd0efd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000000208000 : Winning 30 0x29 0x20000000208000 :=
  nodePacked 12 1 false
    [(0x8ccf8cef8ccf2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20000000208040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20000000208040,
     True.intro⟩

public theorem win_29_20000000400400 : Winning 30 0x29 0x20000000400400 :=
  nodePacked 12 1 false
    [(0xffdfffffffbfe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_20000000400442),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_20000002000442),
     True.intro⟩

public theorem win_29_20000000408000 : Winning 30 0x29 0x20000000408000 :=
  nodePacked 12 1 false
    [(0xffdfffffffbf6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.fork 1 2 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20000000408040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20000000408200,
     True.intro⟩

public theorem win_29_20000000800400 : Winning 30 0x29 0x20000000800400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0xffd4fff0ff70fbd0, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0xa000d000b0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45))))))))),
    (0x200040000, .force 32 16 (.force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 63 (.force 41 61 (.fork 22 52 60)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_420800002,
     True.intro⟩

public theorem win_29_20000001000004 : Winning 30 0x29 0x20000001000004 :=
  nodePacked 63 1 false
    [(0x77d7777776773312, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x88088800840c0, .force 43 23 (.force 42 21 (.force 41 40 (.force 10 15 (.force 26 58 (.force 11 56 (.force 8 9 (.fork 59 25 27)))))))),
    (0x400, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x8800, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x800080008800000, .force 21 42 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000001000010 : Winning 30 0x29 0x20000001000010 :=
  nodePacked 51 1 false
    [(0x5000700070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xffd2fff0fef0ffc0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 21 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000001000040 : Winning 30 0x29 0x20000001000040 :=
  nodePacked 48 1 false
    [(0xc000d000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 11 7 (.force 41 45 (.force 42 47 (.fork 21 61 63))))))))))))),
    (0xffd2fff0fef0ff90, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.force 41 56 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000001000200 : Winning 30 0x29 0x20000001000200 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xffd2fff0fef0fdd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.fork 41 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000001000400 : Winning 30 0x29 0x20000001000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0xffd2fff0fef0fbd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0xc000d000b0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45))))))))),
    (0x200040000, .force 32 16 (.force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 63 (.force 41 61 (.fork 22 52 60)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1420000002,
     True.intro⟩

public theorem win_29_20000001001000 : Winning 30 0x29 0x20000001001000 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xffd2fff0fef0efd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.fork 41 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000002000004 : Winning 30 0x29 0x20000002000004 :=
  nodePacked 41 1 false
    [(0xeecefdddb9bb3312, .force 15 10 (.force 11 7 (.force 26 56 (.force 22 60 (.force 18 30 (.fork 48 33 37)))))),
    (0x4040, .force 10 15 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 56 11 (.force 21 63 (.force 48 52 (.fork 16 31 32))))))))),
    (0x111000000000880, .force 15 10 (.force 60 22 (.force 40 20 (.force 42 43 (.force 45 30 (.force 37 33 (.force 47 32 (.fork 63 21 31)))))))),
    (0x400, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 61 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26))))))))))))),
    (0x8000, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 61 (.force 9 13 (.force 12 6 (.force 8 4 (.force 28 44 (.force 56 24 (.fork 11 10 26))))))))))),
    (0x2244040000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.fork 1 13 61))))))))),
    (0x400000, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.force 60 30 (.force 40 20 (.force 42 43 (.force 47 32 (.fork 63 21 31)))))))))),
    (0x1000000000000000, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.force 16 32 (.force 19 17 (.force 21 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000002000010 : Winning 30 0x29 0x20000002000010 :=
  nodePacked 63 1 false
    [(0x7080074020620006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0xf5ff0bfdd1dffc0, .force 2 1 (.force 43 23 (.force 42 21 (.force 22 62 (.fork 41 40 60))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 7 11 (.force 2 1 (.force 42 21 (.force 37 32 (.fork 22 52 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000002000040 : Winning 30 0x29 0x20000002000040 :=
  nodePacked 51 1 false
    [(0x5000730670002, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))),
    (0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))))))),
    (0xffd2fff0cd90ff90, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x80000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.force 15 10 (.force 7 11 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000002000200 : Winning 30 0x29 0x20000002000200 :=
  nodePacked 41 1 false
    [(0xe0000d0000a00006, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0xfdff0fffd1ffdd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000002000400 : Winning 30 0x29 0x20000002000400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xffdffffffdff8990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_20000002000442),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_20000000400442),
     True.intro⟩

public theorem win_29_20000002001000 : Winning 30 0x29 0x20000002001000 :=
  nodePacked 51 1 false
    [(0x3000700070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))),
    (0xffd4fff0fdf0efd0, .force 19 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x80000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.force 15 10 (.force 7 11 (.force 4 6 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))))))),
    (0x800000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 39 27 (.force 55 23 (.force 21 38 (.fork 63 42 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000002008000 : Winning 30 0x29 0x20000002008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xffdffffffdff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20000000408200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20000000408040,
     True.intro⟩

public theorem win_29_20000004000002 : Winning 30 0x29 0x20000004000002 :=
  nodePacked 12 2 false
    [(0xffdffffffbffec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20000004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20000004000042,
     True.intro⟩

public theorem win_29_20000004000004 : Winning 30 0x29 0x20000004000004 :=
  nodePacked 12 1 false
    [(0xffdffffffbffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20000004000044,
     True.intro⟩

public theorem win_29_20000004000010 : Winning 30 0x29 0x20000004000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xffdffffffbffcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20000004000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20000004000042,
     True.intro⟩

public theorem win_29_20000004000040 : Winning 30 0x29 0x20000004000040 :=
  nodePacked 63 1 false
    [(0x3000030000600002, .force 15 10 (.force 11 7 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))),
    (0x4, .force 21 42 (.force 23 43 (.force 10 15 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 8 11 (.force 12 4 (.force 29 46 (.fork 25 17 57))))))))))),
    (0x4bdff0fffb0ffb90, .force 23 43 (.force 21 42 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x400000000100400, .force 2 1 (.force 43 23 (.force 42 21 (.force 22 62 (.fork 41 40 60))))),
    (0x80000800000, .force 42 21 (.force 2 1 (.force 22 62 (.force 15 10 (.force 7 11 (.force 37 52 (.fork 47 31 32))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 43 23 (.force 10 15 (.force 11 8 (.force 59 27 (.force 51 55 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000004000200 : Winning 30 0x29 0x20000004000200 :=
  nodePacked 42 1 false
    [(0x7000030000400006, .force 15 10 (.force 63 21 (.force 31 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))),
    (0xfdff0fffb1ffdd0, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x8000080000a00000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 22 62 (.force 38 54 (.force 51 25 (.fork 34 17 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000004000400 : Winning 30 0x29 0x20000004000400 :=
  nodePacked 12 1 false
    [(0x88cf88ef88efe006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9, 42, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20000004000440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20000004000440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20040004000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_420000004000400,
     True.intro⟩

public theorem win_29_20000004001000 : Winning 30 0x29 0x20000004001000 :=
  nodePacked 51 1 false
    [(0x5000700070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xffd2fff0fbf0efd0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 25 37 (.force 21 29 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))))),
    (0x800000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 39 27 (.force 55 23 (.force 21 38 (.fork 63 42 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000008000400 : Winning 30 0x29 0x20000008000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0xffd0fff8f7f0fbd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0xe0005000b0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45))))))))),
    (0x200040000, .force 32 16 (.force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 63 (.force 41 61 (.fork 22 52 60)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8420000002,
     True.intro⟩

public theorem win_29_20000010000400 : Winning 30 0x29 0x20000010000400 :=
  nodePacked 60 1 false
    [(0x4, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 44 35 (.force 32 36 (.force 46 34 (.fork 47 37 45))))))))))))),
    (0xfdff8ffef0ffbd0, .force 2 1 (.force 20 40 (.force 22 41 (.force 42 62 (.fork 21 23 63))))),
    (0xc000050000b00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 30 45 (.force 22 41 (.force 26 18 (.fork 37 48 52))))))))),
    (0x2000020000400000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_2000000001000024,
     True.intro⟩

public theorem win_29_20000020000400 : Winning 30 0x29 0x20000020000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0xffd4fff0dff0fbd0, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0xa000d000b0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45))))))))),
    (0x200040000, .force 32 16 (.force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 22 52 (.force 41 60 (.fork 21 61 63)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_20000420000002,
     True.intro⟩

public theorem win_29_20000040000004 : Winning 30 0x29 0x20000040000004 :=
  nodePacked 41 1 false
    [(0xee0eddddbbbb3012, .force 15 10 (.force 7 11 (.force 22 60 (.force 37 52 (.force 33 45 (.fork 48 18 26)))))),
    (0x4040, .force 10 15 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 56 11 (.force 48 52 (.force 16 32 (.fork 21 31 63))))))))),
    (0x8c80, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 61 (.force 9 13 (.force 57 25 (.force 51 54 (.force 34 17 (.force 38 46 (.fork 35 19 44))))))))))),
    (0xd0200200040300, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 60 22 (.force 40 20 (.force 42 43 (.force 47 32 (.fork 63 21 31))))))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 21 61 (.force 42 63 (.force 40 43 (.force 57 25 (.force 60 20 (.force 51 54 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))))))))),
    (0x101002004000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 21 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))))))),
    (0x1000000000000000, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.force 16 32 (.force 19 17 (.force 35 51 (.force 31 21 (.force 23 27 (.fork 63 43 47)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000040000010 : Winning 30 0x29 0x20000040000010 :=
  nodePacked 51 1 false
    [(0x3000700070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xffd4fff0bff0ffc0, .force 19 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.fork 21 29 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000040000040 : Winning 30 0x29 0x20000040000040 :=
  nodePacked 60 1 false
    [(0x6, .force 10 15 (.force 41 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 56 11 (.force 48 52 (.force 16 32 (.fork 21 31 63))))))))),
    (0x2fdff0ffbf0fff90, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x90000900000, .force 1 2 (.force 9 13 (.force 41 22 (.force 21 61 (.force 10 15 (.force 8 11 (.force 42 63 (.fork 25 57 59)))))))),
    (0xc000060000600000, .force 10 15 (.force 1 2 (.force 9 13 (.force 8 11 (.force 12 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000040000200 : Winning 30 0x29 0x20000040000200 :=
  nodePacked 63 1 false
    [(0x5000070000700006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0x2fdff0ffbf0ffdd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x80000800000, .force 1 2 (.force 21 42 (.force 41 61 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000040000400 : Winning 30 0x29 0x20000040000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0xffd2fff0bff0fbd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0xc000d000b0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45))))))))),
    (0x200040000, .force 32 16 (.force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 42 47 (.force 21 63 (.fork 41 60 61)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_40000420000002,
     True.intro⟩

public theorem win_29_20000040001000 : Winning 30 0x29 0x20000040001000 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 33 18 (.fork 41 45 60)))))),
    (0xffd2fff0bff0efd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 15 10 (.force 26 37 (.force 21 31 (.force 41 61 (.fork 11 7 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000080000004 : Winning 30 0x29 0x20000080000004 :=
  nodePacked 12 1 false
    [(0xffdfffff7fffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20000080000044,
     True.intro⟩

public theorem win_29_20000080000010 : Winning 30 0x29 0x20000080000010 :=
  nodePacked 51 1 false
    [(0x7000700060006, .force 35 19 (.force 15 10 (.force 7 11 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))),
    (0xffd0fff07771ffc0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x808880000, .force 1 2 (.force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.fork 21 29 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000080000040 : Winning 30 0x29 0x20000080000040 :=
  nodePacked 48 1 false
    [(0xe0005000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 37 (.force 38 50 (.force 41 56 (.force 22 60 (.force 42 46 (.fork 21 61 63))))))))))))))),
    (0xffd0fff87ff0ff90, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000080000200 : Winning 30 0x29 0x20000080000200 :=
  nodePacked 48 1 false
    [(0xe0005000b0006, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33)))))),
    (0xffd0fff87ff0fdd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x200040000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 21 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000080000400 : Winning 30 0x29 0x20000080000400 :=
  nodePacked 12 1 false
    [(0x8ccf8cef0cefe006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20000080000440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20000080000440,
     True.intro⟩

public theorem win_29_20000080001000 : Winning 30 0x29 0x20000080001000 :=
  nodePacked 48 1 false
    [(0xe0005000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0xffd0fff87ff0efd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000080008000 : Winning 30 0x29 0x20000080008000 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x7fd07ff87ff07fd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 33 18 (.force 1 2 (.force 17 49 (.force 34 51 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44))))))))))),
    (0xe0006000e0000, .force 1 2 (.force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 13 9 (.force 37 25 (.force 41 45 (.force 21 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))))))))]
    [1, 47, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_88000020000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_888000020000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8088000020000000,
     True.intro⟩

public theorem win_29_20000100000004 : Winning 30 0x29 0x20000100000004 :=
  nodePacked 63 1 false
    [(0x77577776777f3312, .force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))),
    (0x808008000040c0, .force 43 23 (.force 42 21 (.force 41 40 (.force 10 15 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x400, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x808008088008800, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x80000800000, .force 21 42 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 22 60 (.force 37 52 (.force 31 47 (.fork 26 16 48)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000100000010 : Winning 30 0x29 0x20000100000010 :=
  nodePacked 41 1 false
    [(0xc0800d4000a00006, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x2f5ff0beff1fffc0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x1000000000400000, .force 1 2 (.force 9 13 (.force 25 57 (.force 10 15 (.force 8 11 (.force 42 59 (.fork 21 61 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000100000040 : Winning 30 0x29 0x20000100000040 :=
  nodePacked 63 1 false
    [(0x7000070000600002, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0x4, .force 43 23 (.force 42 21 (.force 41 40 (.force 10 15 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0xfdff0feff1fff90, .force 2 1 (.force 43 23 (.force 42 21 (.force 22 62 (.fork 41 40 60))))),
    (0x80000800000, .force 1 2 (.force 9 13 (.force 21 42 (.force 41 61 (.force 10 15 (.force 8 11 (.force 12 4 (.force 29 46 (.fork 25 17 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000100000200 : Winning 30 0x29 0x20000100000200 :=
  nodePacked 41 1 false
    [(0xc0000d0000a00006, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x2fdff0feff1ffdd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000100000400 : Winning 30 0x29 0x20000100000400 :=
  nodePacked 63 1 false
    [(0x4, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0xfdff0feff1ffbd0, .force 2 1 (.force 43 23 (.force 42 21 (.force 22 62 (.fork 41 40 60))))),
    (0x7000020000600000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))))),
    (0x90000800000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 21 42 (.force 41 61 (.force 22 60 (.fork 38 54 55)))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 23 43 (.force 6 12 (.force 7 4 (.force 39 55 (.force 15 11 (.force 27 51 (.fork 31 19 47)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_10000200000820,
     True.intro⟩

public theorem win_29_20000100001000 : Winning 30 0x29 0x20000100001000 :=
  nodePacked 41 1 false
    [(0xa0000d0000b00006, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48)))))),
    (0x4fdff0feff0fefd0, .force 60 22 (.force 40 20 (.force 42 43 (.force 1 2 (.fork 21 61 63))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000200000400 : Winning 30 0x29 0x20000200000400 :=
  nodePacked 63 1 false
    [(0x4, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x2fdff0fdff0ffbd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 22 60 (.fork 2 1 62))))),
    (0x90000900000, .force 21 42 (.force 1 2 (.force 9 13 (.force 6 12 (.force 41 61 (.force 4 7 (.force 22 60 (.fork 38 54 55)))))))),
    (0x5000060000600000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_10000000000822,
     True.intro⟩

public theorem win_29_20000200008000 : Winning 30 0x29 0x20000200008000 :=
  nodePacked 12 1 false
    [(0xffdffffdffff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20000200008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20000200008200,
     True.intro⟩

public theorem win_29_20000400000400 : Winning 30 0x29 0x20000400000400 :=
  nodePacked 63 1 false
    [(0x4, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x2fdff0fbff0ffbd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x90000900000, .force 21 42 (.force 1 2 (.force 9 13 (.force 6 12 (.force 41 61 (.force 4 7 (.force 22 60 (.fork 38 54 55)))))))),
    (0x5000060000600000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_12000000000820,
     True.intro⟩

end TicTacToe.Qubic
