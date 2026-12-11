module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20900c_d00202 : Winning 28 0x20900c 0xd00202 :=
  nodePacked 5 0 false
    [(0x6441, .force 37 53 (.force 48 26 (.force 18 33 (.force 36 24 (.force 38 39 (.force 50 34 (.fork 51 25 49))))))),
    (0xffffffffff0f0990, .force 14 13 (.fork 10 0 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_d00402 : Winning 28 0x20900c 0xd00402 :=
  nodePacked 38 0 false
    [(0xff7fffbfff0f6001, .force 7 11 (.force 4 55 (.fork 6 5 9))),
    (0x80000000000bf0, .force 13 14 (.force 25 51 (.force 37 49 (.force 48 26 (.fork 36 24 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_6000000023 : Winning 28 0x20900c 0x6000000023 :=
  nodePacked 39 4 false
    [(0x7773771b73550750, .force 13 14 (.force 27 51 (.force 7 11 (.force 23 55 (.force 31 19 (.fork 63 43 47)))))),
    (0x884000404024880, .force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 42 62 (.fork 41 40 60))))))),
    (0x880000002000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 19 31 (.force 22 20 (.force 25 28 (.fork 41 57 60)))))))),
    (0x8008000088080000, .force 7 11 (.force 14 13 (.force 9 6 (.force 23 55 (.force 22 20 (.force 62 42 (.force 60 41 (.fork 30 45 46))))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008019_22000021300,
     True.intro⟩

public theorem win_20900c_6000000032 : Winning 28 0x20900c 0x6000000032 :=
  nodePacked 39 0 false
    [(0x7f73771f73570701, .force 13 14 (.force 7 11 (.force 23 55 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))),
    (0x80000000040, .force 7 11 (.force 23 55 (.force 27 51 (.force 19 31 (.force 22 20 (.force 28 25 (.fork 60 41 44))))))),
    (0x80000000000880, .force 6 9 (.force 13 14 (.force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 41 60 (.fork 42 40 62))))))))),
    (0xc80008c086000, .force 9 6 (.force 7 11 (.force 23 55 (.force 22 20 (.force 42 62 (.fork 63 0 43)))))),
    (0x800000, .force 11 7 (.force 6 9 (.force 13 14 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 29 46 (.force 42 0 (.force 41 40 (.fork 22 60 62))))))))))),
    (0x8000000000000000, .force 7 11 (.force 23 55 (.force 22 20 (.force 51 27 (.force 19 35 (.force 28 25 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_6000000062 : Winning 28 0x20900c 0x6000000062 :=
  nodePacked 22 0 false
    [(0x80000c0000900201, .force 13 14 (.force 60 41 (.force 45 30 (.force 29 61 (.force 25 17 (.fork 28 19 44)))))),
    (0x4000000000000010, .force 7 11 (.force 23 20 (.force 39 55 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))),
    (0x3ffff30fff0f4d00, .force 23 20 (.force 42 62 (.fork 63 0 43)))]
    [7, 13, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_6000000074,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_6000004064,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_e000000064,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_7000000064,
     True.intro⟩

public theorem win_20900c_60000000a2 : Winning 28 0x20900c 0x60000000a2 :=
  nodePacked 22 0 false
    [(0x80000c0000900201, .force 13 14 (.force 60 41 (.force 45 30 (.force 29 61 (.force 25 17 (.fork 28 19 44)))))),
    (0x4000000000000010, .force 6 9 (.force 13 14 (.force 60 41 (.force 44 28 (.force 45 30 (.force 46 47 (.fork 29 61 63))))))),
    (0x3ffff30fff0f4d00, .force 23 20 (.force 42 62 (.fork 63 0 43)))]
    [6, 13, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_6000000074,
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60920c_60000020e2),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_e000000054,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_7000000054,
     True.intro⟩

public theorem win_20900c_6000000122 : Winning 28 0x20900c 0x6000000122 :=
  nodePacked 39 0 false
    [(0x7f77771f77574051, .force 7 11 (.force 23 55 (.force 27 51 (.force 63 43 (.fork 31 19 47))))),
    (0x80000000000e80, .force 13 14 (.force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 41 60 (.fork 42 40 62)))))))),
    (0x880000002000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 19 31 (.force 22 20 (.force 25 28 (.fork 41 57 60)))))))),
    (0x8008000088080000, .force 7 11 (.force 14 13 (.force 9 6 (.force 23 55 (.force 22 20 (.force 62 42 (.force 60 41 (.fork 30 45 46)))))))),
    (0x800000, .force 11 7 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 0 (.force 22 62 (.fork 41 40 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_6000000422 : Winning 28 0x20900c 0x6000000422 :=
  nodePacked 39 0 false
    [(0x7f77771f77574051, .force 7 11 (.force 23 55 (.force 27 51 (.force 63 43 (.fork 31 19 47))))),
    (0x80000000000b80, .force 13 14 (.force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 41 60 (.fork 42 40 62)))))))),
    (0x880000002000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 19 31 (.force 22 20 (.force 25 28 (.fork 41 57 60)))))))),
    (0x8008000088080000, .force 7 11 (.force 14 13 (.force 9 6 (.force 23 55 (.force 22 20 (.force 62 42 (.force 60 41 (.fork 30 45 46)))))))),
    (0x800000, .force 11 7 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 0 (.force 22 62 (.fork 41 40 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_6000000822 : Winning 28 0x20900c 0x6000000822 :=
  nodePacked 63 0 false
    [(0x4040080000d002d1, .force 13 14 (.force 31 47 (.force 29 46 (.force 30 28 (.fork 45 60 61))))),
    (0x3fbff30fff0f6500, .force 9 6 (.force 42 0 (.force 22 62 (.fork 23 20 43)))),
    (0x40000000000, .force 46 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_88080000c0100000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_80880000c0100000,
     True.intro⟩

public theorem win_20900c_6000004022 : Winning 28 0x20900c 0x6000004022 :=
  nodePacked 26 0 false
    [(0x441000000400dd1, .force 31 16 (.force 63 47 (.force 23 43 (.force 27 19 (.force 25 24 (.fork 29 17 46)))))),
    (0x7bbe7b0e7b9e2000, .force 9 6 (.force 31 16 (.force 63 47 (.force 42 0 (.force 10 58 (.fork 11 7 8)))))),
    (0x800180010000, .force 11 7 (.force 41 56 (.force 22 60 (.force 30 18 (.force 42 62 (.force 10 58 (.fork 9 6 8))))))),
    (0x8000040000000000, .force 11 7 (.force 31 16 (.force 41 56 (.force 22 60 (.force 23 20 (.force 19 27 (.force 30 18 (.fork 28 25 29))))))))]
    [9, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408019_22000000780,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408019_222000000380,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408019_22200000380,
     True.intro⟩

public theorem win_20900c_6000010022 : Winning 28 0x20900c 0x6000010022 :=
  nodePacked 39 0 false
    [(0x7773771f73500751, .force 13 14 (.force 27 51 (.force 7 11 (.force 23 55 (.force 31 19 (.fork 63 43 47)))))),
    (0x80000000000880, .force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 42 62 (.fork 41 40 60))))))),
    (0x804000004066000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))),
    (0x8008000088080000, .force 7 11 (.force 14 13 (.force 9 6 (.force 23 55 (.force 22 20 (.force 62 42 (.force 60 41 (.fork 30 45 46)))))))),
    (0x800000, .force 11 7 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 0 (.force 22 62 (.fork 41 40 60)))))))),
    (0x880000000000, .force 7 11 (.force 23 55 (.force 27 51 (.force 19 31 (.force 22 20 (.force 28 25 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_6000040022 : Winning 28 0x20900c 0x6000040022 :=
  nodePacked 39 0 false
    [(0x7773771f73500751, .force 13 14 (.force 7 11 (.force 23 55 (.force 27 51 (.force 31 19 (.fork 63 43 47)))))),
    (0x884000004004880, .force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 42 62 (.fork 41 40 60))))))),
    (0x880000002000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 19 31 (.force 22 20 (.force 25 28 (.fork 41 57 60)))))))),
    (0x80080000880b0000, .force 7 11 (.force 14 13 (.force 9 6 (.force 23 55 (.force 22 20 (.force 62 42 (.force 60 41 (.fork 30 45 46)))))))),
    (0x800000, .force 11 7 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 0 (.force 22 62 (.fork 41 40 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_6000080022 : Winning 28 0x20900c 0x6000080022 :=
  nodePacked 63 0 false
    [(0x4000040000100001, .force 11 7 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))),
    (0x3ffbf30ffb070fd0, .force 13 14 (.force 23 43 (.force 22 20 (.fork 42 0 62)))),
    (0x4000004006000, .force 9 6 (.force 23 43 (.force 22 20 (.fork 42 0 62)))),
    (0x80000c00000, .force 31 47 (.force 26 16 (.force 42 0 (.force 10 58 (.fork 14 6 13)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_88080000c0000040,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_80880000c0000040,
     True.intro⟩

public theorem win_20900c_6000100022 : Winning 28 0x20900c 0x6000100022 :=
  nodePacked 22 0 false
    [(0xffb89070b8f0fd1, .force 13 14 (.force 60 41 (.force 45 30 (.force 61 29 (.fork 62 42 63))))),
    (0x4000040800002000, .force 9 6 (.force 41 60 (.force 25 57 (.force 29 17 (.force 28 19 (.force 31 30 (.fork 63 46 47))))))),
    (0x720040004000, .force 7 11 (.force 42 62 (.force 63 0 (.force 23 43 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))),
    (0xa0040000b4000000, .force 9 6 (.force 14 13 (.force 62 42 (.force 60 41 (.fork 30 45 46))))),
    (0x1000000000000000, .force 7 11 (.force 9 6 (.force 14 13 (.force 62 42 (.force 46 30 (.force 63 29 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_e000800044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_7000800044,
     True.intro⟩

public theorem win_20900c_6000800022 : Winning 28 0x20900c 0x6000800022 :=
  nodePacked 22 0 false
    [(0xffb89070b1f0fd1, .force 13 14 (.force 60 41 (.force 45 30 (.force 61 29 (.fork 62 42 63))))),
    (0x47008f4006000, .force 9 6 (.force 7 11 (.force 42 62 (.force 0 63 (.force 8 4 (.force 25 59 (.fork 41 57 60))))))),
    (0x3000020000000000, .force 7 11 (.force 42 62 (.force 63 0 (.force 31 47 (.force 26 16 (.force 10 58 (.fork 6 9 14))))))),
    (0x8000040000000000, .force 7 11 (.force 13 14 (.force 60 41 (.force 45 30 (.force 29 61 (.force 25 17 (.fork 28 19 44))))))),
    (0x4000000000000000, .force 7 11 (.force 13 14 (.force 60 41 (.force 44 28 (.force 45 30 (.force 46 47 (.fork 29 61 63)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_e000100044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_7000100044,
     True.intro⟩

public theorem win_20900c_6001000022 : Winning 28 0x20900c 0x6001000022 :=
  nodePacked 39 0 false
    [(0x7773771f72570751, .force 13 14 (.force 27 51 (.force 7 11 (.force 23 55 (.force 31 19 (.fork 63 43 47)))))),
    (0x80000000000880, .force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 42 62 (.fork 41 40 60))))))),
    (0x804000004006000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))),
    (0x8008000088080000, .force 7 11 (.force 14 13 (.force 9 6 (.force 23 55 (.force 22 20 (.force 62 42 (.force 60 41 (.fork 30 45 46)))))))),
    (0x800000, .force 11 7 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 0 (.force 22 62 (.fork 41 40 60)))))))),
    (0x880000000000, .force 7 11 (.force 23 55 (.force 27 51 (.force 19 31 (.force 22 20 (.force 28 25 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_6004000022 : Winning 28 0x20900c 0x6004000022 :=
  nodePacked 39 0 false
    [(0x4100020000500001, .force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.fork 7 11 55))))),
    (0x3e7bf11ffb0f0550, .force 7 11 (.force 23 55 (.force 22 20 (.force 42 62 (.fork 63 0 43))))),
    (0x80000000000880, .force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 42 62 (.fork 41 40 60))))))),
    (0x40000002000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))),
    (0x800000, .force 11 7 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 0 (.force 22 62 (.fork 41 40 60)))))))),
    (0x8000080000000000, .force 7 11 (.force 14 13 (.force 9 6 (.force 23 55 (.force 22 20 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 27 31 51))))))))),
    (0x4000000000000, .force 14 13 (.force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 31 19 (.fork 63 43 47)))))))]
    [9, 14] (by decide +kernel)
    ⟨moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008819_22000400780),
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008019_22000400380,
     True.intro⟩

