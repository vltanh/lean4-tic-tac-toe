module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_8000000000100004 : Winning 30 0x29 0x8000000000100004 :=
  nodePacked 12 1 false
    [(0x7fffffffffefec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000000000020300,
     True.intro⟩

public theorem win_29_8000000000100010 : Winning 30 0x29 0x8000000000100010 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 7 11 (.force 41 45 (.fork 22 52 60))))))),
    (0x5bccddcfddcdddc0, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x422200022022200, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x1002000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000001000100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8010000000100010,
     True.intro⟩

public theorem win_29_8000000000100040 : Winning 30 0x29 0x8000000000100040 :=
  nodePacked 48 1 false
    [(0xc000d000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 21 53 (.fork 41 45 61))))))))))),
    (0x7ff2fff0ffe0ff90, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 15 10 (.force 7 11 (.force 37 26 (.force 21 53 (.force 22 52 (.force 41 60 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000100200 : Winning 30 0x29 0x8000000000100200 :=
  nodePacked 48 1 false
    [(0xe0005000b0006, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 18 33 (.fork 22 30 60)))))),
    (0x7ff0fff8ffe0fdd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.fork 41 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000100400 : Winning 30 0x29 0x8000000000100400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 21 53 (.fork 41 45 61)))))))))))),
    (0x7ff2fff0ffe0fbd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0xc000f000f0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 21 53 (.force 41 61 (.fork 22 52 60)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000400100002,
     True.intro⟩

public theorem win_29_8000000000101000 : Winning 30 0x29 0x8000000000101000 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x7ff2bff0dfe0efd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.fork 41 56 61)))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8021000000100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8401000000100000,
     True.intro⟩

public theorem win_29_8000000000200002 : Winning 30 0x29 0x8000000000200002 :=
  nodePacked 12 2 false
    [(0x5ffffdffffdfec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 41, 61] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_9029_1002000002480),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000000200042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000004000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8080000000200010,
     True.intro⟩

