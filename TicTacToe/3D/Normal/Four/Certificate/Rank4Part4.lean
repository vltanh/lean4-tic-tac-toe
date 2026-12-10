module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1029_288200 : Winning 29 0x1029 0x288200 :=
  nodePacked 48 1 false
    [(0xe008f08060006, .force 4 8 (.force 36 24 (.force 7 6 (.force 52 20 (.force 22 37 (.fork 60 41 56)))))),
    (0xfff0ff70f7d06dd0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_600042 : Winning 29 0x1029 0x600042 :=
  nodePacked 38 2 false
    [(0xdff0fd8ff00f0b94, .force 15 10 (.force 14 13 (.force 26 50 (.force 25 51 (.force 24 27 (.fork 48 36 37)))))),
    (0x7003005006000, .force 10 15 (.force 8 4 (.force 9 11 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 28 (.force 42 59 (.fork 40 20 43))))))))),
    (0x2000000, .force 15 10 (.force 14 13 (.force 26 50 (.force 37 48 (.force 11 7 (.force 39 36 (.force 41 56 (.force 35 44 (.fork 51 19 27))))))))),
    (0x8000008000000, .force 8 4 (.force 15 10 (.force 14 13 (.force 26 50 (.force 48 37 (.force 24 36 (.force 56 40 (.fork 11 7 41))))))))]
    [10, 15, 20, 23, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_22000000860,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20820b_22000001824),
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_22200000820,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_222000000820,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_22004000820,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_100022000000820,
     True.intro⟩

public theorem win_1029_600440 : Winning 29 0x1029 0x600440 :=
  nodePacked 14 1 false
    [(0xffbfffbfff0f0990, .force 13 15 (.fork 1 2 9))]
    [1, 2, 9, 13, 15, 20, 23, 38, 54] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_44000000160,
     moveForcesPacked 15 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_6000004442),
     moveForcesPacked 15 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_6000000642),
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_44000000860,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_44000008060,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_44400000060,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_444000000060,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_44000400060,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_40044000000060,
     True.intro⟩

public theorem win_1029_600600 : Winning 29 0x1029 0x600600 :=
  nodePacked 48 1 false
    [(0xee6efeaeee0ee8c6, .force 8 4 (.force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x1190015011000010, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 36 24 (.force 34 51 (.force 32 35 (.force 40 44 (.force 20 60 (.fork 4 8 52))))))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 18 33 (.force 2 1 (.force 34 50 (.fork 17 19 51)))))))))]
    [8, 20, 23] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2001000020002001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2001000000012001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2001000100002001,
     True.intro⟩

public theorem win_1029_608200 : Winning 29 0x1029 0x608200 :=
  nodePacked 48 1 false
    [(0xee6efeaeee0e6cc6, .force 24 36 (.force 8 4 (.force 40 56 (.force 16 32 (.fork 20 28 60))))),
    (0x1190015011000110, .force 18 33 (.force 2 1 (.force 34 50 (.force 16 32 (.fork 17 19 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.fork 34 35 51))))))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 18 33 (.force 2 1 (.force 34 50 (.fork 17 19 51)))))))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_1020000012001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_1020100002001,
     True.intro⟩

public theorem win_1029_700002 : Winning 29 0x1029 0x700002 :=
  nodePacked 23 2 false
    [(0xdffffdffff0fec04, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 15 10 (.force 14 13 (.force 63 43 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60)))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_29201_40022200100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_29201_800000022200100,
     True.intro⟩

public theorem win_1029_700004 : Winning 29 0x1029 0x700004 :=
  nodePacked 23 1 false
    [(0xbffffbffff0fec02, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 15 10 (.force 14 13 (.force 63 43 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62)))))))]
    [42, 62] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_29201_4022200010,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_29201_80000022200010,
     True.intro⟩

