module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_8000800001000 : Winning 30 0x29 0x8000800001000 :=
  nodePacked 21 1 false
    [(0x7bd67b96f9de6bd6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000802001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004800001000,
     True.intro⟩

public theorem win_29_8000800008000 : Winning 30 0x29 0x8000800008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f077f78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000808008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008800008000,
     True.intro⟩

public theorem win_29_8001000000200 : Winning 30 0x29 0x8001000000200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xff7f1efff0ffdd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8002000000200 : Winning 30 0x29 0x8002000000200 :=
  nodePacked 41 1 false
    [(0x6, .force 15 10 (.force 11 7 (.force 26 56 (.force 22 60 (.force 18 30 (.force 48 33 (.force 16 32 (.force 17 19 (.force 21 31 (.force 23 20 (.fork 63 42 43))))))))))),
    (0x2db7f0dfff1ffdd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x200000, .force 2 1 (.force 10 15 (.force 14 6 (.force 22 60 (.force 42 62 (.force 26 58 (.force 50 38 (.fork 18 30 34)))))))),
    (0x400000, .force 1 2 (.force 10 15 (.force 21 61 (.force 42 63 (.force 40 43 (.force 26 58 (.force 56 11 (.force 8 24 (.force 4 12 (.force 7 6 (.force 60 20 (.force 48 52 (.fork 16 31 32))))))))))))),
    (0x5240090000800000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 31 16 (.fork 63 42 47))))))),
    (0x40000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 16 31 (.force 22 60 (.force 18 30 (.fork 48 32 33))))))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8004000000002 : Winning 30 0x29 0x8004000000002 :=
  nodePacked 12 2 false
    [(0xfff7ffbfffffec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 10 15 (.fork 9 6 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8004000000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8004000000042,
     True.intro⟩

public theorem win_29_8004000000004 : Winning 30 0x29 0x8004000000004 :=
  nodePacked 12 1 false
    [(0xfff7ffbfffffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8004000000044,
     True.intro⟩

public theorem win_29_8004000000040 : Winning 30 0x29 0x8004000000040 :=
  nodePacked 22 1 false
    [(0xe0800d0000a00012, .force 41 60 (.force 15 10 (.force 7 11 (.force 37 52 (.force 33 45 (.fork 48 18 26)))))),
    (0x4, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0xf77f0bffd1fef80, .force 2 1 (.force 42 62 (.force 63 21 (.force 43 23 (.fork 41 40 60))))),
    (0x1000020000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 42 62 (.fork 21 53 63))))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_1002000008020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_1002004000020,
     True.intro⟩

public theorem win_29_8004000000200 : Winning 30 0x29 0x8004000000200 :=
  nodePacked 41 1 false
    [(0xe0400d0000300046, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60)))))),
    (0xfb7f0bffd8fed90, .force 60 22 (.force 1 2 (.force 40 20 (.force 21 61 (.fork 42 43 63))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_1000004008020,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_1002004000020,
     True.intro⟩

public theorem win_29_8004000000400 : Winning 30 0x29 0x8004000000400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x777f8bffd0febd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd880050000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 49 17 25))))))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000001400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004002000400,
     True.intro⟩

public theorem win_29_8004000001000 : Winning 30 0x29 0x8004000001000 :=
  nodePacked 25 1 false
    [(0xddd0dd9fddddcdd0, .force 1 2 (.force 13 9 (.force 37 49 (.force 21 53 (.force 29 17 (.fork 61 41 45)))))),
    (0x27202020020000, .force 1 2 (.force 9 13 (.force 41 57 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 21 61 63))))))),
    (0x2200020000200000, .force 1 2 (.force 13 9 (.force 15 10 (.force 37 49 (.force 48 26 (.force 16 32 (.force 18 33 (.force 19 17 (.force 22 28 (.fork 7 11 52))))))))))]
    [1, 2, 9, 13] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208048_8000040000000081,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208048_8000040000000801,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208048_8000040000000021,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_209048_8000040000000211),
     True.intro⟩