public theorem win_20900c_6008000022 : Winning 28 0x20900c 0x6008000022 :=
  nodePacked 63 0 false
    [(0x4040080000d002d1, .force 13 14 (.force 31 47 (.force 29 46 (.force 30 28 (.fork 45 60 61))))),
    (0x3fbff30ff70f6d00, .force 9 6 (.force 42 0 (.force 22 62 (.fork 23 20 43)))),
    (0x40000000000, .force 46 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_88080000c0000010,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_80880000c0000010,
     True.intro⟩

public theorem win_20900c_6010000022 : Winning 28 0x20900c 0x6010000022 :=
  nodePacked 39 0 false
    [(0x7f77771f67574551, .force 7 11 (.force 23 55 (.force 27 51 (.force 63 43 (.fork 31 19 47))))),
    (0x80000000000a80, .force 13 14 (.force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 41 60 (.fork 42 40 62)))))))),
    (0x2000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))),
    (0x8008000088080000, .force 7 11 (.force 14 13 (.force 9 6 (.force 23 55 (.force 22 20 (.force 62 42 (.force 60 41 (.fork 30 45 46)))))))),
    (0x800000, .force 11 7 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 0 (.force 22 62 (.fork 41 40 60)))))))),
    (0x80000000000, .force 7 11 (.force 23 55 (.force 27 51 (.force 31 19 (.force 22 20 (.force 42 62 (.fork 63 0 47))))))),
    (0x800000000000, .force 7 11 (.force 23 55 (.force 27 51 (.force 31 19 (.force 22 20 (.force 42 62 (.fork 63 0 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_6020000022 : Winning 28 0x20900c 0x6020000022 :=
  nodePacked 39 0 false
    [(0x7773771f53570751, .force 13 14 (.force 27 51 (.force 7 11 (.force 23 55 (.force 31 19 (.fork 63 43 47)))))),
    (0x80000000000880, .force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 42 62 (.fork 41 40 60))))))),
    (0x804000004006000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))),
    (0x8008000088080000, .force 7 11 (.force 14 13 (.force 9 6 (.force 23 55 (.force 22 20 (.force 62 42 (.force 60 41 (.fork 30 45 46)))))))),
    (0x800000, .force 11 7 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 0 (.force 22 62 (.fork 41 40 60)))))))),
    (0x880000000000, .force 7 11 (.force 23 55 (.force 27 51 (.force 19 31 (.force 22 20 (.force 28 25 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_6040000022 : Winning 28 0x20900c 0x6040000022 :=
  nodePacked 39 0 false
    [(0x7f77771f37574551, .force 7 11 (.force 23 55 (.force 27 51 (.force 63 43 (.fork 31 19 47))))),
    (0x80000000000a80, .force 13 14 (.force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 41 60 (.fork 42 40 62)))))))),
    (0x2000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))),
    (0x8800088080000, .force 7 11 (.force 23 55 (.force 22 20 (.force 42 62 (.fork 63 0 43))))),
    (0x800000, .force 11 7 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 0 (.force 22 62 (.fork 41 40 60)))))))),
    (0x80000000000, .force 7 11 (.force 23 55 (.force 27 51 (.force 19 31 (.force 22 20 (.force 28 25 (.fork 60 41 44))))))),
    (0x8000000000000000, .force 7 11 (.force 23 55 (.force 22 20 (.force 51 27 (.force 19 35 (.force 28 25 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_6080000022 : Winning 28 0x20900c 0x6080000022 :=
  nodePacked 22 0 false
    [(0x80000c0000900201, .force 13 14 (.force 60 41 (.force 45 30 (.force 29 61 (.force 25 17 (.fork 28 19 44)))))),
    (0x3ffff30f7f0f4dd0, .force 23 20 (.force 42 62 (.fork 63 0 43))),
    (0x4000000000002000, .force 9 6 (.force 7 11 (.force 23 20 (.force 39 55 (.force 43 63 (.force 35 47 (.fork 51 19 27)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_e010000044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_7010000044,
     True.intro⟩

public theorem win_20900c_6400000022 : Winning 28 0x20900c 0x6400000022 :=
  nodePacked 42 0 false
    [(0xd1, .force 22 62 (.force 23 20 (.force 43 63 (.fork 41 40 60)))),
    (0x3ffff30bff0f6d00, .force 9 6 (.force 22 62 (.force 23 20 (.fork 63 0 43)))),
    (0x200, .force 13 14 (.force 63 0 (.force 23 43 (.fork 22 20 62)))),
    (0x4000080000d00000, .force 63 0 (.force 31 47 (.force 26 16 (.force 10 58 (.fork 14 6 13))))),
    (0x8000000000000000, .force 22 62 (.force 20 23 (.force 60 41 (.force 0 40 (.force 8 4 (.force 25 59 (.fork 28 19 44)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004001089_44c000000c00,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004001089_4c400000c00,
     True.intro⟩

public theorem win_20900c_6800000022 : Winning 28 0x20900c 0x6800000022 :=
  nodePacked 41 0 false
    [(0xc0000d0000900001, .force 13 14 (.force 9 6 (.force 25 57 (.force 29 17 (.force 45 61 (.fork 60 22 30)))))),
    (0xffbf007fb0f0fd0, .force 13 14 (.force 22 60 (.force 23 20 (.force 43 63 (.fork 42 40 62))))),
    (0x3004000004006000, .force 9 6 (.force 7 11 (.force 25 57 (.force 29 17 (.force 63 46 (.force 43 23 (.fork 42 0 40)))))))]
    [22, 36, 39] (by decide +kernel)
    ⟨moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000401a19_200022801e0)),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000401809_222800a0,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000401809_22a00a0,
     True.intro⟩

public theorem win_20900c_7000000022 : Winning 28 0x20900c 0x7000000022 :=
  nodePacked 39 0 false
    [(0x7f77770f77574551, .force 7 11 (.force 23 55 (.force 27 51 (.force 63 43 (.fork 31 19 47))))),
    (0x80000000000a80, .force 13 14 (.force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 41 60 (.fork 42 40 62)))))))),
    (0x880000002000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 19 31 (.force 22 20 (.force 25 28 (.fork 41 57 60)))))))),
    (0x8008000088080000, .force 7 11 (.force 14 13 (.force 9 6 (.force 23 55 (.force 22 20 (.force 62 42 (.force 60 41 (.fork 30 45 46)))))))),
    (0x800000, .force 11 7 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 0 (.force 22 62 (.fork 41 40 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_e000000022 : Winning 28 0x20900c 0xe000000022 :=
  nodePacked 36 0 false
    []
    [0, 4, 6, 7, 8, 9, 10, 11, 13, 14, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222000000031,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222000000032,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222000000230,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222000002030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222000000034,
     moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209188_222000000870),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222000000430,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222000004030,
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209148_2220000002b0),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222000000830,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222000010030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222000100030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222001000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222010000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222000020030,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20020b388_222002004870))),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222020000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222000040030,
     moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209188_222000400830),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222004000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222040000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222000080030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222000800030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222008000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222080000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222100000030,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209388_223000000870)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_232000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_322000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222400000030,
     moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209188_226000000830),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_262000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_622000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_222800000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_22a000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_2a2000000030,
     moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209188_a22000000830),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_1222000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_10222000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_100222000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_1000222000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_2222000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_20222000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_200222000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_2000222000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_4222000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_40222000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_400222000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_4000222000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_8222000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_80222000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_800222000000030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209108_8000222000000030,
     True.intro⟩

public theorem win_20900c_10000d00001 : Winning 28 0x20900c 0x10000d00001 :=
  nodePacked 60 1 false
    [(0xeffffeffff0f09b2, .force 14 13 (.fork 6 9 10)),
    (0x6640, .force 28 44 (.force 30 45 (.force 29 31 (.force 25 17 (.force 46 63 (.force 38 51 (.force 34 42 (.force 18 50 (.force 48 33 (.force 36 24 (.fork 37 26 39)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_16000000022 : Winning 28 0x20900c 0x16000000022 :=
  nodePacked 39 0 false
    [(0x77777617f7574551, .force 51 27 (.force 7 11 (.force 23 55 (.force 35 19 (.fork 43 47 63))))),
    (0x80000000000880, .force 13 14 (.force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 60 41 (.force 45 30 (.force 29 61 (.force 17 25 (.force 34 0 (.force 32 33 (.force 50 18 (.force 62 42 (.fork 54 57 58))))))))))))))),
    (0x808800808080200, .force 13 14 (.force 7 11 (.force 23 55 (.force 22 20 (.force 42 62 (.fork 63 0 43)))))),
    (0x80000002000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 19 31 (.force 22 20 (.force 25 28 (.fork 41 57 60)))))))),
    (0x800000, .force 11 7 (.force 6 9 (.force 13 14 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 29 46 (.force 42 0 (.force 61 45 (.fork 62 22 60))))))))))),
    (0x8000000000000000, .force 7 11 (.force 23 55 (.force 22 20 (.force 51 27 (.force 19 35 (.force 28 25 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_46000000022 : Winning 28 0x20900c 0x46000000022 :=
  nodePacked 47 0 false
    [(0x2fff09030fdf0dd1, .force 63 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x5000320070000200, .force 13 14 (.force 11 7 (.force 63 31 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0x800006000, .force 9 6 (.force 63 31 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46)))))))]
    [31, 34, 36, 39, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001089_46000010c00,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001089_4e000000c00,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001089_446000000c00,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001089_46400000c00,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001089_47000000c00,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001089_1046000000c00,
     True.intro⟩

public theorem win_20900c_86000000022 : Winning 28 0x20900c 0x86000000022 :=
  nodePacked 22 0 false
    [(0xffb80070b9f0fd1, .force 13 14 (.force 60 41 (.force 45 30 (.force 61 29 (.fork 62 42 63))))),
    (0xc000040080002000, .force 9 6 (.force 7 11 (.force 23 20 (.force 39 55 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 27 35)))))))),
    (0x3004730874004000, .force 7 11 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.force 42 62 (.fork 63 0 47)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_1e000000044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_17000000044,
     True.intro⟩

public theorem win_20900c_106000000022 : Winning 28 0x20900c 0x106000000022 :=
  nodePacked 41 0 false
    [(0xc0000d0000900001, .force 7 11 (.force 13 14 (.force 9 6 (.force 25 57 (.force 29 17 (.force 45 61 (.fork 60 22 30))))))),
    (0x2ffbe00ffb0f0fd0, .force 13 14 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 42 0 62))))),
    (0x1004000004006000, .force 9 6 (.force 7 11 (.force 25 57 (.force 29 17 (.force 63 46 (.force 43 23 (.fork 42 0 40)))))))]
    [22, 36, 39] (by decide +kernel)
    ⟨moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040180b_200122000a4),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000401809_322000a0,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000401809_122200a0,
     True.intro⟩