public theorem win_29_8000000000200004 : Winning 30 0x29 0x8000000000200004 :=
  nodePacked 12 1 false
    [(0x7fffffffffdfec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000000200044,
     True.intro⟩

public theorem win_29_8000000000200200 : Winning 30 0x29 0x8000000000200200 :=
  nodePacked 48 1 false
    [(0x88e000d00030006, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 18 33 (.fork 22 30 60)))))),
    (0x7770fff0ffd8fdd0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000200400 : Winning 30 0x29 0x8000000000200400 :=
  nodePacked 12 1 false
    [(0xcef8cef8ccfe006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000000200440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000000000200440,
     True.intro⟩

public theorem win_29_8000000000208000 : Winning 30 0x29 0x8000000000208000 :=
  nodePacked 12 1 false
    [(0xcef0cef0ccf2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000000208040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000000000208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000080208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000800000208000,
     True.intro⟩

public theorem win_29_8000000004000010 : Winning 30 0x29 0x8000000004000010 :=
  nodePacked 22 1 false
    [(0x6acef0dffb0f7346, .force 60 41 (.force 15 10 (.force 20 40 (.force 21 23 (.force 37 53 (.fork 7 11 52)))))),
    (0x5310d2000b08c80, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 21 23 (.force 24 16 (.force 37 53 (.fork 36 39 48))))))))))))),
    (0x1000000000000000, .force 10 15 (.force 2 1 (.force 6 14 (.force 12 9 (.force 38 54 (.force 51 25 (.force 34 17 (.fork 42 46 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000400000002 : Winning 30 0x29 0x8000000400000002 :=
  nodePacked 22 2 false
    [(0x4bded0dbbb0b7bd4, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 30 45 (.force 37 53 (.fork 26 18 48))))))),
    (0x8400, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 56 (.force 16 32 (.fork 24 12 28))))))))),
    (0x30002f0044040000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 52 (.force 21 53 (.force 23 20 (.fork 55 38 39))))))),
    (0x421002000b00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 9 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000400000004 : Winning 30 0x29 0x8000000400000004 :=
  nodePacked 22 1 false
    [(0x6b0af0dbff0b7352, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0xd0000000000880, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 30 45 (.force 37 53 (.fork 26 18 48))))))),
    (0x400, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.force 15 11 (.force 30 45 (.fork 26 18 48)))))))),
    (0x8000, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x421002000b00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 9 25)))))))),
    (0x10000f0000000000, .force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_1000000200020002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_1002000200000002,
     True.intro⟩

public theorem win_29_8000000400000010 : Winning 30 0x29 0x8000000400000010 :=
  nodePacked 60 1 false
    [(0x6bcef0dbff0f7346, .force 20 40 (.force 15 10 (.force 22 41 (.force 21 23 (.force 37 53 (.fork 7 11 52)))))),
    (0x431092000900080, .force 1 2 (.force 13 9 (.force 41 22 (.force 15 10 (.force 45 30 (.fork 61 21 29)))))),
    (0x8c00, .force 1 2 (.force 41 22 (.force 21 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x60000600000, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 10 11 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000400000040 : Winning 30 0x29 0x8000000400000040 :=
  nodePacked 60 1 false
    [(0x4c406, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 56 (.force 16 32 (.fork 24 12 28))))))))),
    (0x4b9edd90bb9b3b90, .force 41 22 (.force 15 10 (.force 45 30 (.force 37 33 (.force 21 53 (.fork 1 2 61)))))),
    (0x2040224040600000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))))))),
    (0x421002b04000000, .force 1 2 (.force 13 9 (.force 41 22 (.force 61 21 (.force 45 29 (.fork 15 10 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000400000200 : Winning 30 0x29 0x8000000400000200 :=
  nodePacked 60 1 false
    [(0xc546, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 56 (.force 24 12 (.fork 16 28 32))))))))),
    (0xfdbd9d9bb9b3090, .force 1 2 (.force 41 22 (.force 21 61 (.force 15 10 (.force 45 30 (.fork 37 33 53)))))),
    (0x6024262244640800, .force 20 40 (.force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000400000400 : Winning 30 0x29 0x8000000400000400 :=
  nodePacked 22 1 false
    [(0x624c104010047246, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 16 31 32)))))))),
    (0xdb3edb0edb38990, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0xb02080000, .force 41 60 (.force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 54 (.fork 21 55 61))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 52 (.force 21 53 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48))))))))))),
    (0x1000000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 38 54 (.force 37 52 (.force 36 39 (.force 48 26 (.force 32 16 (.force 44 40 (.force 41 35 (.fork 21 53 61)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000400008000 : Winning 30 0x29 0x8000000400008000 :=
  nodePacked 60 1 false
    [(0x4000000042206, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 56 (.force 16 32 (.fork 24 12 28))))))))),
    (0x2db369b36dbb0990, .force 1 2 (.force 9 13 (.force 41 22 (.force 25 57 (.force 12 6 (.force 44 28 (.fork 38 35 51))))))),
    (0x48104810005440, .force 1 2 (.force 13 9 (.force 41 22 (.force 21 61 (.force 37 53 (.force 33 45 (.fork 49 17 25))))))),
    (0x4200060002400000, .force 20 40 (.force 1 2 (.force 9 13 (.force 12 6 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_80070000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_800e0000000000,
     True.intro⟩

public theorem win_29_8000000800000002 : Winning 30 0x29 0x8000000800000002 :=
  nodePacked 20 2 false
    [(0x10001000004bd4, .force 15 10 (.force 60 40 (.force 22 41 (.force 21 23 (.force 30 45 (.force 26 18 (.fork 37 48 53))))))),
    (0x400, .force 60 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 16 31 32)))))))),
    (0x6feffc07ffaf3000, .force 15 10 (.force 7 11 (.force 4 6 (.force 52 36 (.force 22 37 (.fork 60 40 41)))))),
    (0x8000, .force 60 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x2000400000, .force 15 10 (.force 7 11 (.force 4 6 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.fork 12 8 24)))))))),
    (0xc000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 52 36 (.force 60 40 (.fork 22 37 41)))))),
    (0x1000010000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 52 36 (.force 37 22 (.force 21 53 (.force 38 55 (.force 48 26 (.force 32 16 (.force 42 47 (.force 34 46 (.force 51 17 (.fork 12 8 25))))))))))))),
    (0x20000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 52 36 (.force 37 22 (.force 60 40 (.fork 48 26 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000800000004 : Winning 30 0x29 0x8000000800000004 :=
  nodePacked 22 1 false
    [(0xefefdd5bbbb3312, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x6100000244044040, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0x880, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 30 45 (.force 37 53 (.fork 26 18 48))))))),
    (0x400, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.force 15 11 (.force 30 45 (.fork 26 18 48)))))))),
    (0x8000, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x1002000000000, .force 15 10 (.force 7 11 (.force 60 41 (.force 20 40 (.force 23 21 (.force 39 55 (.force 51 27 (.force 54 57 (.fork 6 4 38))))))))),
    (0x1000020000000000, .force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000800000010 : Winning 30 0x29 0x8000000800000010 :=
  nodePacked 48 1 false
    [(0xe0007000f0006, .force 15 10 (.force 7 11 (.force 37 26 (.force 21 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0x7ff0fff0fff0ffc0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000800000040 : Winning 30 0x29 0x8000000800000040 :=
  nodePacked 60 1 false
    [(0x6eaedd95bbbb3312, .force 41 22 (.force 15 10 (.force 45 30 (.force 11 7 (.force 26 56 (.fork 37 33 48)))))),
    (0x4020004000c404, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 56 (.force 16 32 (.fork 24 12 28))))))))),
    (0x111002204040880, .force 1 2 (.force 13 9 (.force 41 22 (.force 61 21 (.force 45 29 (.fork 15 10 30)))))),
    (0x24000400000, .force 1 2 (.force 9 13 (.force 40 20 (.force 10 15 (.force 8 11 (.force 12 4 (.force 44 28 (.force 36 32 (.fork 24 48 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000800000200 : Winning 30 0x29 0x8000000800000200 :=
  nodePacked 48 1 false
    [(0xe0005000b0006, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33)))))),
    (0x7ff0fff0fff0fdd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x200040000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 21 61 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000800000400 : Winning 30 0x29 0x8000000800000400 :=
  nodePacked 22 1 false
    [(0x6248400030007256, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 16 31 32)))))))),
    (0x80, .force 2 1 (.force 42 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.force 18 33 (.fork 26 15 30)))))))))),
    (0xd37adb7cf9f0900, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 54 (.force 41 60 (.fork 21 55 61))))))),
    (0x8000, .force 1 2 (.force 9 13 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 6 4 12)))))))),
    (0x80104000200000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45))))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 52 (.force 21 53 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48))))))))))),
    (0x1000000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 38 54 (.force 37 52 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 21 53 61)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000800001000 : Winning 30 0x29 0x8000000800001000 :=
  nodePacked 48 1 false
    [(0xe0007000f0006, .force 15 10 (.force 7 11 (.force 37 26 (.force 21 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0x7ff0bff0dff0efd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8021000000000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8401000000000800,
     True.intro⟩

public theorem win_29_8000000800008000 : Winning 30 0x29 0x8000000800008000 :=
  nodePacked 21 1 false
    [(0x888004002005750, .force 1 2 (.force 37 53 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 33 45 (.force 48 18 (.fork 32 16 47))))))))),
    (0x5775db75ddf0880, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x7200220020000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 37 53 (.force 36 39 (.force 48 24 (.fork 33 18 49)))))))))))]
    [1, 2, 13, 31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000800008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000800008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_800000080000a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000880008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000800800008000,
     True.intro⟩

public theorem win_29_8000040000000002 : Winning 30 0x29 0x8000040000000002 :=
  nodePacked 12 2 false
    [(0x7ffffbffffffec04, .force 6 9 (.fork 4 7 8)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000040000000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000040000000042,
     True.intro⟩

public theorem win_29_8000040000000004 : Winning 30 0x29 0x8000040000000004 :=
  nodePacked 12 1 false
    [(0x3ffffbffffbfec02, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 22, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000040000000044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000040000400004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8800040000000100,
     True.intro⟩

public theorem win_29_8000040000000010 : Winning 30 0x29 0x8000040000000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0x7ffffbffffffcd80, .force 9 6 (.fork 1 2 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000040000000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000040000000042,
     True.intro⟩

public theorem win_29_8000040000000040 : Winning 30 0x29 0x8000040000000040 :=
  nodePacked 12 1 false
    [(0x3ffffbffffbf0990, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0x4000000000404000, .force 8 4 (.force 10 15 (.force 9 11 (.fork 1 2 13))))]
    [1, 2, 9, 10, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000040000000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000040000000044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000040000000240,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_8000040000000442),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000040000000280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000040000008040,
     True.intro⟩

public theorem win_29_8000040000000200 : Winning 30 0x29 0x8000040000000200 :=
  nodePacked 12 1 false
    [(0x77fffbfffdff6006, .force 4 8 (.force 7 6 (.fork 15 10 11))),
    (0x800000002000800, .force 2 1 (.force 10 15 (.force 6 14 (.fork 4 7 8))))]
    [4, 6, 7, 8, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000040000000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000040000000240,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000040000000280,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000040000000044,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_8000040000000442),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000040000008040,
     True.intro⟩

public theorem win_29_8000040000000400 : Winning 30 0x29 0x8000040000000400 :=
  nodePacked 12 1 false
    [(0x8ef88ef88efe006, .force 6 9 (.fork 4 7 8)),
    (0x7310731073100990, .force 9 6 (.fork 1 13 2))]
    [6, 9, 26, 58] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_8000040000000442),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_8000040000000442),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000040004000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8400040000000400,
     True.intro⟩

public theorem win_29_8000040000001000 : Winning 30 0x29 0x8000040000001000 :=
  nodePacked 37 1 false
    [(0x222000000200006, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 52 (.force 41 60 (.force 33 45 (.fork 48 18 26))))))),
    (0x15d5999ddd9dccd0, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.fork 21 53 61)))))),
    (0x808204202022300, .force 1 2 (.force 15 10 (.force 11 7 (.force 21 53 (.force 41 61 (.fork 26 48 56)))))),
    (0x6000020000400000, .force 15 10 (.force 7 11 (.force 2 1 (.force 4 6 (.force 21 53 (.force 38 55 (.force 39 36 (.force 51 27 (.force 34 17 (.force 18 50 (.fork 48 26 33)))))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_1001004001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_1000005001000,
     True.intro⟩

public theorem win_29_8000040000008000 : Winning 30 0x29 0x8000040000008000 :=
  nodePacked 12 1 false
    [(0xcef08ef0cef2c06, .force 6 9 (.fork 4 7 8)),
    (0x7310731073104190, .force 9 6 (.fork 1 13 2))]
    [6, 9, 31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000040000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000040000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000040080008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000840000008000,
     True.intro⟩

public theorem win_29_8001000000000010 : Winning 30 0x29 0x8001000000000010 :=
  nodePacked 41 1 false
    [(0x42, .force 15 10 (.force 11 7 (.force 26 56 (.force 60 22 (.force 40 20 (.force 43 42 (.force 27 59 (.force 25 24 (.force 51 39 (.fork 57 9 54)))))))))),
    (0x4, .force 15 10 (.force 11 7 (.force 56 26 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 24 (.force 25 59 (.force 9 57 (.force 13 1 (.fork 12 6 14))))))))))),
    (0x24224424cc80, .force 1 2 (.force 9 13 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0xbced9ddbb9b3300, .force 1 2 (.force 15 10 (.force 11 7 (.force 21 61 (.force 60 22 (.force 45 30 (.fork 37 33 53))))))),
    (0x2000000000400000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 25 57 (.force 26 56 (.force 27 24 (.force 51 39 (.fork 12 6 38))))))))),
    (0x5010000000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 25 57 (.force 51 38 (.force 17 34 (.fork 21 29 61)))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_1208000000000800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_1048000000000800,
     True.intro⟩

public theorem win_29_8008000000000200 : Winning 30 0x29 0x8008000000000200 :=
  nodePacked 60 1 false
    [(0x6676ddddbbbb7056, .force 41 22 (.force 15 10 (.force 45 30 (.force 37 33 (.force 11 7 (.fork 26 48 56)))))),
    (0x101000000000080, .force 1 2 (.force 41 22 (.force 21 61 (.force 15 10 (.force 45 30 (.fork 37 33 53)))))),
    (0x500, .force 1 2 (.force 41 22 (.force 21 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 16 32 (.force 56 52 (.fork 26 11 15))))))))),
    (0x222244440800, .force 20 40 (.force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))),
    (0x8000, .force 1 2 (.force 41 22 (.force 21 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 16 32 (.force 56 52 (.fork 26 11 31)))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_44400002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_444000002000,
     True.intro⟩

public theorem win_29_8020000000000002 : Winning 30 0x29 0x8020000000000002 :=
  nodePacked 48 2 false
    [(0x6edcddddbbb97354, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x102000000000880, .force 33 18 (.force 15 10 (.force 37 26 (.force 41 45 (.force 32 16 (.force 42 47 (.force 40 43 (.fork 60 20 22)))))))),
    (0x1000220240460000, .force 16 32 (.force 15 10 (.force 7 11 (.force 4 6 (.force 26 37 (.force 21 31 (.force 38 55 (.force 14 50 (.fork 12 8 13))))))))),
    (0x2000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 2 50 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))))))]
    [10, 15, 26] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000420000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8008000020000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000004020000002,
     True.intro⟩

