module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_20000400008000 : Winning 30 0x29 0x20000400008000 :=
  nodePacked 21 1 false
    [(0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.fork 25 51 57)))))))))),
    (0x2bde78fb7f0f7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd401850080d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20000400008002,
     True.intro⟩

public theorem win_29_20000800000004 : Winning 30 0x29 0x20000800000004 :=
  nodePacked 63 1 false
    [(0x7707777777773012, .force 15 10 (.force 7 11 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))),
    (0xd08000000040c0, .force 43 23 (.force 42 21 (.force 41 40 (.force 10 15 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x808000008880300, .force 21 42 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.force 61 1 (.fork 60 22 62)))))))),
    (0x400, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x80008800, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x88000000000, .force 15 10 (.force 47 31 (.force 11 7 (.force 42 21 (.force 37 32 (.force 26 48 (.force 41 56 (.force 60 22 (.fork 45 30 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000800000010 : Winning 30 0x29 0x20000800000010 :=
  nodePacked 41 1 false
    [(0xe0000d0000a00006, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 22 60 (.fork 18 30 33)))))),
    (0xfdff0f7ff1fffc0, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23))))),
    (0x1000000000400000, .force 15 10 (.force 1 2 (.force 11 7 (.force 26 56 (.force 21 61 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000800000040 : Winning 30 0x29 0x20000800000040 :=
  nodePacked 63 1 false
    [(0x5000070000700002, .force 15 10 (.force 7 11 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))),
    (0x4, .force 43 23 (.force 42 21 (.force 41 40 (.force 10 15 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x2fdff0f7ff0fff90, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x80000800000, .force 42 21 (.force 2 1 (.force 22 62 (.force 15 10 (.force 47 31 (.force 37 32 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000800000200 : Winning 30 0x29 0x20000800000200 :=
  nodePacked 41 1 false
    [(0xc0000d0000a00006, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 22 60 (.fork 18 30 33)))))),
    (0x2fdff0f7ff1ffdd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000800000400 : Winning 30 0x29 0x20000800000400 :=
  nodePacked 41 1 false
    [(0x4, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 57 25 (.force 51 54 (.force 34 17 (.fork 38 46 55)))))))))))),
    (0x2fdff0f7ff1ffbd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0xc0000d0000a00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 22 60 (.force 37 52 (.force 33 45 (.fork 48 18 26))))))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 21 61 (.force 42 63 (.force 40 43 (.force 57 25 (.force 60 20 (.force 51 54 (.force 34 17 (.fork 38 46 55)))))))))))),
    (0x1000000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 21 61 (.force 38 55 (.force 63 42 (.force 23 43 (.fork 22 20 54)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_200000000010042,
     True.intro⟩

public theorem win_29_20000800001000 : Winning 30 0x29 0x20000800001000 :=
  nodePacked 41 1 false
    [(0xc0001d0010a00006, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48)))))),
    (0x2fdfe0f7ef1fefd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20001000000004 : Winning 30 0x29 0x20001000000004 :=
  nodePacked 63 1 false
    [(0x7f57776777773312, .force 23 43 (.force 15 10 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))),
    (0x8000000040c0, .force 43 23 (.force 42 21 (.force 41 40 (.force 10 15 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x400, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x80008800, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x88088808880000, .force 21 42 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20001000000010 : Winning 30 0x29 0x20001000000010 :=
  nodePacked 21 1 false
    [(0x3202020000400006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x4dcdf1efff0fffc0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x80000c0000800000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20001000100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_30001000000010,
     True.intro⟩

public theorem win_29_20001000000040 : Winning 30 0x29 0x20001000000040 :=
  nodePacked 48 1 false
    [(0xa000d000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 11 7 (.force 41 45 (.force 42 47 (.fork 21 61 63))))))))))))),
    (0xffd4ffe0fff0ff90, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x200040000, .force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.force 41 56 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20001000000200 : Winning 30 0x29 0x20001000000200 :=
  nodePacked 41 1 false
    [(0xc0000d0000a00006, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x2fdff0efff1ffdd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20001000000400 : Winning 30 0x29 0x20001000000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))))))))),
    (0xffd4ffe0fff0fbd0, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0xa0009000b0000, .force 1 2 (.force 33 18 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 41 45 (.fork 22 52 60))))))))),
    (0x600040000, .force 1 2 (.force 32 16 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 63 (.force 41 61 (.fork 22 52 60)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_421000002,
     True.intro⟩

public theorem win_29_20001000001000 : Winning 30 0x29 0x20001000001000 :=
  nodePacked 48 1 false
    [(0xa000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xffd4ffe0fff0efd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x200040000, .force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 2 1 (.force 42 62 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20001000008000 : Winning 30 0x29 0x20001000008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xffdfffefffff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20000200008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20000200008040,
     True.intro⟩

public theorem win_29_20002000000002 : Winning 30 0x29 0x20002000000002 :=
  nodePacked 12 2 false
    [(0xffdfffdfffffec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20002000000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20002000000042,
     True.intro⟩

public theorem win_29_20002000000004 : Winning 30 0x29 0x20002000000004 :=
  nodePacked 63 1 false
    [(0x77d7775777773312, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x8008000040c0, .force 43 23 (.force 42 21 (.force 41 40 (.force 10 15 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x400, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x808008088088800, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x80000000000, .force 21 42 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_20000080000808,
     True.intro⟩

public theorem win_29_20002000000010 : Winning 30 0x29 0x20002000000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xffdfffdfffffcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20002000000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20002000000042,
     True.intro⟩

public theorem win_29_20002000000040 : Winning 30 0x29 0x20002000000040 :=
  nodePacked 63 1 false
    [(0x5000070000700002, .force 15 10 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x4, .force 43 23 (.force 42 21 (.force 41 40 (.force 10 15 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x2fdff0dfff0fff90, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x80000800000, .force 1 2 (.force 9 13 (.force 21 42 (.force 41 61 (.force 10 15 (.force 8 11 (.force 12 4 (.force 29 46 (.fork 25 17 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20002000000200 : Winning 30 0x29 0x20002000000200 :=
  nodePacked 63 1 false
    [(0x5000070000700006, .force 15 10 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x2fdff0dfff0ffdd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x80000800000, .force 1 2 (.force 21 42 (.force 41 61 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20002000000400 : Winning 30 0x29 0x20002000000400 :=
  nodePacked 63 1 false
    [(0x4, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0xfdff0dfff1ffbd0, .force 2 1 (.force 43 23 (.force 42 21 (.force 22 62 (.fork 41 40 60))))),
    (0x7000020000600000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))))),
    (0x90000800000, .force 1 2 (.force 9 13 (.force 21 42 (.force 41 61 (.force 6 12 (.force 4 7 (.force 22 60 (.fork 38 54 55)))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 23 43 (.force 6 12 (.force 7 4 (.force 39 55 (.force 15 11 (.force 27 51 (.fork 31 19 47)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_10000000000828,
     True.intro⟩

public theorem win_29_20002000001000 : Winning 30 0x29 0x20002000001000 :=
  nodePacked 63 1 false
    [(0x7000070000200006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0xfdff0dfff1fefd0, .force 2 1 (.force 43 23 (.force 42 21 (.force 22 62 (.fork 41 40 60))))),
    (0x400000, .force 1 2 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x80000800000, .force 1 2 (.force 21 42 (.force 41 61 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20002000008000 : Winning 30 0x29 0x20002000008000 :=
  nodePacked 12 1 false
    [(0x8cce8ccf88ef2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20002000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20002000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20002004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_21002000008000,
     True.intro⟩

public theorem win_29_20004000000004 : Winning 30 0x29 0x20004000000004 :=
  nodePacked 12 1 false
    [(0xffdfffbfffffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20004000000044,
     True.intro⟩

public theorem win_29_20004000000010 : Winning 30 0x29 0x20004000000010 :=
  nodePacked 21 1 false
    [(0x7001030000500006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))),
    (0xbdef8bfff0fffc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8400040000800000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20004000000200 : Winning 30 0x29 0x20004000000200 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xffd2ffb0fff0fdd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20004000000400 : Winning 30 0x29 0x20004000000400 :=
  nodePacked 12 1 false
    [(0xffdfffbfffffe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20004000000440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20004000000600,
     True.intro⟩

public theorem win_29_20004000001000 : Winning 30 0x29 0x20004000001000 :=
  nodePacked 51 1 false
    [(0x5000700070006, .force 35 19 (.force 15 10 (.force 7 11 (.force 39 27 (.force 43 47 (.fork 23 55 63)))))),
    (0xffd2ffb0fff0efd0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 9 13 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20004000008000 : Winning 30 0x29 0x20004000008000 :=
  nodePacked 12 1 false
    [(0xffdfffbfffff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20004000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20004000008200,
     True.intro⟩

public theorem win_29_20008000000400 : Winning 30 0x29 0x20008000000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0xffd2ff70fff0fbd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0xc000d000b0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45))))))))),
    (0x200040000, .force 32 16 (.force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 63 (.force 41 61 (.fork 22 52 60)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_428000002,
     True.intro⟩

public theorem win_29_20010000000004 : Winning 30 0x29 0x20010000000004 :=
  nodePacked 33 1 false
    [(0xebcad8d9bbbb3312, .force 48 18 (.force 15 10 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0x40, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 11 7 (.force 41 45 (.force 42 47 (.fork 21 61 63))))))))))))),
    (0x80, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6))))))))),
    (0x400, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0x800, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 10 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0x4000, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x40000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0x1410262044400000, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))))),
    (0x400000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 49 17 (.force 48 18 (.force 50 51 (.force 37 26 (.force 41 45 (.fork 22 52 60))))))))))),
    (0x1000000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 17 49 (.force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63))))))))))),
    (0x4000000000000, .force 18 48 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 17 49 (.force 51 34 (.fork 19 16 35)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20209_8010020000004,
     True.intro⟩

public theorem win_29_20010000000010 : Winning 30 0x29 0x20010000000010 :=
  nodePacked 63 1 false
    [(0x7202060000700006, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0xdddf0ffff0fffc0, .force 1 2 (.force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60))))),
    (0x80000800000, .force 1 2 (.force 9 13 (.force 12 6 (.force 29 46 (.force 21 42 (.force 41 61 (.fork 25 17 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20010000000040 : Winning 30 0x29 0x20010000000040 :=
  nodePacked 48 1 false
    [(0xa000d000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 11 7 (.force 41 45 (.force 42 47 (.fork 21 61 63))))))))))))),
    (0xffd4fef0fff0ff90, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x200040000, .force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 2 1 (.force 42 62 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20010000000200 : Winning 30 0x29 0x20010000000200 :=
  nodePacked 41 1 false
    [(0xa2020c0000b00006, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 37 33 (.fork 26 48 56)))))),
    (0x4dddf0ffff0ffdd0, .force 1 2 (.force 21 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20010000000400 : Winning 30 0x29 0x20010000000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0xffd4fef0fff0fbd0, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0xa000d000b0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45))))))))),
    (0x200040000, .force 32 16 (.force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 63 (.force 41 61 (.fork 22 52 60)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_10420000002,
     True.intro⟩

public theorem win_29_20010000001000 : Winning 30 0x29 0x20010000001000 :=
  nodePacked 63 1 false
    [(0x7202060000700006, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0xdddf0ffff0fefd0, .force 1 2 (.force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 7 11 (.force 42 21 (.force 37 32 (.force 22 52 (.fork 2 1 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20020000000400 : Winning 30 0x29 0x20020000000400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xffdffdffffff8990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20004000000600,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20004000000440,
     True.intro⟩

public theorem win_29_20020000008000 : Winning 30 0x29 0x20020000008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xffdffdffffff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20004000008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20004000008040,
     True.intro⟩

public theorem win_29_20040000000002 : Winning 30 0x29 0x20040000000002 :=
  nodePacked 12 2 false
    [(0xffdffbffffffec04, .force 6 9 (.fork 4 7 8)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20040000000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20040000000042,
     True.intro⟩

public theorem win_29_20040000000004 : Winning 30 0x29 0x20040000000004 :=
  nodePacked 6 1 false
    [(0xbfdffbffffbf7302, .force 7 4 (.fork 15 10 11)),
    (0x8c00, .force 4 7 (.fork 12 8 9))]
    [4, 7, 22, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_20040000000014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_20040000000084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_20040000400004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2040020000000002,
     True.intro⟩

public theorem win_29_20040000000010 : Winning 30 0x29 0x20040000000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xffdffbffffffcd80, .force 9 6 (.fork 1 2 13)),
    (0x2000, .force 10 15 (.force 2 1 (.fork 6 9 14)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20040000000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20040000000042,
     True.intro⟩

public theorem win_29_20040000000040 : Winning 30 0x29 0x20040000000040 :=
  nodePacked 48 1 false
    [(0xa000c000b0002, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 37 (.force 38 50 (.force 41 56 (.force 61 21 (.force 45 29 (.fork 60 22 30))))))))))))))),
    (0xffd4fbf0fff0ff90, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))),
    (0x100000000, .force 1 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 33 18 (.force 49 17 (.fork 37 25 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20040000000200 : Winning 30 0x29 0x20040000000200 :=
  nodePacked 48 1 false
    [(0xe0004000b0006, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0xffd0fbf8fff0fdd0, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x200040000, .force 1 2 (.force 15 10 (.force 26 37 (.force 11 7 (.force 41 56 (.force 21 61 (.fork 16 31 32)))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_40220000100,
     True.intro⟩

public theorem win_29_20040000000400 : Winning 30 0x29 0x20040000000400 :=
  nodePacked 12 1 false
    [(0x88cf88ef88efe006, .force 6 9 (.fork 4 7 8)),
    (0x7310731073100990, .force 9 6 (.fork 1 13 2))]
    [6, 9, 26, 58] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_20040000000442),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_20040000000442),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20040004000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_420040000000400,
     True.intro⟩

public theorem win_29_20040000001000 : Winning 30 0x29 0x20040000001000 :=
  nodePacked 48 1 false
    [(0xe0044020b0006, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0xffd0fbb8fdf0efd0, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x200040000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 21 61 (.fork 16 31 32))))))),
    (0x100000000, .force 1 2 (.force 13 9 (.force 15 10 (.force 11 7 (.force 33 18 (.force 49 17 (.fork 37 25 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20040000008000 : Winning 30 0x29 0x20040000008000 :=
  nodePacked 12 1 false
    [(0x8ccf88ef8cef2c06, .force 6 9 (.fork 4 7 8)),
    (0x7310731073104190, .force 9 6 (.fork 1 13 2))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20040000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20040000008040,
     True.intro⟩

public theorem win_29_20080000000004 : Winning 30 0x29 0x20080000000004 :=
  nodePacked 48 1 false
    [(0xeeded5ddbbbb3312, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x40, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))))))))),
    (0x8880, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0x1100220044404000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x200040000, .force 32 16 (.force 15 10 (.force 7 11 (.force 37 26 (.force 42 47 (.force 21 63 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))))),
    (0x2000000000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20080000000010 : Winning 30 0x29 0x20080000000010 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0xffd2f7f0fff0ffc0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.fork 41 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20080000000040 : Winning 30 0x29 0x20080000000040 :=
  nodePacked 48 1 false
    [(0xc000d000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))))))))),
    (0xffd2f7f0fff0ff90, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.force 41 56 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20080000000200 : Winning 30 0x29 0x20080000000200 :=
  nodePacked 22 1 false
    [(0xe400050000b00006, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0xbdef0ffff0ffdd0, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x1001020000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 38 54 (.force 42 62 (.fork 21 55 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20080000000400 : Winning 30 0x29 0x20080000000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0xffd2f7f0fff0fbd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0xc000d000b0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45))))))))),
    (0x200040000, .force 32 16 (.force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 63 (.force 41 61 (.fork 22 52 60)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_80420000002,
     True.intro⟩

public theorem win_29_20080000001000 : Winning 30 0x29 0x20080000001000 :=
  nodePacked 22 1 false
    [(0xe000050000b00006, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0xfdff0ffff0fefd0, .force 2 1 (.force 42 62 (.force 60 41 (.force 20 40 (.fork 21 23 63))))),
    (0x1000020000000000, .force 2 1 (.force 10 15 (.force 14 6 (.force 42 62 (.force 26 58 (.force 50 38 (.fork 18 30 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20100000000400 : Winning 30 0x29 0x20100000000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0xffd0eff8fff0fbd0, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0xa0001000b0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 33 18 (.fork 41 45 60))))))))),
    (0x4000600040000, .force 1 2 (.force 32 16 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 42 47 (.force 21 63 (.fork 41 60 61)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_100000420000002,
     True.intro⟩

public theorem win_29_20200000000004 : Winning 30 0x29 0x20200000000004 :=
  nodePacked 48 1 false
    [(0xeeceddddbbbb3312, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0x40, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 37 (.force 38 50 (.force 41 56 (.force 22 60 (.force 42 46 (.fork 21 61 63))))))))))))))),
    (0x8880, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 42 47 (.fork 38 46 54))))))))))))),
    (0x4000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x200040000, .force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 21 31 (.force 22 60 (.force 23 20 (.fork 63 42 43))))))))),
    (0x1110022044400000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20200000000010 : Winning 30 0x29 0x20200000000010 :=
  nodePacked 48 1 false
    [(0xa000d000b0006, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33)))))),
    (0xffd4dff0fff0ffc0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 21 31 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20200000000040 : Winning 30 0x29 0x20200000000040 :=
  nodePacked 60 1 false
    [(0x2000000000000006, .force 10 15 (.force 41 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 56 11 (.force 48 52 (.force 16 32 (.fork 21 31 63))))))))),
    (0xfdfd8ddff0fff90, .force 2 1 (.force 20 40 (.force 22 41 (.force 42 62 (.fork 21 23 63))))),
    (0x10000900000, .force 22 41 (.force 2 1 (.force 42 62 (.force 15 10 (.force 7 11 (.force 37 52 (.force 47 32 (.fork 63 21 31)))))))),
    (0xc000062200600000, .force 1 2 (.force 9 13 (.force 40 20 (.force 10 15 (.force 8 11 (.force 12 4 (.force 44 28 (.force 36 32 (.fork 24 48 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20200000000200 : Winning 30 0x29 0x20200000000200 :=
  nodePacked 48 1 false
    [(0xa000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0xffd4dff0fff0fdd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20200000000400 : Winning 30 0x29 0x20200000000400 :=
  nodePacked 33 1 false
    [(0x4, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 22 52 (.fork 38 46 54))))))))))))),
    (0xffd4dff0fff0fbd0, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x1000100010000, .force 1 2 (.force 17 49 (.force 51 34 (.force 35 19 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))))))),
    (0x20000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 48 18 (.force 37 26 (.force 16 32 (.force 22 52 (.force 41 60 (.force 25 57 (.force 28 19 (.force 20 24 (.fork 21 23 61)))))))))))))),
    (0x40000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 37 26 (.force 42 47 (.force 22 52 (.fork 38 46 54))))))))))))),
    (0x80000, .force 1 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x400000000, .force 1 2 (.force 13 9 (.force 49 17 (.force 37 25 (.force 48 18 (.force 50 51 (.force 16 32 (.force 26 15 (.force 21 31 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))))))))))),
    (0x8000800000000, .force 1 2 (.force 48 18 (.force 16 32 (.force 49 17 (.force 13 9 (.force 37 25 (.force 26 15 (.force 21 31 (.force 41 61 (.force 60 22 (.fork 56 11 52))))))))))),
    (0x2000000000000, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 22 52 (.fork 38 46 54)))))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20209_200000020000042,
     True.intro⟩