public theorem win_20900c_206000000022 : Winning 28 0x20900c 0x206000000022 :=
  nodePacked 41 0 false
    [(0x1, .force 9 6 (.force 7 11 (.force 25 57 (.force 29 17 (.force 22 60 (.force 63 46 (.fork 23 20 43))))))),
    (0x2fffd00fff0f4dd0, .force 22 60 (.force 42 62 (.force 63 0 (.fork 43 23 40)))),
    (0x4000040000000200, .force 13 14 (.force 22 60 (.force 23 20 (.force 63 43 (.force 11 7 (.force 26 56 (.fork 31 16 47))))))),
    (0x90000902000, .force 9 6 (.force 7 11 (.force 25 57 (.force 29 17 (.force 22 60 (.force 42 62 (.fork 63 0 46))))))),
    (0x1000000000000000, .force 7 11 (.force 9 6 (.force 25 57 (.force 29 17 (.force 63 46 (.force 43 23 (.fork 42 0 40))))))),
    (0x8000000000000000, .force 11 7 (.force 22 60 (.force 23 20 (.force 26 56 (.force 30 18 (.force 62 42 (.fork 14 13 46)))))))]
    [22, 36, 39] (by decide +kernel)
    ⟨moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040180b_200023000a4),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000401809_223000a0,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000401809_23200a0,
     True.intro⟩