public theorem win_1029_700400 : Winning 29 0x1029 0x700400 :=
  nodePacked 23 1 false
    [(0xffffffffff0fe006, .force 6 9 (.fork 4 7 8)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_29201_22200060,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_29201_22200440,
     True.intro⟩

public theorem win_1029_708000 : Winning 29 0x1029 0x708000 :=
  nodePacked 23 1 false
    [(0xffffffffff0f6c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 1 2 (.fork 9 6 13)),
    (0x200, .force 2 1 (.force 4 8 (.force 7 6 (.force 55 39 (.force 63 43 (.force 29 46 (.force 51 59 (.force 35 19 (.force 34 17 (.force 18 50 (.fork 33 32 48)))))))))))]
    [6] (by decide +kernel)
    ⟨moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2b201_22204028),
     True.intro⟩

public theorem win_1029_a00042 : Winning 29 0x1029 0xa00042 :=
  nodePacked 20 2 false
    [(0xcfeeeceefe4eee84, .force 4 8 (.force 36 52 (.force 40 60 (.force 48 24 (.fork 32 16 44))))),
    (0x11001101010110, .force 15 10 (.force 14 13 (.force 60 40 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44))))))),
    (0x10000000000, .force 4 8 (.force 15 10 (.force 14 13 (.force 11 7 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 30 45 (.force 46 62 (.fork 29 31 63))))))))))),
    (0x1000100000000000, .force 4 8 (.force 15 10 (.force 36 52 (.force 48 24 (.force 16 32 (.force 37 26 (.force 38 39 (.force 25 51 (.fork 13 14 49)))))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21029_4020200210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21029_80000020200210,
     True.intro⟩

public theorem win_1029_a00044 : Winning 29 0x1029 0xa00044 :=
  nodePacked 60 1 false
    [(0xeeeeeeefee4eaa82, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44))))),
    (0x111011001110110, .force 22 41 (.force 15 10 (.force 14 13 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44))))))),
    (0x4000, .force 10 15 (.force 41 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))))),
    (0x100010000000, .force 22 41 (.force 15 10 (.force 14 13 (.force 7 11 (.force 37 52 (.force 26 48 (.fork 30 18 45)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_b0000100000001,
     True.intro⟩

public theorem win_1029_a00440 : Winning 29 0x1029 0xa00440 :=
  nodePacked 60 1 false
    [(0xeeeeeeefee4ea082, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44))))),
    (0x110, .force 20 40 (.force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.fork 1 2 13))))))),
    (0x111011001110a00, .force 22 41 (.force 28 44 (.force 25 19 (.force 8 4 (.force 42 59 (.fork 2 1 62)))))),
    (0x4000, .force 2 1 (.force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52)))))),
    (0x100000000000, .force 8 4 (.force 40 20 (.force 22 41 (.force 56 24 (.force 52 48 (.force 7 37 (.force 15 11 (.force 45 30 (.force 13 14 (.force 2 1 (.force 61 29 (.fork 62 42 63))))))))))))]
    [2, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_b0000100000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_90000100040001,
     True.intro⟩

public theorem win_1029_a00600 : Winning 29 0x1029 0xa00600 :=
  nodePacked 48 1 false
    [(0xee7eeeaeee0ee8c6, .force 8 4 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0x1180115011000010, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 36 24 (.force 34 51 (.force 32 35 (.force 40 44 (.force 20 60 (.fork 4 8 52))))))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51)))))))))]
    [8, 20, 22] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2000000120002001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2000000100012001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2001000100002001,
     True.intro⟩

