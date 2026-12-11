module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_400000004000200 : Winning 30 0x29 0x400000004000200 :=
  nodePacked 42 1 false
    [(0x7065030000500006, .force 15 10 (.force 63 21 (.force 31 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))),
    (0xb9af8fffb0ffdd0, .force 2 1 (.force 22 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x200000, .force 15 10 (.force 11 7 (.force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.force 27 59 (.force 39 51 (.force 47 35 (.fork 63 23 31)))))))))),
    (0x800000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 63 (.fork 38 54 55))))))))),
    (0x8000000000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.fork 38 54 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400000004000400 : Winning 30 0x29 0x400000004000400 :=
  nodePacked 42 1 false
    [(0x2bfff0ff7b0efbd0, .force 63 21 (.force 43 23 (.force 41 40 (.force 22 60 (.fork 2 1 62))))),
    (0x5000090080d10000, .force 1 2 (.force 13 9 (.force 21 63 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 63 21 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))))))]
    [1, 2, 21, 63] (by decide +kernel)
    ⟨moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008028_401040000000480),
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_20002000000022,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_20042000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_8020002000000020,
     True.intro⟩

public theorem win_29_400000008008000 : Winning 30 0x29 0x400000008008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xbf7f07ff78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))))))]
    [39, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_400008008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_408000008008000,
     True.intro⟩

public theorem win_29_400000010008000 : Winning 30 0x29 0x400000010008000 :=
  nodePacked 21 1 false
    [(0x2000000002000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xbfff0ffec867fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0001590000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400000020008000 : Winning 30 0x29 0x400000020008000 :=
  nodePacked 60 1 false
    [(0x60083048d2087646, .force 22 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63)))))))),
    (0x89f7c9b70db70990, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))),
    (0x200060000400000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400000040008000 : Winning 30 0x29 0x400000040008000 :=
  nodePacked 60 1 false
    [(0x40081048b20c7646, .force 22 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63)))))))),
    (0xa9f7e9b709b30990, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))),
    (0x200060004400000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400000080008000 : Winning 30 0x29 0x400000080008000 :=
  nodePacked 21 1 false
    [(0x2003a00022022206, .force 63 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x5bdc5ddf5ddd5dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20022000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8400000080008000,
     True.intro⟩

public theorem win_29_400000100008000 : Winning 30 0x29 0x400000100008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xbfff0feff8f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400000200008000 : Winning 30 0x29 0x400000200008000 :=
  nodePacked 60 1 false
    [(0x4008104c12087646, .force 22 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63)))))))),
    (0xa9f7e9b0edb70990, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))),
    (0x200060100400000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400000400008000 : Winning 30 0x29 0x400000400008000 :=
  nodePacked 60 1 false
    [(0x400c104a120c7646, .force 22 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63)))))))),
    (0xa9f3e9b0edb30990, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))),
    (0x200060100400000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400000800008000 : Winning 30 0x29 0x400000800008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xbfff0f7ff8f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400001000008000 : Winning 30 0x29 0x400001000008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x50100d0000500010, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0xbeff0efff8f7fc0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400002000000002 : Winning 30 0x29 0x400002000000002 :=
  nodePacked 12 2 false
    [(0xfbffffdfffffec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400002000000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400002000000042,
     True.intro⟩

public theorem win_29_400002000000004 : Winning 30 0x29 0x400002000000004 :=
  nodePacked 12 1 false
    [(0xfbffffdfffffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400002000000044,
     True.intro⟩

public theorem win_29_400002000000010 : Winning 30 0x29 0x400002000000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xfbffffdfffffcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400002000000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_400002000000042,
     True.intro⟩

public theorem win_29_400002000000040 : Winning 30 0x29 0x400002000000040 :=
  nodePacked 63 1 false
    [(0x5000030000700002, .force 15 10 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x4, .force 21 42 (.force 23 43 (.force 10 15 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.force 8 11 (.fork 12 4 46))))))))))),
    (0x2bfff0dfff0fff90, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x80000800000, .force 10 15 (.force 1 2 (.force 9 13 (.force 8 11 (.force 12 4 (.force 29 46 (.force 21 42 (.force 41 61 (.fork 25 17 57))))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 43 23 (.force 10 15 (.force 11 8 (.force 59 27 (.force 51 55 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400002000000200 : Winning 30 0x29 0x400002000000200 :=
  nodePacked 51 1 false
    [(0x3000700070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))),
    (0xfbf4ffd0fff0fdd0, .force 19 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 21 55 (.force 22 54 (.fork 42 62 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400002000000400 : Winning 30 0x29 0x400002000000400 :=
  nodePacked 12 1 false
    [(0x88ef88cf88efe006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400002000000440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_400002000000440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400002004000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400042000000400,
     True.intro⟩

public theorem win_29_400002000001000 : Winning 30 0x29 0x400002000001000 :=
  nodePacked 51 1 false
    [(0x3000700070006, .force 15 10 (.force 7 11 (.force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63)))))),
    (0xfbf4ffd0fff0efd0, .force 19 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x80000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.force 15 10 (.force 7 11 (.force 4 6 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))))))),
    (0x800000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 39 27 (.force 55 23 (.force 21 38 (.fork 63 42 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400002000008000 : Winning 30 0x29 0x400002000008000 :=
  nodePacked 48 1 false
    [(0xfbf4ffd0fff07fd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 34 35 (.fork 17 49 51))))))))))),
    (0x8000e000e0000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))))),
    (0x2000000000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 2, 32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8400002000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8400002000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8400002000100,
     True.intro⟩

public theorem win_29_400004000008000 : Winning 30 0x29 0x400004000008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.force 51 59 (.force 34 17 (.force 35 19 (.force 33 32 (.fork 41 45 60))))))))))),
    (0xbbff0bfff8f7f90, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xc0400d0000500040, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x1000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 33 49 (.force 37 53 (.force 48 18 (.fork 32 16 47)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400008000008000 : Winning 30 0x29 0x400008000008000 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.force 12 8 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))))))),
    (0xbf7f07ff78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))))))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_400008008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_408008000008000,
     True.intro⟩