public theorem win_20900c_406000000022 : Winning 28 0x20900c 0x406000000022 :=
  nodePacked 42 0 false
    [(0x8000000000000001, .force 7 11 (.force 9 6 (.force 22 62 (.force 23 20 (.force 39 55 (.force 51 27 (.force 19 35 (.force 25 28 (.fork 41 57 60))))))))),
    (0x400000000002d0, .force 13 14 (.force 63 0 (.force 23 43 (.fork 22 20 62)))),
    (0x3fbfb30fff0f6d00, .force 9 6 (.force 63 0 (.force 23 43 (.fork 22 20 62)))),
    (0x4000080000d00000, .force 63 0 (.force 31 47 (.force 26 16 (.force 10 58 (.fork 14 6 13)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004001089_445000000c00,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004001089_45400000c00,
     True.intro⟩

public theorem win_20900c_1006000000022 : Winning 28 0x20900c 0x1006000000022 :=
  nodePacked 39 0 false
    [(0x7770771f73570751, .force 13 14 (.force 7 11 (.force 23 55 (.force 27 51 (.force 31 19 (.fork 63 43 47)))))),
    (0x886000004004880, .force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 42 62 (.fork 41 40 60))))))),
    (0x880000002000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 19 31 (.force 22 20 (.force 25 28 (.fork 41 57 60)))))))),
    (0x8008000088080000, .force 7 11 (.force 14 13 (.force 9 6 (.force 23 55 (.force 22 20 (.force 62 42 (.force 60 41 (.fork 30 45 46)))))))),
    (0x800000, .force 11 7 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 0 (.force 22 62 (.fork 41 40 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_4006000000022 : Winning 28 0x20900c 0x4006000000022 :=
  nodePacked 26 0 false
    [(0xffb1b0a0bde0fd1, .force 13 14 (.force 31 16 (.force 63 47 (.force 29 46 (.force 45 61 (.fork 30 28 60)))))),
    (0x3000600470006000, .force 9 6 (.force 31 16 (.force 63 47 (.force 42 0 (.force 10 58 (.fork 11 7 8)))))),
    (0xc000840180010000, .force 11 7 (.force 41 56 (.force 22 60 (.force 18 30 (.force 20 23 (.force 48 33 (.force 36 24 (.force 9 6 (.force 4 52 (.fork 8 0 10))))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408019_10222000000300,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408019_10022200000300,
     True.intro⟩

public theorem win_20900c_8006000000022 : Winning 28 0x20900c 0x8006000000022 :=
  nodePacked 63 0 false
    [(0x4040080000d002d1, .force 13 14 (.force 31 47 (.force 29 46 (.force 30 28 (.fork 45 60 61))))),
    (0x3fb7f30fff0f6d00, .force 9 6 (.force 23 43 (.force 22 20 (.fork 42 0 62)))),
    (0x40000000000, .force 46 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_88080040c0000000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_80880040c0000000,
     True.intro⟩

public theorem win_20900c_10006000000022 : Winning 28 0x20900c 0x10006000000022 :=
  nodePacked 22 0 false
    [(0x80000c0000900201, .force 13 14 (.force 60 41 (.force 45 30 (.force 29 61 (.force 25 17 (.fork 28 19 44)))))),
    (0x3feff30fff0f4dd0, .force 42 62 (.force 63 0 (.fork 23 20 43))),
    (0x4000000000002000, .force 9 6 (.force 7 11 (.force 23 20 (.force 39 55 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_8000e000000044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_80007000000044,
     True.intro⟩

public theorem win_20900c_20006000000022 : Winning 28 0x20900c 0x20006000000022 :=
  nodePacked 39 0 false
    [(0x7f57731677574551, .force 51 27 (.force 35 19 (.force 43 47 (.force 7 11 (.fork 23 55 63))))),
    (0x80000000000a80, .force 13 14 (.force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 41 60 (.fork 42 40 62)))))))),
    (0x8c0900002000, .force 9 6 (.force 7 11 (.force 27 51 (.force 23 55 (.force 19 31 (.force 22 20 (.force 41 60 (.fork 25 28 57)))))))),
    (0x8008000088080000, .force 7 11 (.force 14 13 (.force 9 6 (.force 23 55 (.force 22 20 (.force 62 42 (.force 60 41 (.fork 30 45 46)))))))),
    (0x800000, .force 11 7 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 0 (.force 22 62 (.fork 41 40 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_40006000000022 : Winning 28 0x20900c 0x40006000000022 :=
  nodePacked 22 0 false
    [(0x80000c0000900201, .force 13 14 (.force 60 41 (.force 45 30 (.force 29 61 (.force 25 17 (.fork 28 19 44)))))),
    (0x3fbff30fff0f4dd0, .force 23 20 (.force 63 43 (.fork 42 0 62))),
    (0x4000000000002000, .force 9 6 (.force 23 20 (.force 43 63 (.force 7 11 (.force 39 55 (.force 51 27 (.fork 35 19 47)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_2000e000000044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_20007000000044,
     True.intro⟩

public theorem win_20900c_80004000000211 : Winning 28 0x20900c 0x80004000000211 :=
  nodePacked 63 1 false
    [(0xf6fb0abff0f6de2, .force 23 43 (.force 22 20 (.force 62 42 (.fork 60 41 61)))),
    (0x7010451400500000, .force 11 7 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))),
    (0xa0000800000, .force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_80004000002011 : Winning 28 0x20900c 0x80004000002011 :=
  nodePacked 22 1 false
    [(0xf6fb0abff0f4fe2, .force 23 20 (.force 63 43 (.force 62 42 (.fork 60 41 61)))),
    (0xc0104d1400900000, .force 60 41 (.force 30 45 (.force 26 18 (.force 31 16 (.fork 28 29 44))))),
    (0x3000020000000000, .force 7 11 (.force 6 9 (.force 10 14 (.force 42 62 (.force 26 58 (.fork 37 48 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_80004000004011 : Winning 28 0x20900c 0x80004000004011 :=
  nodePacked 26 1 false
    [(0xee0edd8ebb8a2762, .force 7 11 (.force 37 48 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0x1170223040400880, .force 31 16 (.force 63 47 (.force 23 43 (.force 27 19 (.force 25 24 (.fork 29 17 46)))))),
    (0x1000100150000, .force 11 7 (.force 41 56 (.force 61 1 (.force 60 22 (.force 45 30 (.force 29 13 (.fork 63 46 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_80006000000022 : Winning 28 0x20900c 0x80006000000022 :=
  nodePacked 63 0 false
    [(0x4040080000d002d1, .force 13 14 (.force 31 47 (.force 29 46 (.force 30 28 (.fork 45 60 61))))),
    (0x3f3ff30fff0f6d00, .force 9 6 (.force 23 43 (.force 22 20 (.fork 42 0 62)))),
    (0x40000000000, .force 46 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_88080080c0000000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_80880080c0000000,
     True.intro⟩

public theorem win_20900c_100006000000022 : Winning 28 0x20900c 0x100006000000022 :=
  nodePacked 39 0 false
    [(0x4000020004500001, .force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.fork 7 11 55))))),
    (0x3e7ff11ffb0f4550, .force 7 11 (.force 23 55 (.force 22 20 (.force 42 62 (.fork 63 0 43))))),
    (0x80000000000a80, .force 13 14 (.force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 42 62 (.fork 41 40 60)))))))),
    (0x80000002000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 19 31 (.force 22 20 (.force 25 28 (.fork 41 57 60)))))))),
    (0x800000, .force 11 7 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 0 (.force 22 62 (.fork 41 40 60)))))))),
    (0x8000040000000000, .force 7 11 (.force 23 55 (.force 22 20 (.force 51 27 (.force 19 35 (.force 28 25 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_200006000000022 : Winning 28 0x20900c 0x200006000000022 :=
  nodePacked 39 0 false
    [(0x7d777717f7574551, .force 7 11 (.force 23 55 (.force 43 63 (.force 51 27 (.fork 35 19 47))))),
    (0x80000000000a80, .force 13 14 (.force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 41 60 (.fork 42 40 62)))))))),
    (0x800002000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))),
    (0x8008000008080000, .force 7 11 (.force 14 13 (.force 9 6 (.force 23 55 (.force 22 20 (.force 62 42 (.force 60 41 (.fork 30 45 46)))))))),
    (0x800000, .force 11 7 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 0 (.force 22 62 (.fork 41 40 60)))))))),
    (0x880000000000, .force 7 11 (.force 23 55 (.force 27 51 (.force 19 31 (.force 22 20 (.force 28 25 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_400006000000022 : Winning 28 0x20900c 0x400006000000022 :=
  nodePacked 39 0 false
    [(0x7b77771f77574551, .force 7 11 (.force 23 55 (.force 27 51 (.force 63 43 (.fork 31 19 47))))),
    (0x80000000000a80, .force 13 14 (.force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 41 60 (.fork 42 40 62)))))))),
    (0x880000002000, .force 9 6 (.force 7 11 (.force 23 55 (.force 27 51 (.force 19 31 (.force 22 20 (.force 25 28 (.fork 41 57 60)))))))),
    (0x8008000088080000, .force 7 11 (.force 14 13 (.force 9 6 (.force 23 55 (.force 22 20 (.force 62 42 (.force 60 41 (.fork 30 45 46)))))))),
    (0x800000, .force 11 7 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 0 (.force 22 62 (.fork 41 40 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_800006000000022 : Winning 28 0x20900c 0x800006000000022 :=
  nodePacked 63 0 false
    [(0x4040080000d002d1, .force 13 14 (.force 31 47 (.force 29 46 (.force 30 28 (.fork 45 60 61))))),
    (0x37bff30fff0f6d00, .force 9 6 (.force 42 0 (.force 22 62 (.fork 23 20 43)))),
    (0x40000000000, .force 46 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_88080010c0000000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_80880010c0000000,
     True.intro⟩

public theorem win_20900c_1000000000d00001 : Winning 28 0x20900c 0x1000000000d00001 :=
  nodePacked 40 1 false
    [(0xeffffeffff0f09b2, .force 14 13 (.fork 6 9 10)),
    (0x400, .force 13 14 (.force 9 6 (.force 1 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))),
    (0x6000, .force 9 6 (.force 11 7 (.force 8 10 (.force 56 24 (.force 41 26 (.force 42 43 (.fork 25 57 59)))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200409801_1000044040408,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200409801_1000044040028,
     True.intro⟩

public theorem win_20900c_1000006000000022 : Winning 28 0x20900c 0x1000006000000022 :=
  nodePacked 63 0 false
    [(0x4004050004504001, .force 23 43 (.force 7 11 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x2ffbf20ffb0f0fd0, .force 13 14 (.force 23 43 (.force 22 20 (.fork 42 0 62)))),
    (0x80000802000, .force 9 6 (.force 46 29 (.force 31 47 (.force 26 16 (.force 42 0 (.force 10 58 (.fork 11 7 8)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_88080200c0000000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_80880200c0000000,
     True.intro⟩

public theorem win_20900c_2000006000000022 : Winning 28 0x20900c 0x2000006000000022 :=
  nodePacked 63 0 false
    [(0x4004040004504001, .force 23 43 (.force 7 11 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x1ffbf30ffb0f0fd0, .force 13 14 (.force 23 43 (.force 22 20 (.fork 42 0 62)))),
    (0x80000802000, .force 9 6 (.force 7 11 (.force 29 46 (.force 25 17 (.force 41 57 (.force 22 60 (.fork 42 0 62)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_88082000c0000000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002648000_80882000c0000000,
     True.intro⟩

public theorem win_20900c_2000020000400022 : Winning 28 0x20900c 0x2000020000400022 :=
  nodePacked 38 0 false
    [(0x80000000000fd1, .force 13 14 (.force 25 51 (.force 37 49 (.force 36 39 (.fork 48 24 26))))),
    (0xdf7ffdbfff9f6000, .force 9 6 (.force 4 55 (.force 8 0 (.fork 11 7 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_2000020000400042 : Winning 28 0x20900c 0x2000020000400042 :=
  nodePacked 38 0 false
    [(0xde77fd3ff11f6721, .force 7 11 (.force 55 4 (.force 39 23 (.fork 51 25 27)))),
    (0x88000002000010, .force 14 13 (.force 7 11 (.force 26 50 (.force 31 16 (.force 63 47 (.force 42 0 (.fork 46 29 34))))))),
    (0x10000800c800880, .force 4 55 (.force 0 8 (.force 63 42 (.force 25 51 (.fork 29 17 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_2000020000400202 : Winning 28 0x20900c 0x2000020000400202 :=
  nodePacked 25 0 false
    [(0x8980000000000df1, .force 13 14 (.force 37 49 (.force 38 51 (.force 36 39 (.fork 48 24 26))))),
    (0x5677fdbff99f4000, .force 7 11 (.force 38 51 (.force 4 55 (.force 5 6 (.fork 0 8 10))))),
    (0x8004004000000, .force 13 14 (.force 11 7 (.force 29 17 (.force 63 46 (.force 43 23 (.force 59 27 (.fork 42 0 8)))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609108_800040020000d0,
     True.intro⟩

public theorem win_20900c_2000020000400402 : Winning 28 0x20900c 0x2000020000400402 :=
  nodePacked 38 0 false
    [(0xde7ffdbffb9f6001, .force 7 11 (.force 4 55 (.fork 6 5 9))),
    (0x180000004000bf0, .force 25 51 (.force 29 17 (.force 63 46 (.force 47 31 (.force 43 23 (.force 39 35 (.force 37 36 (.fork 42 0 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_4000006000000022 : Winning 28 0x20900c 0x4000006000000022 :=
  nodePacked 22 0 false
    [(0xffb090c0b9f0fd1, .force 13 14 (.force 60 41 (.force 44 28 (.force 45 30 (.force 46 47 (.fork 29 61 63)))))),
    (0x3004760374006000, .force 9 6 (.force 7 11 (.force 23 20 (.force 39 55 (.force 27 51 (.force 63 43 (.fork 31 19 47))))))),
    (0x8000800080000000, .force 7 11 (.force 23 20 (.force 39 55 (.force 51 27 (.force 19 35 (.force 28 25 (.fork 60 41 44)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_200000e000000044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_2000007000000044,
     True.intro⟩

public theorem win_20900c_8000006000000022 : Winning 28 0x20900c 0x8000006000000022 :=
  nodePacked 22 0 false
    [(0x2ffd0000bd9f0d01, .force 9 6 (.force 14 13 (.force 62 42 (.force 60 41 (.fork 30 45 46))))),
    (0x8d05000002d0, .force 13 14 (.force 23 20 (.force 60 41 (.force 45 30 (.force 29 61 (.force 25 17 (.fork 28 19 44))))))),
    (0x300a00002000, .force 9 6 (.force 7 11 (.force 23 20 (.force 39 55 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 27 31 51)))))))),
    (0x4002400042004000, .force 60 41 (.force 20 23 (.force 0 40 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44))))))),
    (0x1000000000000000, .force 7 11 (.force 9 6 (.force 23 20 (.force 39 55 (.force 51 27 (.force 19 35 (.force 25 28 (.force 17 29 (.force 0 34 (.force 8 4 (.fork 42 59 62)))))))))))]
    [36, 39, 41] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_100000e000000044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_1000007000000044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609003_1000046000000044,
     True.intro⟩

public theorem win_20900c_8000040000400041 : Winning 28 0x20900c 0x8000040000400041 :=
  nodePacked 38 1 false
    [(0x7f77fb3ff51f6722, .force 7 11 (.force 55 4 (.force 39 23 (.fork 51 25 27)))),
    (0x80008008800890, .force 14 13 (.force 50 26 (.force 18 34 (.force 48 33 (.fork 51 25 49))))),
    (0x8000002000000, .force 14 13 (.force 7 11 (.force 26 50 (.force 55 4 (.force 39 23 (.fork 37 36 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_8000040000400201 : Winning 28 0x20900c 0x8000040000400201 :=
  nodePacked 26 1 false
    [(0x880000000000df2, .force 37 48 (.force 13 14 (.force 25 49 (.force 27 24 (.fork 51 38 39))))),
    (0xc004000006000, .force 16 31 (.force 48 37 (.force 18 33 (.force 17 19 (.force 25 29 (.fork 24 27 36)))))),
    (0x7773fbbffb9f0000, .force 7 11 (.force 14 13 (.force 38 50 (.force 4 55 (.fork 6 5 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_402020041 : Winning 28 0x209028 0x402020041 :=
  nodePacked 51 1 false
    [(0x77777773f0556716, .force 7 11 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47))))),
    (0x888088880d880880, .force 13 14 (.force 1 9 (.force 53 37 (.force 61 41 (.force 57 49 (.force 45 29 (.fork 60 30 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_422020001 : Winning 28 0x209028 0x422020001 :=
  nodePacked 51 1 false
    [(0x6242, .force 37 53 (.force 39 27 (.force 36 38 (.fork 48 24 26)))),
    (0xfff7fffbdddd0d94, .force 13 14 (.fork 9 1 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_8000022020001 : Winning 28 0x209028 0x8000022020001 :=
  nodePacked 34 1 false
    [(0xfff7fffbdddd6506, .force 7 11 (.fork 6 4 9)),
    (0xad0, .force 37 53 (.force 48 26 (.force 33 18 (.force 32 35 (.force 42 47 (.force 38 46 (.fork 36 24 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_8000000100010041 : Winning 28 0x209028 0x8000000100010041 :=
  nodePacked 48 1 false
    [(0x7fdeffdefbde6f96, .fork 37 26 53),
    (0x20002004000000, .force 24 36 (.force 13 14 (.force 1 9 (.force 61 41 (.force 29 45 (.force 33 18 (.fork 17 25 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_8000000400020041 : Winning 28 0x209028 0x8000000400020041 :=
  nodePacked 51 1 false
    [(0x7f77ff3bf55d6706, .force 7 11 (.force 38 25 (.force 55 4 (.fork 39 23 27)))),
    (0x8000c00a800890, .force 37 53 (.force 13 14 (.force 1 9 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_8000002000080201 : Winning 28 0x209028 0x8000002000080201 :=
  nodePacked 60 1 false
    [(0x60006000e0006002, .force 7 11 (.force 4 6 (.force 38 55 (.force 44 28 (.fork 41 22 35))))),
    (0xfff9ddf0f970dd4, .force 45 30 (.force 13 14 (.force 61 29 (.fork 41 1 22)))),
    (0x20010400000, .force 7 11 (.force 4 6 (.force 38 55 (.force 45 30 (.force 13 14 (.force 29 61 (.fork 25 17 51)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