public theorem win_1029_a08040 : Winning 29 0x1029 0xa08040 :=
  nodePacked 60 1 false
    [(0xeeeeeeefee4e6e86, .force 20 40 (.force 4 8 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x110, .force 1 2 (.force 9 13 (.force 41 22 (.force 20 40 (.force 25 57 (.force 44 28 (.fork 38 35 51))))))),
    (0x111011001110000, .force 22 41 (.force 28 44 (.force 25 19 (.force 8 4 (.force 42 59 (.fork 2 1 62)))))),
    (0x10000000, .force 1 2 (.force 13 9 (.force 20 40 (.force 4 8 (.force 52 36 (.force 22 41 (.force 37 7 (.force 25 49 (.force 51 38 (.force 35 19 (.force 34 17 (.force 32 33 (.fork 48 16 56))))))))))))),
    (0x100000000000, .force 1 2 (.force 13 9 (.force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 22 41 (.force 25 19 (.force 37 49 (.fork 38 39 51)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_a08200 : Winning 29 0x1029 0xa08200 :=
  nodePacked 22 1 false
    [(0xefeefc0ffb0f6006, .force 4 8 (.force 7 6 (.force 52 37 (.force 20 36 (.fork 60 40 41))))),
    (0x10, .force 2 1 (.force 62 42 (.force 60 41 (.force 61 63 (.force 28 44 (.force 25 19 (.force 38 51 (.force 6 54 (.force 14 10 (.force 26 50 (.fork 30 18 46))))))))))),
    (0x1010013000100cc0, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38)))))),
    (0x100, .force 60 41 (.force 20 40 (.force 28 44 (.force 25 19 (.force 24 16 (.force 38 51 (.force 6 54 (.force 36 48 (.fork 4 7 52))))))))),
    (0x100c004000000, .force 4 8 (.force 7 6 (.force 60 41 (.force 20 40 (.fork 52 36 37))))),
    (0x20000000000, .force 4 8 (.force 6 7 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_b00002 : Winning 29 0x1029 0xb00002 :=
  nodePacked 22 2 false
    [(0xdffffdffff0fec04, .force 6 9 (.fork 4 7 8)),
    (0x2000000000000350, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x80, .force 10 15 (.force 9 6 (.fork 8 4 11)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_40000d00004,
     True.intro⟩

public theorem win_1029_b00004 : Winning 29 0x1029 0xb00004 :=
  nodePacked 22 1 false
    [(0xffffffffff0fec02, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 60 41 (.force 28 44 (.force 15 10 (.force 14 13 (.force 30 45 (.force 46 62 (.fork 29 31 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_b00400 : Winning 29 0x1029 0xb00400 :=
  nodePacked 22 1 false
    [(0x6006, .force 6 9 (.fork 4 7 8)),
    (0xffffffffff0f8990, .force 1 2 (.fork 9 6 13)),
    (0x240, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_b08000 : Winning 29 0x1029 0xb08000 :=
  nodePacked 22 1 false
    [(0xffffffffff0f6c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 1 2 (.fork 9 6 13)),
    (0x240, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_e00002 : Winning 29 0x1029 0xe00002 :=
  nodePacked 20 2 false
    [(0xdffffdffff0fec04, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 15 10 (.force 14 13 (.force 60 40 (.force 28 44 (.force 30 45 (.force 29 31 (.fork 46 62 63)))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21029_4022200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21029_80000022200010,
     True.intro⟩

public theorem win_1029_e00004 : Winning 29 0x1029 0xe00004 :=
  nodePacked 20 1 false
    [(0x204002400000e642, .force 4 8 (.force 36 52 (.force 24 48 (.force 60 40 (.fork 28 16 44))))),
    (0x9fbff9bfff0f0990, .force 9 6 (.force 13 1 (.fork 15 10 14)))]
    [42, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21029_40022200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21029_800000022200100,
     True.intro⟩

public theorem win_1029_e00400 : Winning 29 0x1029 0xe00400 :=
  nodePacked 20 1 false
    [(0x4000040000006246, .force 8 4 (.force 40 60 (.force 24 56 (.force 48 36 (.fork 16 28 32))))),
    (0xbffffbffff0f8990, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_e08000 : Winning 29 0x1029 0xe08000 :=
  nodePacked 20 1 false
    [(0x4000040000002246, .force 4 8 (.force 36 52 (.force 24 48 (.force 60 40 (.fork 28 16 44))))),
    (0xbffffbffff0f4d90, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000092 : Winning 29 0x1029 0x4000092 :=
  nodePacked 60 2 false
    [(0xede7ed97a9b3ed04, .force 44 28 (.force 9 6 (.force 41 22 (.force 38 35 (.fork 25 51 57))))),
    (0x2180268024c0240, .force 20 40 (.force 15 10 (.force 14 13 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44))))))),
    (0x100050000000, .force 20 40 (.force 10 15 (.force 22 41 (.force 21 23 (.force 42 63 (.force 2 62 (.fork 6 9 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40000c2 : Winning 29 0x1029 0x40000c2 :=
  nodePacked 60 2 false
    [(0xeefeeeeeeaeeee04, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x101011101110110, .force 15 10 (.force 30 45 (.force 14 13 (.force 46 62 (.force 29 63 (.fork 28 31 44)))))),
    (0x100010000000, .force 20 40 (.force 4 8 (.force 36 52 (.force 22 41 (.force 21 23 (.force 37 53 (.fork 38 39 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40000c4 : Winning 29 0x1029 0x40000c4 :=
  nodePacked 42 1 false
    [(0x7777fbbbd9ddaa02, .force 8 4 (.force 25 59 (.force 21 63 (.force 17 29 (.fork 51 34 38))))),
    (0x888004400000110, .force 15 10 (.force 14 13 (.force 63 21 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44))))))),
    (0x2004000, .force 10 15 (.force 8 4 (.force 9 11 (.force 1 13 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8000000020220000, .force 8 4 (.force 10 15 (.force 9 11 (.force 25 59 (.force 41 57 (.force 60 22 (.fork 40 20 43)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_2000000a22,
     True.intro⟩

public theorem win_1029_4000182 : Winning 29 0x1029 0x4000182 :=
  nodePacked 60 2 false
    [(0xceb7edb7e997e414, .force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.fork 6 9 54))))),
    (0x2148104812080a40, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 45 33 (.fork 15 10 30))))))),
    (0x20000600000, .force 40 20 (.force 15 10 (.force 30 45 (.force 14 13 (.force 46 62 (.force 29 63 (.fork 28 31 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000284 : Winning 29 0x1029 0x4000284 :=
  nodePacked 60 1 false
    [(0xeefeeeeeeaeeec42, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x101011101110010, .force 28 44 (.force 15 10 (.force 30 45 (.force 14 13 (.force 46 62 (.fork 29 31 63)))))),
    (0x100010000100, .force 40 20 (.force 41 22 (.force 42 43 (.force 21 63 (.force 37 53 (.force 45 33 (.fork 15 10 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000290 : Winning 29 0x1029 0x4000290 :=
  nodePacked 60 1 false
    [(0x20100b2000540006, .force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63)))))),
    (0xfeff0dfbb8bed40, .force 1 2 (.force 41 22 (.force 21 61 (.force 42 63 (.fork 40 20 43))))),
    (0x4000000000200000, .force 44 28 (.force 15 10 (.force 13 14 (.force 45 30 (.force 46 47 (.fork 29 61 63)))))),
    (0x8000040040000000, .force 28 44 (.force 22 41 (.force 25 19 (.force 2 1 (.force 10 15 (.force 6 14 (.fork 38 51 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000380 : Winning 29 0x1029 0x4000380 :=
  nodePacked 42 1 false
    [(0x4000020000400006, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 18 33 (.force 36 24 (.force 38 39 (.force 34 46 (.fork 51 17 25))))))))),
    (0xffff0fffb8fe050, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xb000090000300800, .force 10 15 (.force 2 1 (.force 6 14 (.force 22 62 (.force 38 54 (.force 51 25 (.fork 34 17 46)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_2000000870,
     True.intro⟩

public theorem win_1029_4000484 : Winning 29 0x1029 0x4000484 :=
  nodePacked 42 1 false
    [(0x7777fbbbd9ddaa02, .force 8 4 (.force 25 59 (.force 21 63 (.force 17 29 (.fork 51 34 38))))),
    (0x888004002000110, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x420224000, .force 6 9 (.force 8 4 (.force 25 59 (.force 38 51 (.force 22 54 (.force 28 19 (.fork 60 41 44))))))),
    (0x8000000000000000, .force 8 4 (.force 25 59 (.force 51 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_2000000a22,
     True.intro⟩

public theorem win_1029_4000812 : Winning 29 0x1029 0x4000812 :=
  nodePacked 41 2 false
    [(0xedb7edb7e9bfe584, .force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28))))),
    (0x248104812000240, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 45 33 (.fork 15 10 30))))))),
    (0x400000, .force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.force 42 43 (.force 46 34 (.fork 63 21 29))))))))),
    (0x1000000000000000, .force 9 6 (.force 15 10 (.force 25 57 (.force 51 38 (.force 17 34 (.force 21 29 (.force 37 53 (.fork 13 14 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000882 : Winning 29 0x1029 0x4000882 :=
  nodePacked 41 2 false
    [(0xedb7edb7e9bfe514, .force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28))))),
    (0x200000002000240, .force 8 4 (.force 60 22 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32)))))),
    (0x1048104810400000, .force 8 4 (.force 9 6 (.force 25 57 (.force 42 59 (.force 43 40 (.fork 63 21 23))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4008082 : Winning 29 0x1029 0x4008082 :=
  nodePacked 22 2 false
    [(0xedb6ed97f0b76d14, .force 6 9 (.force 38 54 (.force 51 25 (.force 35 19 (.fork 41 44 60))))),
    (0x24800480a080240, .force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))),
    (0x1000120001000000, .force 6 9 (.force 4 8 (.force 38 54 (.force 21 55 (.force 23 20 (.fork 63 42 43))))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_4002001014,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_8000002001014,
     True.intro⟩

public theorem win_1029_4008084 : Winning 29 0x1029 0x4008084 :=
  nodePacked 37 1 false
    [(0x7707bb1fd15d6e42, .force 4 8 (.force 21 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0x88b0448028a00110, .force 9 6 (.force 13 1 (.force 25 49 (.force 51 38 (.force 19 35 (.force 22 28 (.fork 41 57 60))))))),
    (0x48004002020000, .force 9 6 (.force 1 13 (.force 21 53 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40080c0 : Winning 29 0x1029 0x40080c0 :=
  nodePacked 48 1 false
    [(0xc000e000e0006, .force 24 36 (.force 8 4 (.force 16 32 (.force 20 28 (.fork 40 56 60))))),
    (0xfff2fff0fbf06f10, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 13 9 (.force 49 17 (.force 25 37 (.fork 51 38 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4008280 : Winning 29 0x1029 0x4008280 :=
  nodePacked 48 1 false
    [(0xeefeeeeeeaee6c46, .force 16 32 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60))))),
    (0x1100111011100110, .force 18 33 (.force 2 1 (.force 16 32 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.fork 34 35 51))))))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4008840 : Winning 29 0x1029 0x4008840 :=
  nodePacked 48 1 false
    [(0xeefeeceeeaee6686, .force 16 32 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60))))),
    (0x1000111011100110, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.fork 34 35 51))))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 25 37 (.fork 51 38 50))))))]
    [41, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_1002220000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_1002220040000000,
     True.intro⟩

public theorem win_1029_400a080 : Winning 29 0x1029 0x400a080 :=
  nodePacked 48 1 false
    [(0x8cee8cee40ce0c46, .force 4 8 (.force 36 24 (.force 32 16 (.force 40 44 (.fork 20 52 60))))),
    (0x731073103b104310, .force 1 2 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x80200000, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4020012 : Winning 29 0x1029 0x4020012 :=
  nodePacked 60 2 false
    [(0xedb5edb5a9b9ed84, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x248104852040240, .force 20 40 (.force 15 10 (.force 14 13 (.force 22 41 (.force 21 23 (.force 37 53 (.fork 7 11 52))))))),
    (0x20000400000, .force 9 6 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63)))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_8000000102022,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_8000000100222,
     True.intro⟩

public theorem win_1029_4020042 : Winning 29 0x1029 0x4020042 :=
  nodePacked 60 2 false
    [(0xeeeceeedeaecee84, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x11011011110110, .force 15 10 (.force 22 41 (.force 30 45 (.force 14 13 (.force 62 46 (.force 42 2 (.fork 63 21 61))))))),
    (0x100100000000000, .force 41 22 (.force 8 4 (.force 40 20 (.force 10 15 (.force 9 11 (.force 25 57 (.fork 42 43 59)))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_18000000002022,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_18000000000222,
     True.intro⟩

public theorem win_1029_4020044 : Winning 29 0x1029 0x4020044 :=
  nodePacked 42 1 false
    [(0x77f7bbbb59dcaa82, .force 8 4 (.force 25 59 (.force 38 51 (.force 63 21 (.fork 46 29 34))))),
    (0x800004000000110, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 36 24 (.force 40 44 (.force 41 43 (.fork 33 18 45)))))))),
    (0x2004000, .force 10 15 (.force 8 4 (.force 9 11 (.force 1 13 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))))),
    (0x80084004a0210000, .force 8 4 (.force 10 15 (.force 9 11 (.force 25 59 (.force 41 57 (.force 60 22 (.fork 40 20 43)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_2400000222,
     True.intro⟩

public theorem win_1029_4020210 : Winning 29 0x1029 0x4020210 :=
  nodePacked 60 1 false
    [(0x6, .force 41 22 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0xffff0ffbb89edc0, .force 1 2 (.force 41 22 (.force 21 61 (.force 42 63 (.fork 40 20 43))))),
    (0x20000b0000540000, .force 1 2 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x200000, .force 1 2 (.force 28 44 (.force 15 10 (.force 30 45 (.force 14 13 (.force 46 62 (.fork 29 31 63))))))),
    (0xc000040040000000, .force 28 44 (.force 22 41 (.force 25 19 (.force 2 1 (.force 10 15 (.force 6 14 (.fork 38 51 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4020300 : Winning 29 0x1029 0x4020300 :=
  nodePacked 42 1 false
    [(0x7000030000000006, .force 15 10 (.force 11 7 (.force 63 21 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xffff0fffb8de0d0, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x100800, .force 10 15 (.force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))),
    (0x8000000000200000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 22 62 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))))),
    (0x80000400000, .force 1 2 (.force 21 63 (.force 41 61 (.force 37 53 (.force 32 47 (.force 33 45 (.fork 48 16 18)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_2400000070,
     True.intro⟩

public theorem win_1029_4020440 : Winning 29 0x1029 0x4020440 :=
  nodePacked 42 1 false
    [(0x7777bbbbd9ddaa82, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x888404422004110, .force 2 1 (.force 22 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x8000000000200000, .force 2 1 (.force 8 4 (.force 25 59 (.force 22 62 (.force 19 28 (.fork 51 35 38))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_2400000222,
     True.intro⟩

public theorem win_1029_4020600 : Winning 29 0x1029 0x4020600 :=
  nodePacked 42 1 false
    [(0x7777bbbbd9dde8c6, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x888404422000010, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x8000000000200000, .force 8 4 (.force 2 1 (.force 25 59 (.force 22 62 (.force 19 28 (.fork 51 35 38))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_2400000070,
     True.intro⟩

public theorem win_1029_4040012 : Winning 29 0x1029 0x4040012 :=
  nodePacked 22 2 false
    [(0xedb7edb7f9b3ed84, .force 6 9 (.force 38 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x248104802080240, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.fork 7 11 52)))))),
    (0x1000020000000000, .force 6 9 (.force 10 15 (.force 2 14 (.force 38 54 (.force 42 62 (.force 46 34 (.fork 63 21 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4040210 : Winning 29 0x1029 0x4040210 :=
  nodePacked 22 1 false
    [(0xe000000000000006, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.fork 7 11 52)))))),
    (0xffff8fffb0bedc0, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x50000b00000, .force 2 1 (.force 10 15 (.force 6 14 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))),
    (0x1000020000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 38 54 (.force 42 62 (.force 46 34 (.fork 63 21 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4200012 : Winning 29 0x1029 0x4200012 :=
  nodePacked 38 2 false
    [(0xcdb7edb77996ed84, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x1240100000400240, .force 15 10 (.force 11 7 (.force 51 25 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35))))))),
    (0x8000800080000, .force 6 9 (.force 10 15 (.force 2 14 (.force 22 54 (.force 42 62 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 60))))))))),
    (0x2000000, .force 6 9 (.force 10 15 (.force 2 14 (.force 22 54 (.force 42 62 (.force 46 34 (.force 41 60 (.force 43 40 (.fork 63 23 29)))))))))]
    [16, 31, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_24800000802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_124000000802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_24004000802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_100024000000802,
     True.intro⟩

public theorem win_1029_4200280 : Winning 29 0x1029 0x4200280 :=
  nodePacked 60 1 false
    [(0xee7eeeae6a0eec46, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x181015111900010, .force 2 1 (.force 15 10 (.force 30 45 (.force 14 13 (.force 62 46 (.fork 22 41 42)))))),
    (0x100, .force 28 44 (.force 22 41 (.force 25 19 (.force 10 15 (.force 38 51 (.force 6 54 (.fork 2 1 14))))))),
    (0x400000, .force 20 40 (.force 28 44 (.force 15 10 (.force 30 45 (.force 14 13 (.force 46 62 (.fork 29 31 63))))))),
    (0x100000000000, .force 15 10 (.force 13 14 (.force 45 30 (.force 61 29 (.force 22 41 (.force 2 1 (.fork 62 42 63)))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_8001000020081,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_8001400000081,
     True.intro⟩

public theorem win_1029_4200440 : Winning 29 0x1029 0x4200440 :=
  nodePacked 14 1 false
    [(0xfbfffbff7bde0990, .force 1 2 (.fork 13 9 15))]
    [1, 2, 9, 13, 15, 16, 31, 42, 58] (by decide +kernel)
    ⟨moveForcesPacked 15 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_912d_42000000692)),
     moveForcesPacked 15 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_42000004442),
     moveForcesPacked 15 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_42000000642),
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_42000000860,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_42000008060,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_42100000060,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_842000000060,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_42000200060,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_20042000000060,
     True.intro⟩

public theorem win_1029_4208040 : Winning 29 0x1029 0x4208040 :=
  nodePacked 25 1 false
    [(0x6, .force 8 4 (.force 42 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28))))))))),
    (0x80040000000010, .force 1 2 (.force 9 13 (.force 41 57 (.force 22 60 (.force 19 28 (.fork 51 35 38)))))),
    (0xff30bb9979980980, .force 1 2 (.force 13 9 (.force 51 38 (.force 17 34 (.fork 49 33 37))))),
    (0x4e400600066600, .force 8 4 (.force 2 1 (.force 42 59 (.force 22 62 (.force 28 19 (.fork 60 41 44)))))),
    (0x400000, .force 8 4 (.force 1 2 (.force 9 13 (.force 41 57 (.force 42 59 (.force 40 43 (.force 38 51 (.force 44 35 (.fork 60 20 28))))))))),
    (0x4000000000, .force 1 2 (.force 9 13 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))))))]
    [16, 31, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_2481400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_12401400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_4002401400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_8000002401400,
     True.intro⟩

public theorem win_1029_4210002 : Winning 29 0x1029 0x4210002 :=
  nodePacked 31 2 false
    [(0xdffffdff7bdeec04, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 15 10 (.force 63 47 (.force 23 43 (.force 29 46 (.force 30 28 (.force 45 60 (.fork 13 14 61)))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_4084204000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_4000084204000,
     True.intro⟩

public theorem win_1029_4210004 : Winning 29 0x1029 0x4210004 :=
  nodePacked 31 1 false
    [(0xffffffff7bdeec02, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x240, .force 15 10 (.force 14 13 (.force 63 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4210040 : Winning 29 0x1029 0x4210040 :=
  nodePacked 31 1 false
    [(0x206, .force 15 10 (.force 14 13 (.force 63 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))),
    (0xffffffff7bde0990, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0x6000, .force 2 1 (.force 15 10 (.force 63 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))))]
    [10, 15] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_19408_84200060,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_19408_84200041,
     True.intro⟩

public theorem win_1029_4210400 : Winning 29 0x1029 0x4210400 :=
  nodePacked 31 1 false
    [(0x88ef88ef08cee006, .force 6 9 (.fork 4 7 8)),
    (0x7310731073100990, .force 9 6 (.fork 1 13 2))]
    [6, 9, 42, 58] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_19408_84200060,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_84200060,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_2084200020,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_20000084200020,
     True.intro⟩

public theorem win_1029_4218000 : Winning 29 0x1029 0x4218000 :=
  nodePacked 31 1 false
    [(0x8cee8ccf08ce0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7))]
    [6, 9, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_19408_84200041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_84200041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_40084200001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_8000000084200001,
     True.intro⟩

public theorem win_1029_4400012 : Winning 29 0x1029 0x4400012 :=
  nodePacked 51 2 false
    [(0x73f7737733126344, .force 15 10 (.force 19 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59)))))),
    (0x8c00888888890880, .force 6 9 (.force 17 34 (.force 25 38 (.force 21 29 (.force 37 53 (.force 13 49 (.fork 15 10 14))))))),
    (0x8400, .force 6 9 (.force 38 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 37 53 (.force 39 36 (.force 47 32 (.fork 35 19 43))))))))),
    (0x40000200000, .force 6 9 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 2 50 (.fork 10 14 15)))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_8000000180028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_8000800100028,
     True.intro⟩

public theorem win_1029_4400210 : Winning 29 0x1029 0x4400210 :=
  nodePacked 51 1 false
    [(0x5000712030006, .force 15 10 (.force 14 13 (.force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.fork 19 31 35))))))),
    (0xfff2fff0a9b0edc0, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x800080000, .force 17 34 (.force 2 1 (.force 25 38 (.force 21 29 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_18000000080028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_18000800000028,
     True.intro⟩

public theorem win_1029_4440010 : Winning 29 0x1029 0x4440010 :=
  nodePacked 30 1 false
    [(0x246, .force 15 10 (.force 14 13 (.force 60 45 (.force 28 44 (.force 29 31 (.fork 46 62 63)))))),
    (0xffbfffbfbbbbcd80, .force 9 6 (.fork 1 2 13)),
    (0x40004000002000, .force 6 9 (.force 2 1 (.fork 10 14 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4440100 : Winning 29 0x1029 0x4440100 :=
  nodePacked 30 1 false
    [(0x40004000002006, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0xffbfffbfbbbbcc90, .force 9 6 (.fork 1 2 13)),
    (0x240, .force 15 10 (.force 11 7 (.force 14 13 (.force 46 62 (.force 45 60 (.force 63 29 (.fork 47 31 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4800012 : Winning 29 0x1029 0x4800012 :=
  nodePacked 60 2 false
    [(0xccb7edb7e917e584, .force 28 44 (.force 22 41 (.force 6 9 (.force 38 54 (.fork 25 19 51))))),
    (0x240, .force 41 22 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x2100000000280800, .force 9 6 (.force 41 22 (.force 20 40 (.force 25 57 (.force 44 28 (.fork 38 35 51)))))),
    (0x248024802400000, .force 9 6 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 10 15 (.force 8 11 (.force 42 59 (.fork 40 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4800042 : Winning 29 0x1029 0x4800042 :=
  nodePacked 60 2 false
    [(0xeeeeeeefea6eee84, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x101010000100110, .force 15 10 (.force 11 7 (.force 22 41 (.force 30 45 (.force 14 13 (.force 62 46 (.force 42 2 (.fork 63 21 61)))))))),
    (0x10101011010000, .force 41 22 (.force 8 4 (.force 10 15 (.force 9 11 (.force 25 57 (.force 42 59 (.fork 40 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4800210 : Winning 29 0x1029 0x4800210 :=
  nodePacked 60 1 false
    [(0xe000090040340002, .force 28 44 (.force 15 10 (.force 13 14 (.force 22 41 (.force 25 19 (.force 37 49 (.fork 7 11 52))))))),
    (0x20000400004, .force 20 40 (.force 28 44 (.force 15 10 (.force 30 45 (.force 14 13 (.force 46 62 (.fork 29 31 63))))))),
    (0xffff0ffbb0bedc0, .force 1 2 (.force 41 22 (.force 21 61 (.force 42 63 (.fork 40 20 43))))),
    (0x40000000000, .force 28 44 (.force 22 41 (.force 25 19 (.force 2 1 (.force 10 15 (.force 6 14 (.fork 38 51 54)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