public theorem win_29_400010000008000 : Winning 30 0x29 0x400010000008000 :=
  nodePacked 51 1 false
    [(0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 9 13 (.force 12 6 (.force 25 38 (.force 21 29 (.fork 41 57 61)))))))))),
    (0xfbf4fef0fff07fd0, .force 19 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000700070000, .force 1 2 (.force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))),
    (0x800080000, .force 17 34 (.force 1 2 (.force 9 13 (.force 12 6 (.force 25 38 (.force 21 29 (.fork 41 57 61)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8410000000002,
     True.intro⟩

public theorem win_29_400080000008000 : Winning 30 0x29 0x400080000008000 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0xfbf2f7f0fff07fd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 33 18 (.force 1 2 (.force 17 49 (.force 34 51 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44))))))))))),
    (0x40006000e0000, .force 16 32 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x8000900000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 21 53 (.fork 41 45 61)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8480000000002,
     True.intro⟩

public theorem win_29_400100000008000 : Winning 30 0x29 0x400100000008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xbffe0ffff8f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400200000008000 : Winning 30 0x29 0x400200000008000 :=
  nodePacked 60 1 false
    [(0x6008104832087646, .force 22 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63)))))))),
    (0x89f7c9b7cdb70990, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))),
    (0x200060000400000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400400000008000 : Winning 30 0x29 0x400400000008000 :=
  nodePacked 60 1 false
    [(0x4008104812087646, .force 22 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63)))))))),
    (0xa9f7a9b7edb70990, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))),
    (0x200060000400000, .force 40 20 (.force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400800000008000 : Winning 30 0x29 0x400800000008000 :=
  nodePacked 21 1 false
    [(0x2003200282022206, .force 63 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x5bdc5ddd7ddd5dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x20022000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8400800000008000,
     True.intro⟩

public theorem win_29_401000000000004 : Winning 30 0x29 0x401000000000004 :=
  nodePacked 63 1 false
    [(0x73f6737773773312, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x40c0, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 41 60 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))))))),
    (0x808800088088800, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x88000800000, .force 15 10 (.force 11 7 (.force 31 47 (.force 21 42 (.force 26 16 (.force 41 56 (.force 61 1 (.fork 60 22 62)))))))),
    (0x804000000, .force 42 21 (.force 15 10 (.force 7 11 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))))]
    [10, 42] (by decide +kernel)
    ⟨moveForcesPacked 42 21 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_2004418000_18400c0000000),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004600080_131020000000000),
     True.intro⟩