public theorem win_29_8020000000000004 : Winning 30 0x29 0x8020000000000004 :=
  nodePacked 48 1 false
    [(0x6ecefdddbbbb3312, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0x40, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))))))))),
    (0x8880, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0x4000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x200040000, .force 15 10 (.force 7 11 (.force 6 4 (.force 37 26 (.force 22 52 (.force 9 12 (.force 41 60 (.force 25 57 (.fork 13 1 49))))))))),
    (0x1110022044400000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8020000000000010 : Winning 30 0x29 0x8020000000000010 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0x7fd2fff0fff0ffc0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.fork 41 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8020000000000040 : Winning 30 0x29 0x8020000000000040 :=
  nodePacked 48 1 false
    [(0xc000d000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))))))))),
    (0x7fd2fff0fff0ff90, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.force 41 56 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8020000000000200 : Winning 30 0x29 0x8020000000000200 :=
  nodePacked 48 1 false
    [(0xe0005000b0006, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 18 33 (.fork 22 30 60)))))),
    (0x7fd0fff8fff0fdd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8020000000000400 : Winning 30 0x29 0x8020000000000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0x7fd2fff0fff0fbd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0xc000d000b0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45))))))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 41 60 (.force 25 57 (.force 28 19 (.force 20 24 (.fork 21 23 61)))))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000420000002,
     True.intro⟩

