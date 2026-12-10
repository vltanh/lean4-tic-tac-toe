module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_100000004000010 : Winning 30 0x29 0x100000004000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xfefffdfffbffc580, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9, 11, 41] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000004000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000004000042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000004004002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4004004000002,
     True.intro⟩

public theorem win_29_100000004000040 : Winning 30 0x29 0x100000004000040 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 45 33 (.fork 15 10 30))))))),
    (0x4ebff0bfbb0bff90, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.fork 1 2 61))))),
    (0x1040094040d40000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 25 57 (.force 21 61 (.fork 42 59 63))))))),
    (0x8000040000200000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000004000200 : Winning 30 0x29 0x100000004000200 :=
  nodePacked 41 1 false
    [(0x6000000000000006, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 45 33 (.fork 15 10 30))))))),
    (0xefff0fffb8ffdd0, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x1000090000100000, .force 1 2 (.force 21 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))),
    (0x8000040000200000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0x400000, .force 1 2 (.force 21 61 (.force 42 63 (.force 37 53 (.force 33 45 (.force 32 47 (.fork 48 16 18)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000004000400 : Winning 30 0x29 0x100000004000400 :=
  nodePacked 42 1 false
    [(0x2000000000000006, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0xefff8fffb0ff3d0, .force 2 1 (.force 22 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x5000010000d00000, .force 1 2 (.force 13 9 (.force 21 63 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [11, 21, 41, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_100020000000a0,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_10042000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_10002000400020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_8010002000000020,
     True.intro⟩

public theorem win_29_100000004000800 : Winning 30 0x29 0x100000004000800 :=
  nodePacked 41 1 false
    [(0x6, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 45 33 (.fork 15 10 30))))))),
    (0x4efff0ffbb8bf7d0, .force 1 2 (.force 21 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0xb0000d0040740000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000004001000 : Winning 30 0x29 0x100000004001000 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 15 10 (.force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.fork 45 30 33))))))),
    (0x4efff0ffbb0befd0, .force 60 22 (.force 40 20 (.force 42 43 (.force 1 2 (.fork 21 61 63))))),
    (0x90000d0040d40000, .force 1 2 (.force 10 15 (.force 13 9 (.force 21 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))),
    (0x200000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 57 25 (.force 60 22 (.force 30 45 (.force 51 54 (.force 27 39 (.force 43 59 (.fork 40 20 42)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000100000002 : Winning 30 0x29 0x100000100000002 :=
  nodePacked 63 2 false
    [(0x7ade7bde7bde7bd4, .force 21 42 (.force 37 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x800080008400, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x421042004210000, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000100000004 : Winning 30 0x29 0x100000100000004 :=
  nodePacked 63 1 false
    [(0x3ade7bde7b9e3b92, .force 21 42 (.force 37 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x80008000c440, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x4421042004610000, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000100000010 : Winning 30 0x29 0x100000100000010 :=
  nodePacked 21 1 false
    [(0x30000b0000500006, .force 15 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x4efff0feff8fffc0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000100000040 : Winning 30 0x29 0x100000100000040 :=
  nodePacked 21 1 false
    [(0x7000030000d00002, .force 15 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xefff8feff0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000100000200 : Winning 30 0x29 0x100000100000200 :=
  nodePacked 21 1 false
    [(0x30000b0000500006, .force 15 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x4efff0feff8ffdd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 48 18 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000100000400 : Winning 30 0x29 0x100000100000400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xefff8feff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000050000d00000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000100001000 : Winning 30 0x29 0x100000100001000 :=
  nodePacked 21 1 false
    [(0x7ade7bde7bde6bd6, .force 15 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x421802084018400, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000100008000 : Winning 30 0x29 0x100000100008000 :=
  nodePacked 21 1 false
    [(0x2202200022022206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xdcdddddedddd5dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20022000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100004000000002 : Winning 30 0x29 0x100004000000002 :=
  nodePacked 21 2 false
    [(0x7ade7b9efbde7bd4, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x4008400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.force 51 59 (.force 34 17 (.force 35 19 (.force 33 32 (.fork 41 45 60))))))))))),
    (0x8400840100010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x21002000000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100004000000004 : Winning 30 0x29 0x100004000000004 :=
  nodePacked 63 1 false
    [(0x3ade3b9b7b9e3b92, .force 21 42 (.force 37 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x80008000c440, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x4421442404610000, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100004000000010 : Winning 30 0x29 0x100004000000010 :=
  nodePacked 21 1 false
    [(0x7ade7b9efbde7bc6, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x421802104018400, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100004000000040 : Winning 30 0x29 0x100004000000040 :=
  nodePacked 22 1 false
    [(0xe000050000b00002, .force 60 41 (.force 15 10 (.force 30 45 (.force 7 11 (.force 26 18 (.fork 37 48 52)))))),
    (0x4, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0xefff8bfff0fff90, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x20000000000, .force 2 1 (.force 42 62 (.force 21 63 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0x1000000000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 42 62 (.force 63 21 (.force 47 31 (.fork 37 32 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100004000000200 : Winning 30 0x29 0x100004000000200 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xefff0bfff8ffdd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100004000000400 : Winning 30 0x29 0x100004000000400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0xefff8bfff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000050000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100004000001000 : Winning 30 0x29 0x100004000001000 :=
  nodePacked 51 1 false
    [(0x5000700070006, .force 35 19 (.force 15 10 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))),
    (0xfef2ffb0fff0efd0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 9 13 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100004000008000 : Winning 30 0x29 0x100004000008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x4effb0bbff0f7fd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x90004d0400d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100008000000002 : Winning 30 0x29 0x100008000000002 :=
  nodePacked 21 2 false
    [(0x6ece7b5f7bde7bd4, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x4000400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 35 34 (.force 41 45 (.force 44 38 (.fork 40 36 43))))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x8000840080010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x1031002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100008000000004 : Winning 30 0x29 0x100008000000004 :=
  nodePacked 21 1 false
    [(0x7ade73567bde7bd2, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4008400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x84008c0980010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x21002000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 42 63 (.fork 40 20 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100008000000010 : Winning 30 0x29 0x100008000000010 :=
  nodePacked 21 1 false
    [(0x20000b0000500006, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x4efff07fff8fffc0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x9000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100008000000040 : Winning 30 0x29 0x100008000000040 :=
  nodePacked 21 1 false
    [(0x5000030000d00806, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x2efff87ffb0ff790, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040004000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100008000000200 : Winning 30 0x29 0x100008000000200 :=
  nodePacked 21 1 false
    [(0x20000b0000500006, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x4efff07fff8ffdd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x9000040000000000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 48 18 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100008000000400 : Winning 30 0x29 0x100008000000400 :=
  nodePacked 21 1 false
    [(0x806, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 60 22 (.fork 40 20 43)))))))),
    (0x2efff87ffb0ff3d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000050004d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100008000001000 : Winning 30 0x29 0x100008000001000 :=
  nodePacked 21 1 false
    [(0x7000030000500006, .force 63 42 (.force 15 10 (.force 37 53 (.force 31 47 (.fork 26 16 48))))),
    (0xefff07fff8fefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000c0000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100020004000000 : Winning 30 0x29 0x100020004000000 :=
  nodePacked 11 1 false
    [(0xfefffdfffbff7356, .fork 15 7 10),
    (0x8080, .force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 10)))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.fork 7 4 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100040000000002 : Winning 30 0x29 0x100040000000002 :=
  nodePacked 12 2 false
    [(0xfefffbffffffec04, .force 6 9 (.fork 4 7 8)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4040000000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4040000000210,
     True.intro⟩

public theorem win_29_100040000000004 : Winning 30 0x29 0x100040000000004 :=
  nodePacked 6 1 false
    [(0xbefffbffffbf7302, .force 7 4 (.fork 15 10 11)),
    (0x8c00, .force 4 7 (.fork 12 8 9))]
    [4, 7, 22, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_100040000000014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_100040000000084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_100040000400004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2800020000000002,
     True.intro⟩

public theorem win_29_100040000000010 : Winning 30 0x29 0x100040000000010 :=
  nodePacked 51 1 false
    [(0x7000700060006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))),
    (0xfef0fbf0fff1ffc0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x800080000, .force 1 2 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 21 61 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100040000000040 : Winning 30 0x29 0x100040000000040 :=
  nodePacked 51 1 false
    [(0x7000700060002, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))),
    (0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))))))),
    (0xfef0fbf0fff1ff90, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x800080000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 25 38 (.force 41 57 (.force 21 61 (.fork 17 29 34)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100040000000200 : Winning 30 0x29 0x100040000000200 :=
  nodePacked 22 1 false
    [(0xe8eed0ddb9bb7056, .force 15 10 (.force 60 41 (.force 30 45 (.force 26 18 (.force 37 48 (.fork 7 11 52)))))),
    (0x10000000000080, .force 15 10 (.force 60 41 (.force 30 45 (.force 26 18 (.force 37 48 (.force 21 53 (.fork 20 23 40))))))),
    (0x400090002000d00, .force 1 2 (.force 41 60 (.force 21 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))),
    (0x40008000, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.force 53 37 (.force 63 43 (.force 48 58 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))))))))),
    (0x1201202204040000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 54 (.force 21 55 (.force 23 20 (.force 63 43 (.force 29 46 (.fork 25 17 51))))))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 54 (.force 21 55 (.force 23 20 (.force 25 51 (.force 29 17 (.fork 63 43 46)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100040000000400 : Winning 30 0x29 0x100040000000400 :=
  nodePacked 26 1 false
    [(0xbef4fbd0f9b00100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 48 37 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))),
    (0xa000f020f0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 48 (.force 22 52 (.force 60 41 (.force 21 53 (.fork 20 23 40))))))))))]
    [1, 2, 4, 6, 7, 9, 11, 12, 13, 14, 15, 22, 37, 48, 62] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2000002000000820,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_20000020000000a0,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2000002000004020,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208488_2000002000000860),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2000002000000024,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2000002000000220,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2000002000000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2000002000001020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2000002000000120,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2000002000000030,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2000002000000021,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208488_2000002000400820),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2000042000000020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_a000002000000020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2010002000000020,
     True.intro⟩

public theorem win_29_100040000001000 : Winning 30 0x29 0x100040000001000 :=
  nodePacked 51 1 false
    [(0x7000700060006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))),
    (0xfef0fbf0fff1efd0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 9 13 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100040000008000 : Winning 30 0x29 0x100040000008000 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))))))),
    (0xfef4fb70f7f07fd0, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))))))),
    (0x20006000e0000, .force 1 2 (.force 32 16 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))),
    (0x8008908000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 21 53 (.fork 41 45 61)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8140000000002,
     True.intro⟩

public theorem win_29_100080000000002 : Winning 30 0x29 0x100080000000002 :=
  nodePacked 21 2 false
    [(0x6ace73df7bde7bd4, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 22 60 (.force 7 52 (.fork 15 11 26))))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 29 25 (.force 12 46 (.force 6 9 (.fork 4 7 8))))))))))),
    (0x8400840080010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4000000, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))))),
    (0x1031002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 63 42 (.fork 51 27 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100080000000004 : Winning 30 0x29 0x100080000000004 :=
  nodePacked 48 1 false
    [(0x7ade71defbde3392, .force 32 16 (.force 15 10 (.force 37 26 (.force 21 53 (.fork 42 47 63))))),
    (0x40, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 21 53 (.fork 41 45 61))))))))))),
    (0x400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 41 45 (.fork 21 53 61)))))))))))),
    (0x8800, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))))))),
    (0x400060004004000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x8020800100210000, .force 33 18 (.force 15 10 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0x2000000000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100080000000010 : Winning 30 0x29 0x100080000000010 :=
  nodePacked 21 1 false
    [(0x7000030000d00006, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0xefff0ffff0fffc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100080000000040 : Winning 30 0x29 0x100080000000040 :=
  nodePacked 48 1 false
    [(0xc000e000e0002, .force 32 16 (.force 15 10 (.force 37 26 (.force 21 53 (.fork 42 47 63))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 21 53 (.fork 41 45 61))))))))))),
    (0xfef2f7f0fff0ff90, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x100010000, .force 15 10 (.force 37 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100080000000200 : Winning 30 0x29 0x100080000000200 :=
  nodePacked 48 1 false
    [(0xc000e000e0006, .force 32 16 (.force 15 10 (.force 37 26 (.force 21 53 (.fork 42 47 63))))),
    (0xfef2f7f0fff0fdd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x100010000, .force 1 2 (.force 33 18 (.force 15 10 (.force 37 26 (.force 21 53 (.fork 41 45 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100080000000400 : Winning 30 0x29 0x100080000000400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 33 18 (.force 7 11 (.force 41 45 (.fork 22 52 60))))))))),
    (0xefff0ffff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000050000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 15 11 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100080000001000 : Winning 30 0x29 0x100080000001000 :=
  nodePacked 48 1 false
    [(0xc000e000e0006, .force 32 16 (.force 15 10 (.force 37 26 (.force 21 53 (.fork 42 47 63))))),
    (0xfef2f7f0fff0efd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x100010000, .force 15 10 (.force 7 11 (.force 33 18 (.force 37 26 (.force 41 45 (.fork 22 52 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100080000008000 : Winning 30 0x29 0x100080000008000 :=
  nodePacked 21 1 false
    [(0x6, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 29 25 (.force 12 46 (.force 6 9 (.fork 4 7 8))))))))))),
    (0xeff70ff7f0f7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000850080d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100200000000002 : Winning 30 0x29 0x100200000000002 :=
  nodePacked 63 2 false
    [(0x6ece5bdf7bde7bd4, .force 21 42 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x800080008400, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x1031042004210000, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100200000000004 : Winning 30 0x29 0x100200000000004 :=
  nodePacked 21 1 false
    [(0x7ade0bde7bde7bd2, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4008400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x8400d40180010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x21002000000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100200000000010 : Winning 30 0x29 0x100200000000010 :=
  nodePacked 21 1 false
    [(0x7000030000d00006, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0xeffd8ffff0fffc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100200000000040 : Winning 30 0x29 0x100200000000040 :=
  nodePacked 21 1 false
    [(0x7000030000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xeffd8ffff0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100200000000200 : Winning 30 0x29 0x100200000000200 :=
  nodePacked 63 1 false
    [(0x30000b0000d00006, .force 21 42 (.force 37 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x4effd0ffff0ffdd0, .force 23 43 (.force 1 2 (.force 21 42 (.force 22 20 (.fork 41 60 61))))),
    (0x40000200000, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100200000000400 : Winning 30 0x29 0x100200000000400 :=
  nodePacked 21 1 false
    [(0x6000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xeffd8ffff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x9000050000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100200000001000 : Winning 30 0x29 0x100200000001000 :=
  nodePacked 21 1 false
    [(0x70000b0000d00006, .force 63 42 (.force 15 10 (.force 37 53 (.force 31 47 (.fork 26 16 48))))),
    (0xeffd0ffff0fefd0, .force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 41 61 (.force 37 53 (.fork 22 52 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100200000008000 : Winning 30 0x29 0x100200000008000 :=
  nodePacked 60 1 false
    [(0x2000000000000006, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 7 52 (.force 6 4 (.force 12 9 (.force 28 44 (.force 25 19 (.fork 38 51 54)))))))))),
    (0x4effd0ffff0f7fd0, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x8000090000b00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))),
    (0x60000400000, .force 1 2 (.force 9 13 (.force 20 40 (.force 12 6 (.force 28 44 (.force 4 8 (.force 24 16 (.fork 36 48 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_101000000000010 : Winning 30 0x29 0x101000000000010 :=
  nodePacked 60 1 false
    [(0x2000000000000006, .force 15 10 (.force 45 30 (.force 41 22 (.force 37 33 (.force 40 20 (.force 42 43 (.fork 21 53 63))))))),
    (0xeeef0efff8fffc0, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0x10000500000, .force 1 2 (.force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.force 21 41 (.fork 63 42 62))))))),
    (0x20000200000, .force 1 2 (.force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.force 63 62 (.force 23 43 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))))))),
    (0xc0100c1000000000, .force 1 2 (.force 13 9 (.force 20 40 (.force 15 10 (.force 45 30 (.force 61 29 (.fork 41 21 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_108000000000002 : Winning 30 0x29 0x108000000000002 :=
  nodePacked 21 2 false
    [(0x7ad67bdf7bde7bd4, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x4008400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x21802080010000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x8400040000000000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_108000000000004 : Winning 30 0x29 0x108000000000004 :=
  nodePacked 21 1 false
    [(0x72567bde7bde7bd2, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xc00000184010400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x20002000008000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x8081840000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.fork 22 52 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_108000000000010 : Winning 30 0x29 0x108000000000010 :=
  nodePacked 48 1 false
    [(0x7ed679de7bde73c6, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0x40004008c00, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 21 53 (.fork 41 45 61))))))),
    (0x8020800180210000, .force 1 2 (.force 33 18 (.force 13 9 (.force 15 10 (.force 37 26 (.fork 49 17 25)))))),
    (0x22000000000, .force 2 1 (.force 18 33 (.force 32 16 (.force 50 34 (.force 10 15 (.force 14 6 (.force 26 38 (.force 22 30 (.fork 42 58 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_108000000000040 : Winning 30 0x29 0x108000000000040 :=
  nodePacked 21 1 false
    [(0x7000030000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x677f8ffff0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8880040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_108000000000200 : Winning 30 0x29 0x108000000000200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xef7f1ffff0ffdd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_108000000000400 : Winning 30 0x29 0x108000000000400 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.force 55 4 (.force 7 23 (.fork 15 11 26))))))))))),
    (0x677f8ffff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd880050000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_108000000001000 : Winning 30 0x29 0x108000000001000 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0xef7f1bffd0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_108000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_108004000001000,
     True.intro⟩

public theorem win_29_108000000008000 : Winning 30 0x29 0x108000000008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xef7f17ff70f7fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_108000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_108008000008000,
     True.intro⟩

public theorem win_29_120000000000004 : Winning 30 0x29 0x120000000000004 :=
  nodePacked 48 1 false
    [(0xeacad9d9bbbb3312, .force 33 18 (.force 15 10 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0x40, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 11 7 (.force 41 45 (.force 42 47 (.fork 21 61 63))))))))))))),
    (0x8880, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))))))),
    (0x400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))))))))),
    (0x1414260044404000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x600040000, .force 16 32 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 26 37 (.force 21 31 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.fork 25 19 57))))))))))))),
    (0x2000000000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