public theorem win_29_401000000000040 : Winning 30 0x29 0x401000000000040 :=
  nodePacked 21 1 false
    [(0x2000000000004006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xbfef1fffb0fbb90, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x400, .force 2 1 (.force 42 63 (.force 53 37 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x50000c0004d00000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 63 42 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))))))),
    (0x8000000000000000, .force 53 37 (.force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.force 56 24 (.fork 10 11 15)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_401000000000200 : Winning 30 0x29 0x401000000000200 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xbdef0ffff8ffdd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x10000b0000100000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 42 62 63))))))),
    (0x400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47))))))),
    (0x40000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))),
    (0x4020000000000000, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61)))))]
    [63] (by decide +kernel)
    ⟨moveForcesPacked 53 37 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600111_810040002001000),
     True.intro⟩

public theorem win_29_401000000000400 : Winning 30 0x29 0x401000000000400 :=
  nodePacked 12 1 false
    [(0x8ce88ef88efe006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 42, 53, 63] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_401000000000442),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_401000000000442),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_401000004000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_401040000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_421000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8401000000000400,
     True.intro⟩

public theorem win_29_401000000001000 : Winning 30 0x29 0x401000000001000 :=
  nodePacked 21 1 false
    [(0x7000020000100002, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xbdef0effe8fefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xc0000400000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))),
    (0x20010000000000, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000000000000000, .force 53 37 (.force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 54 52 (.force 60 57 (.force 41 22 (.fork 1 2 61)))))))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_401000001001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_401001000001000,
     True.intro⟩