public theorem win_29_8020000000001000 : Winning 30 0x29 0x8020000000001000 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x7fd2bff0dff0efd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.fork 41 56 61)))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8021000020000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8401000020000000,
     True.intro⟩

public theorem win_29_8020000000008000 : Winning 30 0x29 0x8020000000008000 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x7fd27ff07ff07fd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 33 18 (.force 1 2 (.force 17 49 (.force 34 51 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44))))))))))),
    (0xc000e000e0000, .force 16 32 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 41 45 (.force 60 22 (.force 20 40 (.force 52 56 (.force 36 4 (.force 38 39 (.force 35 44 (.fork 51 19 50)))))))))))))]
    [1, 31, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8008000020000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8088000020000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8808000020000000,
     True.intro⟩

public theorem win_29_8021000000000000 : Winning 30 0x29 0x8021000000000000 :=
  nodePacked 58 1 false
    [(0x90, .force 1 2 (.force 9 13 (.force 12 6 (.force 10 15 (.force 26 42 (.force 11 8 (.force 41 56 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28))))))))))),
    (0x7bdebfefdeff4100, .force 1 2 (.force 9 13 (.force 15 10 (.force 6 12 (.fork 7 4 11))))),
    (0x401021002800, .force 10 15 (.force 2 1 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_180600000_842000800000,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_180600000_842000100000,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_180600000_842010000000,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_180600000_842000080000,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_180600000_842000010000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_184600000_842002010000),
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_180600000_842004000000,
     True.intro⟩

public theorem win_29_8040000000000002 : Winning 30 0x29 0x8040000000000002 :=
  nodePacked 22 2 false
    [(0xcb6fdddbbbb7354, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x880, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 30 45 (.force 26 18 (.fork 37 48 53))))))),
    (0x8400, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 56 (.force 16 32 (.fork 24 12 28))))))))),
    (0x6309000244040000, .force 15 10 (.force 7 11 (.force 4 6 (.force 52 37 (.force 20 36 (.fork 60 40 41)))))),
    (0x2000000000, .force 15 10 (.force 11 7 (.force 41 60 (.force 26 56 (.force 18 30 (.force 48 33 (.force 16 32 (.force 21 31 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))))))),
    (0x1000020000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 52 (.force 21 53 (.force 55 38 (.fork 23 20 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8040000000000004 : Winning 30 0x29 0x8040000000000004 :=
  nodePacked 48 1 false
    [(0x6ebeddddbbbb3312, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x40, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 21 53 (.fork 41 45 61))))))))))),
    (0x1000000000000880, .force 16 32 (.force 18 33 (.force 17 19 (.force 15 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.fork 51 34 50))))))))),
    (0x400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 21 53 (.fork 41 45 61)))))))))))),
    (0x4000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x8000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x200040000, .force 15 10 (.force 7 11 (.force 6 4 (.force 37 26 (.force 21 53 (.force 9 12 (.force 1 13 (.force 41 61 (.fork 22 52 60))))))))),
    (0x100222044400000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8040000000000010 : Winning 30 0x29 0x8040000000000010 :=
  nodePacked 48 1 false
    [(0xa000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x7fb4fff0fff0ffc0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.fork 41 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8040000000000040 : Winning 30 0x29 0x8040000000000040 :=
  nodePacked 22 1 false
    [(0x6f9ed0ddbb0b3b92, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 30 45 (.force 26 18 (.fork 37 48 53))))))),
    (0x4, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.fork 15 10 26))))))),
    (0x8400, .force 2 1 (.force 42 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.fork 32 16 47))))))))),
    (0x2b0240b44000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 42 62 (.force 32 47 (.fork 48 16 26))))))),
    (0x21042004000000, .force 1 2 (.force 10 15 (.force 9 13 (.force 8 11 (.force 12 4 (.force 41 60 (.force 25 57 (.force 51 38 (.fork 19 28 35))))))))),
    (0x1000000000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 48 26 (.force 32 16 (.fork 42 47 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8040000000000200 : Winning 30 0x29 0x8040000000000200 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 18 33 (.fork 22 30 60)))))),
    (0x7fb2fff0fff0fdd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 16 32 (.force 21 31 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8040000000000400 : Winning 30 0x29 0x8040000000000400 :=
  nodePacked 60 1 false
    [(0x4200004002006246, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 4 36 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))))),
    (0x90cd99ddd9d9990, .force 1 2 (.force 41 22 (.force 21 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x2033202220020000, .force 1 2 (.force 9 13 (.force 41 22 (.force 25 57 (.force 40 20 (.force 42 43 (.force 8 59 (.fork 12 4 6)))))))),
    (0x480060000600000, .force 1 2 (.force 9 13 (.force 20 40 (.force 6 12 (.force 4 7 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8040000000001000 : Winning 30 0x29 0x8040000000001000 :=
  nodePacked 21 1 false
    [(0x2202220202022002, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 52 22 (.fork 36 20 39))))))),
    (0x4, .force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60))))))),
    (0x5d9d9dddddddcdd0, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x20000000000200, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x2000000000, .force 10 15 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 11 56 (.fork 9 8 13)))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8040000020001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8040400000001000,
     True.intro⟩