public theorem win_29_8004000008000 : Winning 30 0x29 0x8004000008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfff7ff3ff7ff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8004000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8004000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8004008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800c000008000,
     True.intro⟩

public theorem win_29_8004002000000 : Winning 30 0x29 0x8004002000000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfff7ffbffdffcd90, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9029_8004002000440),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_9029_8004002000440),
     True.intro⟩

public theorem win_29_8008000000200 : Winning 30 0x29 0x8008000000200 :=
  nodePacked 21 1 false
    [(0x70000b0008500006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f07ff78f7dd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 15 10 (.force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000008200,
     True.intro⟩

public theorem win_29_8008000000800 : Winning 30 0x29 0x8008000000800 :=
  nodePacked 21 1 false
    [(0x70000b0008500006, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0xff7f07ff78f77d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000008800,
     True.intro⟩

public theorem win_29_8010000000200 : Winning 30 0x29 0x8010000000200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f0ffff0ffdd0, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8020000000200 : Winning 30 0x29 0x8020000000200 :=
  nodePacked 21 1 false
    [(0x78d679def9de70d6, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x521002104010900, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 42 63 (.force 22 62 (.fork 38 54 55))))))),
    (0x800000008400, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x40000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 43 23 (.force 27 59 (.force 25 24 (.force 17 29 (.fork 49 13 33)))))))))))),
    (0x8000000000000000, .force 2 1 (.force 15 10 (.force 37 53 (.force 48 26 (.force 18 33 (.force 32 16 (.force 42 47 (.force 22 62 (.fork 7 11 52)))))))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8020002000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_208020000000200,
     True.intro⟩

public theorem win_29_8040000000200 : Winning 30 0x29 0x8040000000200 :=
  nodePacked 41 1 false
    [(0xeae0d9ddbbbf7156, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30)))))),
    (0x117000000000080, .force 15 10 (.force 60 22 (.force 45 30 (.force 37 33 (.force 21 53 (.fork 1 2 61)))))),
    (0x1400000040000c00, .force 1 2 (.force 21 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))),
    (0x200204008000, .force 1 2 (.force 21 61 (.force 37 53 (.force 22 60 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x400000, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 33 45 (.force 21 53 (.fork 1 2 61))))))),
    (0x2000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 16 31 (.force 22 60 (.force 18 30 (.fork 48 32 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8080000000200 : Winning 30 0x29 0x8080000000200 :=
  nodePacked 21 1 false
    [(0x7bd673defbde70d6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018d00, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8100000000002 : Winning 30 0x29 0x8100000000002 :=
  nodePacked 21 2 false
    [(0x7bd66bdefbde7bd4, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840104010000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8100000000004 : Winning 30 0x29 0x8100000000004 :=
  nodePacked 21 1 false
    [(0x73560bde7bde7bd2, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xa0002000008000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x8c01e40184010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8100000000010 : Winning 30 0x29 0x8100000000010 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7e1ffff0fffc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8100000000040 : Winning 30 0x29 0x8100000000040 :=
  nodePacked 21 1 false
    [(0x7000030000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x777e8ffff0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8880040000000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8100000000200 : Winning 30 0x29 0x8100000000200 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7e0ffff8ffdd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8100000000400 : Winning 30 0x29 0x8100000000400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x777e8ffff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd880050000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8100000001000 : Winning 30 0x29 0x8100000001000 :=
  nodePacked 21 1 false
    [(0x60000a0000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7e1bfed0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [25, 28, 38, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8100002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8100010001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8104000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1008100000001000,
     True.intro⟩

public theorem win_29_8100000008000 : Winning 30 0x29 0x8100000008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7e07ff78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8100008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8108000008000,
     True.intro⟩

public theorem win_29_8200000000002 : Winning 30 0x29 0x8200000000002 :=
  nodePacked 21 2 false
    [(0x7bd65bdefbde7bd4, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840104010000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8200000000004 : Winning 30 0x29 0x8200000000004 :=
  nodePacked 21 1 false
    [(0x7bd65bdefbde3b92, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x4040, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x8000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 22 20 (.force 55 39 (.fork 4 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8200000000010 : Winning 30 0x29 0x8200000000010 :=
  nodePacked 21 1 false
    [(0x7bd65bdefbde7bc6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8200000000040 : Winning 30 0x29 0x8200000000040 :=
  nodePacked 21 1 false
    [(0x7000030000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x777d8ffff0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8880040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8200000000200 : Winning 30 0x29 0x8200000000200 :=
  nodePacked 21 1 false
    [(0x70000b0000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7d0ffff0ffdd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8200000000400 : Winning 30 0x29 0x8200000000400 :=
  nodePacked 21 1 false
    [(0x7800000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x777d8ffff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x80020000500000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))))),
    (0x8000050000800000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8200000001000 : Winning 30 0x29 0x8200000001000 :=
  nodePacked 21 1 false
    [(0x7bd65b9ef9de6bd6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 63 42 (.force 1 2 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 41 60 61))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8200002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8204000001000,
     True.intro⟩

public theorem win_29_8200000008000 : Winning 30 0x29 0x8200000008000 :=
  nodePacked 60 1 false
    [(0x6242404022027646, .force 22 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63)))))))),
    (0xd95993fd59d0990, .force 1 2 (.force 9 13 (.force 41 22 (.force 25 57 (.force 21 61 (.force 29 17 (.force 12 6 (.fork 63 42 46)))))))),
    (0x8020060000600000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_124000000800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_24800000800,
     True.intro⟩

public theorem win_29_8400000000002 : Winning 30 0x29 0x8400000000002 :=
  nodePacked 21 2 false
    [(0x7bd63bdefbde7bd4, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8400000000004 : Winning 30 0x29 0x8400000000004 :=
  nodePacked 21 1 false
    [(0x7bd63bdefbde3b92, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x4040, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x20002000000400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x8000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8400000000010 : Winning 30 0x29 0x8400000000010 :=
  nodePacked 21 1 false
    [(0x7bd63bdefbde7bc6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8400000000040 : Winning 30 0x29 0x8400000000040 :=
  nodePacked 42 1 false
    [(0x50000b0000d00006, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x2ff7b0ffff0fff90, .force 63 21 (.force 43 23 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x8000000000200000, .force 2 1 (.force 15 10 (.force 7 11 (.force 22 62 (.force 37 52 (.force 32 47 (.fork 48 16 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8400000000200 : Winning 30 0x29 0x8400000000200 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7b0ffff8ffdd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8400000000400 : Winning 30 0x29 0x8400000000400 :=
  nodePacked 21 1 false
    [(0x20004006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2777b8ff9f0fabd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd880050040d01000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8400000001000 : Winning 30 0x29 0x8400000001000 :=
  nodePacked 37 1 false
    [(0x7bd63b9ed9de6bd6, .force 15 10 (.force 48 26 (.force 32 16 (.force 21 53 (.fork 42 47 63))))),
    (0x401040104018400, .force 21 53 (.force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.fork 25 17 49)))))),
    (0x20800000200000, .force 15 10 (.force 11 7 (.force 26 48 (.force 41 56 (.force 60 22 (.fork 45 30 33))))))]
    [25, 29, 38, 63] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8004001001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8001001001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8000003001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_9000001001000,
     True.intro⟩

public theorem win_29_8400000008000 : Winning 30 0x29 0x8400000008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7b07ff78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 12 8 (.force 23 20 (.fork 55 38 39)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8400008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8408000008000,
     True.intro⟩

public theorem win_29_8800000000200 : Winning 30 0x29 0x8800000000200 :=
  nodePacked 41 1 false
    [(0xe0000d0000300006, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48)))))),
    (0xff770ffff8ffdd0, .force 60 22 (.force 1 2 (.force 40 20 (.force 21 61 (.fork 42 43 63))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_9000000000002 : Winning 30 0x29 0x9000000000002 :=
  nodePacked 21 2 false
    [(0x7bc0f0dffb0f7354, .force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.force 15 10 (.fork 7 11 52)))))),
    (0x80, .force 63 42 (.force 23 43 (.force 22 20 (.force 15 10 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 60 41 45)))))))),
    (0x8c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x30002000500000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x800000, .force 15 10 (.force 37 53 (.force 7 11 (.force 4 6 (.force 52 22 (.force 36 20 (.fork 38 39 55))))))),
    (0x84000f0004000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000002,
     True.intro⟩

public theorem win_29_9000000000004 : Winning 30 0x29 0x9000000000004 :=
  nodePacked 21 1 false
    [(0x6a00fcdfff0f3012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x800000000044c0, .force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.force 41 60 (.force 1 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))))),
    (0x400000000008b00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x1170002000100000, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))))))),
    (0x8000000000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53))))))))),
    (0x30000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000004,
     True.intro⟩

public theorem win_29_9000000000010 : Winning 30 0x29 0x9000000000010 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 63 42 (.force 15 10 (.force 7 11 (.force 37 53 (.force 23 43 (.fork 22 20 52)))))),
    (0xff0f1ffff0fffc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x80000c0000d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))),
    (0x20000000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 7 11 (.force 22 52 (.fork 23 20 43))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000010,
     True.intro⟩

public theorem win_29_9000000000040 : Winning 30 0x29 0x9000000000040 :=
  nodePacked 21 1 false
    [(0x3340000000000002, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 15 10 (.fork 7 11 52)))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x4ca0f0ffff0fff90, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0xb0000900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 42 62 63)))))),
    (0x8010040000400000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000040,
     True.intro⟩

public theorem win_29_9000000000200 : Winning 30 0x29 0x9000000000200 :=
  nodePacked 21 1 false
    [(0x3000000000000006, .force 15 10 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0x4ff0f0ffff0ffdd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x90000d00000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47))))))),
    (0x20000000000, .force 10 15 (.force 37 53 (.force 2 1 (.force 6 14 (.force 7 4 (.force 22 52 (.fork 42 62 63))))))),
    (0x40000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000200,
     True.intro⟩

public theorem win_29_9000000000400 : Winning 30 0x29 0x9000000000400 :=
  nodePacked 21 1 false
    [(0x2200000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x48a0f0fffb0ffbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x95500d0004d00000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000400,
     True.intro⟩

public theorem win_29_9000000001000 : Winning 30 0x29 0x9000000001000 :=
  nodePacked 37 1 false
    [(0xa000000000000006, .force 15 10 (.force 7 11 (.force 22 52 (.force 60 41 (.force 20 40 (.fork 21 23 53)))))),
    (0x4fd0f08ffc0fefd0, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x10000d0000d00000, .force 1 2 (.force 13 9 (.force 21 53 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))),
    (0x200000, .force 15 10 (.force 7 11 (.force 2 1 (.force 22 52 (.force 42 62 (.force 47 32 (.force 63 31 (.force 43 23 (.fork 41 40 60))))))))),
    (0x20020000000000, .force 15 10 (.force 7 11 (.force 2 1 (.force 22 52 (.force 42 62 (.force 47 32 (.fork 63 21 31)))))))]
    [24, 25, 36, 38, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8008400000001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8008004000001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8008000020001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8008000002001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8088000000001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8808000000001000,
     True.intro⟩

public theorem win_29_9000000008000 : Winning 30 0x29 0x9000000008000 :=
  nodePacked 12 1 false
    [(0xfff0ff5ff3ff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 27, 37, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9002000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9008000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_b000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_d000000008000,
     True.intro⟩

public theorem win_29_a000000000002 : Winning 30 0x29 0xa000000000002 :=
  nodePacked 21 2 false
    [(0x7bd07bdc7bdc7bd4, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8400840184010000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))]
    [17, 33, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_a000000020002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_a000200000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000000002,
     True.intro⟩

public theorem win_29_a000000000004 : Winning 30 0x29 0xa000000000004 :=
  nodePacked 21 1 false
    [(0x59d07bdefbde3b92, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x4440, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8400840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x2220002000000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 22 20 (.force 55 39 (.fork 4 6 38)))))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000000004,
     True.intro⟩

public theorem win_29_a000000000010 : Winning 30 0x29 0xa000000000010 :=
  nodePacked 21 1 false
    [(0x7bd07bde7bde7bc6, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x420802184018400, .force 63 42 (.force 1 2 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000000010,
     True.intro⟩

public theorem win_29_a000000000040 : Winning 30 0x29 0xa000000000040 :=
  nodePacked 21 1 false
    [(0x32400b0000d00002, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x4, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4db0f0ffff0fff90, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000000040,
     True.intro⟩

public theorem win_29_a000000000200 : Winning 30 0x29 0xa000000000200 :=
  nodePacked 21 1 false
    [(0x70000b0000d00006, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0xff0f0ffff0ffdd0, .force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000000200,
     True.intro⟩

public theorem win_29_a000000000400 : Winning 30 0x29 0xa000000000400 :=
  nodePacked 21 1 false
    [(0x1000000000504046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.force 44 36 (.fork 35 34 38))))))))),
    (0x4bf0f0fffb0fbb90, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x84000d0004800000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.fork 41 60 61))))))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000000400,
     True.intro⟩

public theorem win_29_a000000001000 : Winning 30 0x29 0xa000000001000 :=
  nodePacked 37 1 false
    [(0x7bd07b9e79de6bd6, .force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.fork 21 53 63))))),
    (0x400800184018400, .force 1 2 (.force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))),
    (0x8020040000200000, .force 15 10 (.force 7 11 (.force 1 2 (.force 22 52 (.force 41 60 (.force 33 45 (.fork 48 18 26)))))))]
    [25, 38, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_88004000001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_88000002001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8088000000001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_888000000001000,
     True.intro⟩

public theorem win_29_a000000008000 : Winning 30 0x29 0xa000000008000 :=
  nodePacked 12 1 false
    [(0xfff0ff7ff7ff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 27, 39, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_a000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_a000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_a000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_a008000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_b000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e000000008000,
     True.intro⟩

public theorem win_29_b000000000000 : Winning 30 0x29 0xb000000000000 :=
  nodePacked 50 1 false
    [(0x2b90, .force 2 1 (.force 18 34 (.force 10 15 (.force 14 6 (.force 26 38 (.force 42 58 (.fork 22 30 62))))))),
    (0xfff0ffffffff4000, .force 15 10 (.force 7 11 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [1, 2, 6, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24009_b002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24009_b004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24009_4b000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24009_40000b000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24009_100000000b000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24009_800000000b000,
     True.intro⟩

public theorem win_29_c000000000002 : Winning 30 0x29 0xc000000000002 :=
  nodePacked 21 2 false
    [(0x7bd07bdf7bde7bd4, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8400840084010000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))]
    [48, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000000002,
     True.intro⟩

public theorem win_29_c000000000004 : Winning 30 0x29 0xc000000000004 :=
  nodePacked 21 1 false
    [(0x73507bda7bda7bd2, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xa0002000008000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x8c00840184010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [18, 34, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_c000000040004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_c000400000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000000004,
     True.intro⟩

public theorem win_29_c000000000010 : Winning 30 0x29 0xc000000000010 :=
  nodePacked 21 1 false
    [(0x73507bdefbde7bc6, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0xca0802104018400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [48, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000000010,
     True.intro⟩

public theorem win_29_c000000000040 : Winning 30 0x29 0xc000000000040 :=
  nodePacked 21 1 false
    [(0x73507bde7bde7b96, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xca0802184018400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [48, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000000040,
     True.intro⟩

end TicTacToe.Qubic