public theorem win_29_401000000008000 : Winning 30 0x29 0x401000000008000 :=
  nodePacked 12 1 false
    [(0x8ce8ccf88ef2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 37, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_401000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_401000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_401000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_401002000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_421000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8401000000008000,
     True.intro⟩

public theorem win_29_402000000008000 : Winning 30 0x29 0x402000000008000 :=
  nodePacked 60 1 false
    [(0x4048104812007646, .force 22 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63)))))))),
    (0x8095e9b7edbf0990, .force 41 22 (.force 1 2 (.force 9 13 (.force 25 57 (.force 12 6 (.force 44 28 (.fork 38 35 51))))))),
    (0x2b20060000400000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_404000000008000 : Winning 30 0x29 0x404000000008000 :=
  nodePacked 21 1 false
    [(0x2000000400040006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xbbbf0fbff8b7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x90000d0000500000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x20000000000, .force 42 63 (.force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))))))]
    [54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_444000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4404000000008000,
     True.intro⟩

public theorem win_29_410000000000004 : Winning 30 0x29 0x410000000000004 :=
  nodePacked 48 1 false
    [(0x7bce7bde7bde3b92, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0x40, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 42 47 (.fork 21 53 63))))))))))),
    (0x400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.fork 21 53 63)))))))))))),
    (0x4000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x8020840180210000, .force 15 10 (.force 26 37 (.force 18 33 (.force 22 30 (.force 41 60 (.fork 11 7 56)))))),
    (0x4000000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6))))))))),
    (0x2000000000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8400010000004,
     True.intro⟩

public theorem win_29_410000000000010 : Winning 30 0x29 0x410000000000010 :=
  nodePacked 21 1 false
    [(0x7b0e7bcefbce7bc6, .force 15 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x8000040004000400, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0xe1802100018000, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60)))))]
    [20, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_410000000100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_410001000000010,
     True.intro⟩

public theorem win_29_410000000000040 : Winning 30 0x29 0x410000000000040 :=
  nodePacked 21 1 false
    [(0x70000a0000d00002, .force 15 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 15 10 26)))))))),
    (0xbeff1fffb0fbb90, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x4004400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_410000000000200 : Winning 30 0x29 0x410000000000200 :=
  nodePacked 48 1 false
    [(0xc000e000e0006, .force 15 10 (.force 32 16 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0xfbe2fff0fff0fdd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x100010000, .force 15 10 (.force 26 37 (.force 18 33 (.force 22 30 (.force 11 7 (.fork 41 56 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_410000000000400 : Winning 30 0x29 0x410000000000400 :=
  nodePacked 41 1 false
    [(0x4, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 61 (.force 9 13 (.force 25 57 (.force 8 59 (.force 56 24 (.fork 12 4 6)))))))))),
    (0x2aaaf0fffb1ffbd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x8000000000200000, .force 1 2 (.force 9 13 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x1000090000c00000, .force 1 2 (.force 21 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x4145000000000000, .force 60 22 (.force 40 20 (.force 42 43 (.force 1 2 (.fork 21 61 63)))))]
    [1, 26, 42] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_840000000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_840004000000040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_840000000400040,
     True.intro⟩

public theorem win_29_410000000001000 : Winning 30 0x29 0x410000000001000 :=
  nodePacked 48 1 false
    [(0x7bce7bde7bde6bd6, .force 15 10 (.force 32 16 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0x8020842084208400, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x100010000, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_410000000008000 : Winning 30 0x29 0x410000000008000 :=
  nodePacked 21 1 false
    [(0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0xbce70ff7f8f7fd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0018d0080500000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x2020020000000000, .force 63 42 (.force 43 23 (.force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_410000000008002,
     True.intro⟩

public theorem win_29_440000000008000 : Winning 30 0x29 0x440000000008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xbbbf1fffb0f7bd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x10000c0004d00400, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x8000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))))]
    [50, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_444000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4440000000008000,
     True.intro⟩

public theorem win_29_500000000008000 : Winning 30 0x29 0x500000000008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xfff0ffff8f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x50000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x8000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))))]
    [57, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_700000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d00000000008000,
     True.intro⟩

public theorem win_29_600000000008000 : Winning 30 0x29 0x600000000008000 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x40fff0fffb0f7bd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x10000d0004d00400, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0xa000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))))]
    [56, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_700000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e00000000008000,
     True.intro⟩

public theorem win_29_800004000000002 : Winning 30 0x29 0x800004000000002 :=
  nodePacked 21 2 false
    [(0x73de7b9f7bde7bd4, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 60 22 (.fork 40 20 43)))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x8401840084010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800004000000004 : Winning 30 0x29 0x800004000000004 :=
  nodePacked 21 1 false
    [(0x73567b9e7bde7bd2, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 41 60 (.force 1 61 (.force 9 13 (.fork 6 4 12))))))))),
    (0x8409840184010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xa0002000000000, .force 10 15 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800004000000010 : Winning 30 0x29 0x800004000000010 :=
  nodePacked 21 1 false
    [(0x73de7b9f7bde7bc6, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421802084018400, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800004000000200 : Winning 30 0x29 0x800004000000200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x7fff1bfff0ffdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 41 61 (.fork 26 48 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800004000000400 : Winning 30 0x29 0x800004000000400 :=
  nodePacked 21 1 false
    [(0x2000000000004046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x7fff1bfff0fbb90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0000c0000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800004000001000 : Winning 30 0x29 0x800004000001000 :=
  nodePacked 51 1 false
    [(0x5000700070006, .force 15 10 (.force 7 11 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63)))))),
    (0xf7f2ffb0fff0efd0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50)))))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1800004000800,
     True.intro⟩