public theorem win_29_8100000000000002 : Winning 30 0x29 0x8100000000000002 :=
  nodePacked 12 2 false
    [(0x7effffffffffec04, .force 6 9 (.fork 4 7 8)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8004000000000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8004000000000210,
     True.intro⟩

public theorem win_29_8100000000000004 : Winning 30 0x29 0x8100000000000004 :=
  nodePacked 48 1 false
    [(0xaead9d9bbbb3312, .force 33 18 (.force 15 10 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0x40, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 21 53 (.fork 41 45 61))))))))))),
    (0x8880, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))))))),
    (0x400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 41 45 (.fork 21 53 61)))))))))))),
    (0x7414260044404000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x600040000, .force 16 32 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 26 37 (.force 21 31 (.force 41 61 (.force 25 57 (.force 24 27 (.force 20 28 (.fork 22 23 60))))))))))))),
    (0x2000000000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8100000000000010 : Winning 30 0x29 0x8100000000000010 :=
  nodePacked 48 1 false
    [(0xa000d000b0006, .force 15 10 (.force 37 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0x7ef4fff0fff0ffc0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x200040000, .force 1 2 (.force 15 10 (.force 37 26 (.force 21 53 (.force 7 11 (.force 41 61 (.fork 22 52 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8100000000000040 : Winning 30 0x29 0x8100000000000040 :=
  nodePacked 48 1 false
    [(0xc000d000b0002, .force 15 10 (.force 37 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 21 53 (.fork 41 45 61))))))))))),
    (0x7ef2fff0fff0ff90, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8100000000000200 : Winning 30 0x29 0x8100000000000200 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 15 10 (.force 37 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0x7ef2fff0fff0fdd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8100000000000400 : Winning 30 0x29 0x8100000000000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 41 45 (.fork 21 53 61)))))))))))),
    (0x7ef2fff0fff0fbd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x80009000b0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 33 18 (.force 37 26 (.force 41 45 (.fork 21 53 61))))))))),
    (0x600040000, .force 1 2 (.force 16 32 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 26 37 (.force 21 31 (.force 41 61 (.force 25 57 (.force 24 27 (.force 20 28 (.fork 22 23 60))))))))))))),
    (0x4000000000000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000100400000002,
     True.intro⟩

public theorem win_29_8100000000001000 : Winning 30 0x29 0x8100000000001000 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 15 10 (.force 7 11 (.force 33 18 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))),
    (0x7ef2bff0dff0efd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 1 2 (.force 15 10 (.force 37 26 (.force 21 53 (.force 7 11 (.force 41 61 (.fork 22 52 60)))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8021100000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8401100000000000,
     True.intro⟩

public theorem win_29_8100000000008000 : Winning 30 0x29 0x8100000000008000 :=
  nodePacked 60 1 false
    [(0x2006, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 7 52 (.force 6 4 (.force 12 9 (.force 28 44 (.force 25 19 (.fork 38 51 54)))))))))),
    (0x2cf769b76db70990, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))),
    (0x100010005640, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.force 42 43 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 32 16 47))))))))),
    (0x4208064802480000, .force 1 2 (.force 9 13 (.force 20 40 (.force 12 6 (.force 28 44 (.force 4 8 (.force 24 16 (.fork 36 48 52))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_70040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_e0040000000,
     True.intro⟩

public theorem win_29_8420000000000000 : Winning 30 0x29 0x8420000000000000 :=
  nodePacked 48 1 false
    [(0x6, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0xff50, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x7bdeffffffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000000006 : Winning 30 0x1009 0x8000000000000006 :=
  nodePacked 60 4 false
    [(0x40b30408ed97c490, .force 6 9 (.force 22 41 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x2d04e9b700282920, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x48000002400040, .force 44 28 (.force 40 20 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x200024000000200, .force 28 44 (.force 20 40 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x10000000, .force 40 20 (.force 41 22 (.force 42 43 (.force 9 6 (.force 25 57 (.fork 8 4 59)))))),
    (0x100000000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009_8000000000000012 : Winning 30 0x1009 0x8000000000000012 :=
  nodePacked 38 2 false
    [(0xfb7edb7edb7eda4, .force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.fork 6 9 54))))),
    (0x7040000000000240, .force 51 25 (.force 34 17 (.force 42 46 (.force 35 19 (.force 41 44 (.force 43 40 (.force 47 39 (.fork 32 33 37)))))))),
    (0x8000800080000, .force 6 9 (.force 22 54 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 52 7 (.fork 48 24 56))))))))),
    (0x400000, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 28 (.force 40 20 (.force 36 32 (.force 42 43 (.force 34 46 (.force 24 48 (.fork 8 56 59))))))))))),
    (0x2000000, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.force 46 42 (.force 33 32 (.force 37 45 (.force 36 39 (.fork 48 18 24))))))))))),
    (0x10000000, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 22 (.force 40 20 (.force 36 32 (.force 42 43 (.force 34 46 (.force 24 48 (.fork 8 56 59))))))))))),
    (0x120000000000, .force 51 25 (.force 34 17 (.force 42 46 (.force 35 19 (.force 33 32 (.force 18 48 (.force 2 50 (.force 22 62 (.fork 6 9 54)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