public theorem win_29_20200000001000 : Winning 30 0x29 0x20200000001000 :=
  nodePacked 41 1 false
    [(0xa0000d0000b00006, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60)))))),
    (0x4fdfd0ffff0fefd0, .force 60 22 (.force 40 20 (.force 42 43 (.force 1 2 (.fork 21 61 63))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20200000008000 : Winning 30 0x29 0x20200000008000 :=
  nodePacked 60 1 false
    [(0x2fdfd0ddff0f7fd0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x8000092200b00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))),
    (0x4000060000400000, .force 40 20 (.force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_20000000824,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_20020000000804,
     True.intro⟩

public theorem win_29_20400000000400 : Winning 30 0x29 0x20400000000400 :=
  nodePacked 63 1 false
    [(0x4, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x2fdfb0ffff0ffbd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x90000900000, .force 21 42 (.force 1 2 (.force 9 13 (.force 6 12 (.force 41 61 (.force 4 7 (.force 22 60 (.fork 38 54 55)))))))),
    (0x5000060000600000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_14000000000820,
     True.intro⟩

public theorem win_29_20800000000004 : Winning 30 0x29 0x20800000000004 :=
  nodePacked 48 1 false
    [(0xeede59dcbbbb3312, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x40, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))))))))),
    (0x8880, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0x4000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x300040000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 13 1 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 25 49 57))))))))),
    (0x1100262044400000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20800000000010 : Winning 30 0x29 0x20800000000010 :=
  nodePacked 41 1 false
    [(0xe0000d0000a00006, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0xfdf70ffff1fffc0, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23))))),
    (0x1000000000400000, .force 15 10 (.force 11 7 (.force 26 56 (.force 1 2 (.force 21 61 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20800000000040 : Winning 30 0x29 0x20800000000040 :=
  nodePacked 63 1 false
    [(0x5000000000000006, .force 43 23 (.force 42 21 (.force 41 40 (.force 10 15 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x2fdf70ffff0fff90, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x90000900000, .force 21 42 (.force 10 15 (.force 1 2 (.force 9 13 (.force 8 11 (.force 12 4 (.force 29 46 (.force 25 17 (.fork 41 57 61))))))))),
    (0x60000600000, .force 1 2 (.force 9 13 (.force 43 23 (.force 10 15 (.force 11 8 (.force 59 27 (.force 51 55 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20800000000200 : Winning 30 0x29 0x20800000000200 :=
  nodePacked 51 1 false
    [(0x7000700060006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xffd07ff0fff1fdd0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 21 55 63)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