public theorem win_29_800004000008000 : Winning 30 0x29 0x800004000008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x7bff0bfff8f7f90, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0400d0000500040, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800010000000002 : Winning 30 0x29 0x800010000000002 :=
  nodePacked 21 2 false
    [(0x73de7adf7bde7bd4, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 22 60 (.force 7 52 (.fork 15 11 26))))))))),
    (0x21802080010000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 63 42 (.fork 23 39 43)))))),
    (0x8400040004000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_800010000008002,
     True.intro⟩

public theorem win_29_800010000000004 : Winning 30 0x29 0x800010000000004 :=
  nodePacked 21 1 false
    [(0x73de7adf7bde3b92, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4040, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 22 60 (.force 7 52 (.fork 15 11 26))))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 25 29 (.fork 41 57 61))))))))))),
    (0x8401840084010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800010000000010 : Winning 30 0x29 0x800010000000010 :=
  nodePacked 21 1 false
    [(0x73de7adefbde7bc6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800010000000040 : Winning 30 0x29 0x800010000000040 :=
  nodePacked 21 1 false
    [(0x70000a0000d04006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x7fff0ffff0fbb90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0x8000040000000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800010000000200 : Winning 30 0x29 0x800010000000200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x7fff0ffff0ffdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 41 61 (.fork 26 48 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800010000000400 : Winning 30 0x29 0x800010000000400 :=
  nodePacked 21 1 false
    [(0x2000020000004046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.fork 51 17 27)))))))))),
    (0x7fff0ffff0fbb90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0000c0000d00000, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800010000001000 : Winning 30 0x29 0x800010000001000 :=
  nodePacked 48 1 false
    [(0xa000f000f0006, .force 15 10 (.force 7 11 (.force 37 26 (.force 21 53 (.force 22 52 (.force 23 20 (.fork 63 42 43))))))),
    (0xf7f4fef0fff0efd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800010000008000 : Winning 30 0x29 0x800010000008000 :=
  nodePacked 21 1 false
    [(0x4, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 25 29 (.fork 41 57 61))))))))))),
    (0x7ffd0ffbf0f7fd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0000c0040d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x2000220000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_800010000008002,
     True.intro⟩

public theorem win_29_801000000000002 : Winning 30 0x29 0x801000000000002 :=
  nodePacked 63 2 false
    [(0x7770777777777354, .force 15 10 (.force 31 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))),
    (0x80, .force 21 42 (.force 37 53 (.force 15 10 (.force 31 47 (.force 23 43 (.force 26 16 (.force 22 20 (.force 30 18 (.fork 60 41 45))))))))),
    (0xe800880088400, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x800, .force 21 42 (.force 37 53 (.force 15 10 (.force 31 47 (.force 23 43 (.force 27 19 (.force 39 51 (.force 38 36 (.fork 55 4 7))))))))),
    (0x80088008800000, .force 21 42 (.force 37 53 (.force 15 10 (.force 31 47 (.force 26 16 (.force 11 7 (.force 41 56 (.force 60 22 (.fork 45 30 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_801000000000004 : Winning 30 0x29 0x801000000000004 :=
  nodePacked 63 1 false
    [(0x7770777777773312, .force 15 10 (.force 31 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))),
    (0xe808880084040, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x8480, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))))),
    (0x800, .force 21 42 (.force 37 53 (.force 15 10 (.force 31 47 (.force 23 43 (.force 27 19 (.force 39 51 (.force 38 36 (.fork 55 4 7))))))))),
    (0x80080008800000, .force 21 42 (.force 15 10 (.force 31 47 (.force 26 16 (.force 11 7 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_801000000000040 : Winning 30 0x29 0x801000000000040 :=
  nodePacked 21 1 false
    [(0x3100000000000002, .force 63 42 (.force 15 10 (.force 23 43 (.force 22 20 (.force 37 53 (.fork 7 11 52)))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x46eef0fff50ff690, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x80100c0008400900, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))),
    (0x30002900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 42 63 (.force 22 62 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
