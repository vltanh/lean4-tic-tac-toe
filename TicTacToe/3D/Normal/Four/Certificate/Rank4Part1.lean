module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2d_40000002082 : Winning 29 0x2d 0x40000002082 :=
  nodePacked 48 4 false
    [(0xfff0fbf8fff0df50, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0x10000, .force 18 33 (.force 50 34 (.force 15 10 (.force 26 37 (.force 22 30 (.force 38 14 (.force 6 54 (.force 12 9 (.fork 51 25 49))))))))),
    (0xe0006000e0000, .force 16 32 (.force 10 15 (.force 6 14 (.force 12 9 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x100000000, .force 18 33 (.force 34 50 (.force 17 51 (.force 10 15 (.force 6 14 (.force 12 9 (.force 8 4 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 19 28)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2d_40000400082 : Winning 29 0x2d 0x40000400082 :=
  nodePacked 48 4 false
    [(0xffe0fbd8ffb0ff50, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0xe0006000e0000, .force 16 32 (.force 10 15 (.force 6 14 (.force 12 9 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))))),
    (0x100000000, .force 18 33 (.force 34 50 (.force 17 51 (.force 10 15 (.force 6 14 (.force 12 9 (.force 8 4 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 19 28)))))))))))]
    [16, 37, 52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100d_40000480012,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100d_40002480002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100d_40010480002,
     True.intro⟩

public theorem win_2d_20000000000442 : Winning 29 0x2d 0x20000000000442 :=
  nodePacked 22 4 false
    [(0x2fdff0ffff1ffb90, .force 42 62 (.force 41 60 (.force 63 21 (.fork 43 23 40)))),
    (0x80000000000, .force 60 41 (.force 20 40 (.force 42 62 (.fork 21 23 63))))]
    [21, 23, 40, 41, 42, 60, 62, 63] (by decide +kernel)
    ⟨moveForcesPacked 41 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2004008288_201020000000860),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20004b_40000000100224,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20004b_40080000000224,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20004b_40040000000224,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20004b_40020000000224,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20004b_8040000000000224,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20004b_2040000000000224,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20004b_1040000000000224,
     True.intro⟩

public theorem win_2d_20004000000042 : Winning 29 0x2d 0x20004000000042 :=
  nodePacked 22 4 false
    [(0xfdff0bfff1fff90, .force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))),
    (0xe0000d0000a00000, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x1000020000000000, .force 42 62 (.force 15 10 (.force 7 11 (.force 37 52 (.force 47 32 (.fork 63 21 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2d_30000000000042 : Winning 29 0x2d 0x30000000000042 :=
  nodePacked 22 4 false
    [(0xf0ff0ffff1fff90, .force 42 62 (.force 63 21 (.force 43 23 (.fork 41 40 60)))),
    (0xe0000d0000a00000, .force 15 10 (.force 11 7 (.force 41 60 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x20000000000, .force 10 15 (.force 42 62 (.force 26 58 (.force 18 30 (.force 21 63 (.force 48 33 (.fork 16 31 32))))))),
    (0x1000000000000000, .force 42 62 (.force 15 10 (.force 11 7 (.force 63 21 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20004b_e0000000000024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20004b_d0000000000024,
     True.intro⟩

public theorem win_2d_60000000000042 : Winning 29 0x2d 0x60000000000042 :=
  nodePacked 22 4 false
    [(0xf0ff0ffff0fff90, .force 60 41 (.force 20 40 (.force 21 23 (.fork 42 62 63)))),
    (0xe0000d0000b00000, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x20000000000, .force 15 10 (.force 7 11 (.force 42 62 (.force 21 63 (.force 23 20 (.force 37 52 (.force 55 39 (.force 32 47 (.fork 48 16 26))))))))),
    (0x1000000000000000, .force 42 62 (.force 15 10 (.force 63 21 (.force 47 31 (.force 37 32 (.fork 7 11 52))))))]
    [52, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20004b_e0000000000024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20004b_70000000000024,
     True.intro⟩

public theorem win_2d_80000002000202 : Winning 29 0x2d 0x80000002000202 :=
  nodePacked 41 4 false
    [(0xf7ff0fffd1ffdd0, .force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23)))),
    (0xe0000d0000a00000, .force 60 22 (.force 15 10 (.force 45 30 (.force 37 33 (.force 26 48 (.fork 11 7 56)))))),
    (0x400000, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 21 53 (.force 31 16 (.fork 63 42 47))))))),
    (0x1000000000000000, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2d_a0000000000042 : Winning 29 0x2d 0xa0000000000042 :=
  nodePacked 22 4 false
    [(0xf0ff8ffff0fff90, .force 60 41 (.force 20 40 (.force 42 62 (.fork 21 23 63)))),
    (0xe000050000300000, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x1000000000800000, .force 42 62 (.force 15 10 (.force 63 21 (.force 47 31 (.force 37 32 (.fork 7 11 52)))))),
    (0x20000000000, .force 10 15 (.force 42 62 (.force 26 58 (.force 18 30 (.force 48 33 (.force 16 32 (.fork 21 31 63)))))))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20004b_d0000000000024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20004b_70000000000024,
     True.intro⟩

public theorem win_2d_8000000400001002 : Winning 29 0x2d 0x8000000400001002 :=
  nodePacked 22 4 false
    [(0xfee3bdadbbe6050, .force 42 62 (.force 15 10 (.force 7 11 (.force 37 52 (.force 32 47 (.fork 48 16 26)))))),
    (0x10000000000b80, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 15 10 (.force 30 45 (.fork 26 18 48))))))),
    (0x8400, .force 42 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.fork 32 16 47)))))))),
    (0x6000840104010000, .force 15 10 (.force 7 11 (.force 4 6 (.force 52 37 (.force 20 36 (.fork 60 40 41)))))),
    (0x1002000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 54 38 (.force 60 41 (.force 20 40 (.force 51 57 (.force 39 27 (.fork 23 21 55))))))))),
    (0x1000000000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 37 52 (.force 48 26 (.force 32 16 (.fork 42 47 62)))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20004b_1000000240008004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20004b_1000200200008004,
     True.intro⟩

public theorem win_39_2000200042 : Winning 29 0x39 0x2000200042 :=
  nodePacked 41 2 false
    [(0x800000cc04, .force 12 8 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))),
    (0x1050105100500080, .force 10 15 (.force 8 12 (.force 11 9 (.force 26 56 (.force 42 58 (.force 43 40 (.fork 59 25 27))))))),
    (0xeeaeec0efb8f3300, .force 15 10 (.force 60 22 (.force 20 40 (.force 52 36 (.force 11 7 (.fork 56 26 48)))))),
    (0x101010004000000, .force 15 10 (.force 12 8 (.force 14 13 (.force 60 22 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_2000200082 : Winning 29 0x39 0x2000200082 :=
  nodePacked 41 2 false
    [(0xedb7fd97ed97ec04, .force 22 60 (.force 12 8 (.force 9 6 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))),
    (0x48004812080040, .force 10 15 (.force 8 12 (.force 11 9 (.force 26 56 (.force 42 58 (.force 40 43 (.fork 60 20 22))))))),
    (0x1200000000000000, .force 10 15 (.force 8 12 (.force 11 9 (.force 26 56 (.force 42 58 (.force 59 25 (.fork 43 27 40)))))))]
    [8, 9, 12, 22] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200a09_20002000182,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208a49_200020011a2)),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200a09_20002008102,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200a09_60002000102,
     True.intro⟩

public theorem win_39_4000200082 : Winning 29 0x39 0x4000200082 :=
  nodePacked 41 2 false
    [(0xeeaeec8e6a8eee04, .force 12 8 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))),
    (0x1051103191510040, .force 10 15 (.force 8 12 (.force 11 9 (.force 26 56 (.force 42 58 (.force 43 40 (.fork 59 25 27))))))),
    (0x1100, .force 15 10 (.force 60 22 (.force 20 40 (.force 45 30 (.force 37 33 (.force 52 36 (.fork 48 26 56))))))),
    (0x100010004000000, .force 15 10 (.force 12 8 (.force 14 13 (.force 60 22 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_22000200002 : Winning 29 0x39 0x22000200002 :=
  nodePacked 61 2 false
    [(0xdfffddddffdfec04, .force 12 8 (.fork 6 7 9)),
    (0x80, .force 12 8 (.force 15 10 (.force 13 14 (.force 45 29 (.force 60 30 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))))))),
    (0x1300, .force 7 6 (.fork 15 10 11))]
    [6, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400044_1000000044009,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400044_1000000050009,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400044_1000100040009,
     True.intro⟩

public theorem win_39_24000200002 : Winning 29 0x39 0x24000200002 :=
  nodePacked 61 2 false
    [(0xdfffedb7ffdf7304, .force 15 10 (.fork 7 6 11)),
    (0x80, .force 12 8 (.force 15 10 (.force 13 14 (.force 45 29 (.force 60 30 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))))))),
    (0x8c00, .force 6 7 (.fork 12 8 9))]
    [6, 35, 44] (by decide +kernel)
    ⟨moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_204e80000_8001000080140008),
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400044_1000001041008,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400044_1001000041008,
     True.intro⟩

public theorem win_39_40000200042 : Winning 29 0x39 0x40000200042 :=
  nodePacked 41 2 false
    [(0x1011000000400004, .force 12 8 (.force 15 10 (.force 14 13 (.force 11 7 (.force 26 56 (.force 38 50 (.force 35 44 (.fork 51 19 25)))))))),
    (0x50000224004cc80, .force 12 8 (.force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))),
    (0xeaeef9ddbb9b3300, .force 15 10 (.force 11 7 (.force 26 56 (.force 22 60 (.force 18 30 (.fork 48 33 37)))))),
    (0x4000000, .force 12 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_40000200082 : Winning 29 0x39 0x40000200082 :=
  nodePacked 41 2 false
    [(0xe5b7e9b7ed9fec04, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28)))))),
    (0xa48004812001340, .force 15 10 (.force 60 22 (.force 45 30 (.force 37 33 (.force 20 40 (.force 52 36 (.fork 48 26 56))))))),
    (0x100000400000, .force 15 10 (.force 12 8 (.force 9 6 (.force 14 13 (.force 25 57 (.force 38 51 (.force 26 50 (.force 24 27 (.fork 48 36 37))))))))),
    (0x1000000000000000, .force 15 10 (.force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 13 14 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_60000000042 : Winning 29 0x39 0x60000000042 :=
  nodePacked 21 2 false
    [(0x4000000000408c04, .force 12 8 (.force 37 53 (.force 38 55 (.force 36 39 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60)))))))),
    (0x7000a000100080, .force 12 8 (.force 15 10 (.force 14 13 (.force 38 55 (.force 25 51 (.force 26 50 (.force 16 31 (.force 24 27 (.fork 48 32 36))))))))),
    (0xbf0ff00fff0f7300, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 22 (.fork 15 10 11)))))),
    (0x80000000800000, .force 12 8 (.force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 29 46 (.force 25 17 (.fork 13 14 49))))))))),
    (0x1000000000, .force 12 8 (.force 15 10 (.force 14 13 (.force 38 55 (.force 25 51 (.force 26 50 (.force 16 31 (.force 24 27 (.fork 48 32 37))))))))),
    (0x4000000000, .force 8 12 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45)))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200039_70000000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200039_e0000000042,
     True.intro⟩

public theorem win_39_60000000082 : Winning 29 0x39 0x60000000082 :=
  nodePacked 21 2 false
    [(0xf37af01e795e0044, .force 12 8 (.force 15 10 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37))))))),
    (0x800000002801b00, .force 37 53 (.force 38 55 (.force 39 36 (.force 15 10 (.force 51 27 (.force 17 34 (.force 19 35 (.force 16 18 (.fork 26 31 48))))))))),
    (0x400, .force 12 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.force 39 36 (.force 63 46 (.force 43 23 (.force 47 35 (.force 15 31 (.fork 13 14 49))))))))))),
    (0x40500218401e000, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 23 20 (.force 25 51 (.force 29 17 (.fork 63 43 46)))))))),
    (0x4000000000, .force 12 8 (.force 15 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.force 26 48 (.force 27 24 (.fork 51 34 39))))))))),
    (0x80008000000000, .force 12 8 (.force 15 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.force 26 48 (.force 27 24 (.fork 51 34 38)))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200039_70000000082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200039_e0000000082,
     True.intro⟩

public theorem win_39_60000200002 : Winning 29 0x39 0x60000200002 :=
  nodePacked 61 2 false
    [(0xdffff0ffffdfec04, .force 6 7 (.fork 12 8 9)),
    (0x1300, .force 7 6 (.fork 15 10 11))]
    [6, 7, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400044_1001000000044008,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400044_1001000000040408,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400044_1011000000040008,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400044_1101000000040008,
     True.intro⟩

public theorem win_39_70000000002 : Winning 29 0x39 0x70000000002 :=
  nodePacked 43 2 false
    [(0xdffff0ffffdfec04, .force 6 7 (.fork 12 8 9)),
    (0xc0, .force 12 8 (.force 63 23 (.force 15 10 (.force 14 13 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62)))))))),
    (0x1300, .force 7 6 (.fork 15 10 11))]
    [21, 61] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_25041_4022200010,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_25041_80000022200010,
     True.intro⟩

public theorem win_39_c0000000042 : Winning 29 0x39 0xc0000000042 :=
  nodePacked 41 2 false
    [(0x1011000000400004, .force 12 8 (.force 15 10 (.force 14 13 (.force 11 7 (.force 26 56 (.force 38 50 (.force 35 44 (.fork 51 19 25)))))))),
    (0x50000224404cc80, .force 12 8 (.force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))),
    (0xeaeef1ddbbbb3300, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_c0000000082 : Winning 29 0x39 0xc0000000082 :=
  nodePacked 41 2 false
    [(0xe5b7f1b7edb7ec04, .force 22 60 (.force 12 8 (.force 9 6 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))),
    (0xa48004812081340, .force 15 10 (.force 60 22 (.force 45 30 (.force 37 33 (.force 20 40 (.force 52 36 (.fork 48 26 56))))))),
    (0x400000, .force 15 10 (.force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 21 55 (.force 37 53 (.fork 13 14 49)))))))),
    (0x1000000000000000, .force 15 10 (.force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 13 14 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_d0000000002 : Winning 29 0x39 0xd0000000002 :=
  nodePacked 41 2 false
    [(0xfffff0ffffff7304, .force 7 6 (.fork 15 10 11)),
    (0x8cc0, .force 12 8 (.force 60 22 (.force 44 28 (.force 38 35 (.force 21 55 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 36 24 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_e0000000002 : Winning 29 0x39 0xe0000000002 :=
  nodePacked 40 2 false
    [(0xdffff0ffffdf7304, .force 7 6 (.fork 15 10 11)),
    (0x8cc0, .force 12 8 (.force 20 60 (.force 36 52 (.force 48 24 (.fork 32 16 44)))))]
    [21, 61] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_21405_40022200100,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_21405_800000022200100,
     True.intro⟩

public theorem win_39_80000000200042 : Winning 29 0x39 0x80000000200042 :=
  nodePacked 41 2 false
    [(0x10000824484cc04, .force 60 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x1001002000400080, .force 10 15 (.force 8 12 (.force 11 9 (.force 26 56 (.force 42 58 (.force 43 40 (.fork 59 25 27))))))),
    (0xee7efd5dbb1b3300, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_80000000200082 : Winning 29 0x39 0x80000000200082 :=
  nodePacked 41 2 false
    [(0xed77fd37ed17ec04, .force 12 8 (.force 9 6 (.force 25 57 (.force 22 60 (.force 51 38 (.fork 19 28 35)))))),
    (0x208004812081340, .force 15 10 (.force 60 22 (.force 45 30 (.force 37 33 (.force 20 40 (.force 52 36 (.fork 48 26 56))))))),
    (0x1000000000400000, .force 10 15 (.force 8 12 (.force 11 9 (.force 26 56 (.force 42 58 (.force 43 40 (.fork 59 25 27)))))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200a09_100030000000102,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200a09_100020001000102,
     True.intro⟩

public theorem win_39_80020000200002 : Winning 29 0x39 0x80020000200002 :=
  nodePacked 61 2 false
    [(0xdf7ffdffffdfec04, .force 12 8 (.fork 6 7 9)),
    (0x80, .force 12 8 (.force 15 10 (.force 13 14 (.force 45 29 (.force 60 30 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))))))),
    (0x1300, .force 7 6 (.fork 15 10 11))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400044_1000000044208,
     True.intro⟩

public theorem win_39_2000002000200002 : Winning 29 0x39 0x2000002000200002 :=
  nodePacked 41 2 false
    [(0xdffffddfffdf7304, .force 7 6 (.fork 15 10 11)),
    (0xc0, .force 10 15 (.force 8 12 (.force 11 9 (.force 26 56 (.force 42 58 (.force 43 40 (.fork 59 25 27))))))),
    (0x8c00, .force 12 8 (.fork 6 7 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_2000004000200002 : Winning 29 0x39 0x2000004000200002 :=
  nodePacked 41 2 false
    [(0xdffffdbfffdfec04, .force 6 7 (.fork 12 8 9)),
    (0xc0, .force 10 15 (.force 8 12 (.force 11 9 (.force 56 26 (.force 40 24 (.fork 60 20 22)))))),
    (0x1300, .force 15 10 (.fork 7 6 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_2000040000000042 : Winning 29 0x39 0x2000040000000042 :=
  nodePacked 21 2 false
    [(0xd35adb9fd9df0084, .force 12 8 (.force 15 10 (.force 14 13 (.force 38 55 (.force 26 50 (.fork 37 48 53)))))),
    (0x884004022003300, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x40020000400cc00, .force 12 8 (.force 37 53 (.force 38 55 (.force 36 39 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60)))))))),
    (0x21002000000000, .force 12 8 (.force 15 10 (.force 11 7 (.force 14 13 (.force 38 55 (.force 26 50 (.force 41 56 (.force 35 44 (.fork 51 19 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_2000040000000082 : Winning 29 0x39 0x2000040000000082 :=
  nodePacked 21 2 false
    [(0x5158db9fd9df0044, .force 15 10 (.force 12 8 (.force 14 13 (.force 37 53 (.force 26 48 (.fork 38 50 55)))))),
    (0x880004002001300, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45))))))))),
    (0x40520202400ec00, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x8222000000000000, .force 12 8 (.force 15 10 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_2000040000200002 : Winning 29 0x39 0x2000040000200002 :=
  nodePacked 41 2 false
    [(0xdffff9ffffdf7304, .force 7 6 (.fork 15 10 11)),
    (0x8cc0, .force 12 8 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_2000060000000002 : Winning 29 0x39 0x2000060000000002 :=
  nodePacked 21 2 false
    [(0xdffff0ffffdfec04, .force 6 7 (.fork 12 8 9)),
    (0x13c0, .force 15 10 (.force 37 53 (.force 38 55 (.force 39 36 (.force 51 27 (.force 17 34 (.force 19 35 (.force 16 18 (.fork 26 31 48)))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200039_2000070000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200039_20000e0000000002,
     True.intro⟩

public theorem win_39_2080000000200002 : Winning 29 0x39 0x2080000000200002 :=
  nodePacked 41 2 false
    [(0xdf7ffdffffdf7304, .force 7 6 (.fork 15 10 11)),
    (0x8cc0, .force 12 8 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_59_2001802 : Winning 29 0x59 0x2001802 :=
  nodePacked 38 2 false
    [(0x7f0ff3bffd0fe7a4, .force 22 54 (.force 21 55 (.force 23 20 (.fork 63 42 43)))),
    (0x70000000500000, .force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.force 21 55 (.fork 42 58 63)))))),
    (0x200000, .force 7 5 (.force 22 54 (.force 37 52 (.force 36 39 (.force 41 60 (.force 44 35 (.force 32 40 (.force 33 45 (.fork 48 16 18))))))))),
    (0x80800c0000800000, .force 7 5 (.force 22 54 (.force 52 37 (.force 20 36 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_200114 : Winning 29 0x69 0x200114 :=
  nodePacked 38 1 false
    [(0xedb7edb7ed97ec82, .force 22 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 9 25))))),
    (0x100812081200, .force 15 10 (.force 11 7 (.force 22 54 (.force 41 60 (.force 26 56 (.force 48 37 (.fork 18 30 33))))))),
    (0x1040020000400000, .force 12 9 (.force 25 51 (.force 15 10 (.force 11 7 (.force 14 13 (.force 26 50 (.force 24 27 (.fork 48 36 37)))))))),
    (0x208000000000000, .force 12 9 (.force 15 10 (.force 11 7 (.force 14 13 (.force 22 54 (.force 26 50 (.fork 41 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_200184 : Winning 29 0x69 0x200184 :=
  nodePacked 22 1 false
    [(0x3000100010000002, .force 12 9 (.force 38 54 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 26 30 (.force 14 50 (.fork 15 10 13))))))))),
    (0xcfb7edbfed97e010, .force 12 9 (.force 38 54 (.force 25 51 (.force 60 41 (.fork 28 19 44))))),
    (0x600, .force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.force 32 33 (.force 42 46 (.force 43 40 (.fork 47 37 39))))))))),
    (0x4000080800, .force 9 12 (.force 15 10 (.force 13 1 (.force 41 60 (.force 25 57 (.force 37 49 (.force 33 45 (.fork 48 18 26)))))))),
    (0x1000, .force 15 10 (.force 54 38 (.force 60 41 (.force 20 40 (.force 30 45 (.force 18 26 (.force 51 57 (.force 17 34 (.fork 19 16 35))))))))),
    (0x2000000, .force 9 12 (.force 15 10 (.force 60 41 (.force 30 45 (.force 18 26 (.force 54 38 (.force 51 57 (.force 17 34 (.fork 19 16 35))))))))),
    (0x20000000000, .force 12 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 26 27 (.force 14 50 (.fork 15 10 13)))))))))),
    (0x48000000000000, .force 12 9 (.force 60 41 (.force 20 40 (.force 28 44 (.force 25 19 (.force 24 16 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_200414 : Winning 29 0x69 0x200414 :=
  nodePacked 51 1 false
    [(0xed37edb7dd95e082, .force 35 19 (.force 12 9 (.force 38 25 (.force 22 54 (.fork 41 44 60))))),
    (0x1240120022400900, .force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.force 1 49 (.fork 9 12 13))))))]
    [9, 12, 17, 19, 35, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_61009_600480002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_61009_8000200480002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_61009_200480042,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_61009_200480012,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_61009_200480102,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_61009_202480002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_61009_210480002,
     True.intro⟩

public theorem win_69_200484 : Winning 29 0x69 0x200484 :=
  nodePacked 22 1 false
    [(0xefb7edb7dd95e012, .force 12 9 (.force 38 54 (.force 41 60 (.force 51 25 (.fork 35 19 44))))),
    (0xb00, .force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.force 32 33 (.force 42 46 (.force 43 40 (.fork 47 37 39))))))))),
    (0x480048200a0000, .force 12 9 (.force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56))))))),
    (0x2000000, .force 12 9 (.force 54 38 (.force 60 41 (.force 57 51 (.force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56))))))))),
    (0x20000000000, .force 12 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52))))))))),
    (0x1000100000000000, .force 12 9 (.force 38 54 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 26 30 (.force 50 14 (.fork 48 33 49)))))))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200069_408212,
     True.intro⟩

public theorem win_69_200504 : Winning 29 0x69 0x200504 :=
  nodePacked 22 1 false
    [(0xedb7edb7ed97e092, .force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 9 25))))),
    (0x4000000800, .force 9 12 (.force 13 1 (.force 41 60 (.force 25 57 (.force 37 49 (.fork 7 4 52)))))),
    (0x248100812081000, .force 7 4 (.force 37 52 (.force 41 60 (.force 33 45 (.force 48 18 (.fork 15 11 26)))))),
    (0x20000000000, .force 7 4 (.force 11 15 (.force 12 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 37 52 (.force 60 44 (.force 20 40 (.force 24 16 (.fork 36 39 48)))))))))))]
    [9, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200069_400e02,
     moveForcesPacked 12 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208069_8000000000400e02),
     True.intro⟩

public theorem win_69_200604 : Winning 29 0x69 0x200604 :=
  nodePacked 22 1 false
    [(0xedb7edb7ed97e002, .force 4 7 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 8 25)))))),
    (0x90, .force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.force 42 46 (.force 43 40 (.force 47 39 (.fork 32 33 37))))))))),
    (0x248100812081000, .force 7 4 (.force 37 52 (.force 41 60 (.force 33 45 (.force 48 18 (.fork 15 11 26)))))),
    (0x4000000000, .force 4 7 (.force 8 12 (.force 60 41 (.force 40 20 (.force 56 24 (.force 48 52 (.force 18 33 (.force 16 32 (.force 19 17 (.force 26 30 (.force 25 28 (.force 37 15 (.force 59 42 (.force 57 58 (.fork 51 35 54)))))))))))))))]
    [8, 11, 41, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200069_400e02,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200069_400702,
     moveForcesPacked 4 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2008e9_40000408612)),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200069_8000000000400602,
     True.intro⟩

public theorem win_69_200904 : Winning 29 0x69 0x200904 :=
  nodePacked 60 1 false
    [(0x214802c00a480002, .force 4 7 (.force 12 9 (.force 10 15 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))))),
    (0xceb7ed3fe1976090, .force 22 41 (.force 38 54 (.force 10 15 (.force 12 9 (.force 25 51 (.fork 28 19 44)))))),
    (0x200, .force 10 15 (.force 4 7 (.force 20 40 (.force 52 36 (.force 22 41 (.force 54 38 (.force 53 55 (.force 57 51 (.force 61 49 (.force 63 62 (.fork 48 56 58))))))))))),
    (0x8400, .force 9 12 (.force 7 4 (.force 22 41 (.force 52 37 (.force 54 38 (.force 55 53 (.force 51 57 (.force 63 59 (.fork 23 39 43))))))))),
    (0x1000, .force 20 40 (.force 7 4 (.force 22 41 (.force 52 37 (.force 54 38 (.force 55 53 (.force 39 23 (.force 51 57 (.fork 15 10 27))))))))),
    (0x4000000, .force 4 7 (.force 20 40 (.force 36 52 (.force 12 9 (.force 10 15 (.force 28 44 (.fork 24 16 48))))))),
    (0x100010000000, .force 7 4 (.force 22 41 (.force 37 52 (.force 15 10 (.force 9 12 (.force 30 45 (.fork 26 18 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_201404 : Winning 29 0x69 0x201404 :=
  nodePacked 22 1 false
    [(0x2001200044040002, .force 7 4 (.force 15 11 (.force 52 37 (.force 54 38 (.force 55 53 (.force 39 23 (.force 51 27 (.fork 60 41 57)))))))),
    (0x8b00, .force 7 4 (.force 38 54 (.force 37 52 (.force 36 39 (.force 41 60 (.force 45 33 (.force 44 35 (.force 32 40 (.fork 47 42 46))))))))),
    (0xcf6edd8fba8b6000, .force 7 4 (.force 15 11 (.force 37 52 (.force 26 48 (.force 60 41 (.fork 30 18 45)))))),
    (0x80001001100000, .force 7 4 (.force 38 54 (.force 15 11 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 37 48 52))))))),
    (0x10002000000000, .force 54 38 (.force 60 41 (.force 20 40 (.force 51 57 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 30 26 (.force 15 45 (.fork 7 4 11))))))))))),
    (0x1000000000000000, .force 7 4 (.force 15 11 (.force 38 54 (.force 37 52 (.force 36 39 (.force 48 26 (.force 33 18 (.force 41 45 (.force 44 35 (.fork 32 16 40))))))))))]
    [4, 7, 38, 41] (by decide +kernel)
    ⟨moveForcesPacked 38 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601091_10004000100148),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200069_408212,
     moveForcesPacked 7 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200079_2000408282),
     moveForcesPacked 7 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200079_40000408282),
     True.intro⟩

public theorem win_69_202014 : Winning 29 0x69 0x202014 :=
  nodePacked 38 1 false
    [(0xedb7edb7fd97cd82, .force 12 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x200, .force 15 10 (.force 11 7 (.force 22 54 (.force 41 60 (.force 26 56 (.force 18 30 (.fork 48 33 37))))))),
    (0x208100802081000, .force 15 10 (.force 7 11 (.force 22 54 (.force 37 52 (.force 26 48 (.force 60 41 (.fork 30 18 45))))))),
    (0x1040000000400000, .force 12 9 (.force 15 10 (.force 11 7 (.force 51 25 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))))),
    (0x20000000000, .force 12 9 (.force 15 10 (.force 11 7 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 30 45 (.fork 26 18 27)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_202084 : Winning 29 0x69 0x202084 :=
  nodePacked 60 1 false
    [(0x2048024002480002, .force 20 40 (.force 12 9 (.force 4 8 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))),
    (0xcfb7edbfed97cd10, .force 22 41 (.force 38 54 (.force 12 9 (.force 25 51 (.fork 28 19 44))))),
    (0x100000000200, .force 22 41 (.force 38 54 (.force 15 10 (.force 30 45 (.force 26 18 (.force 37 48 (.force 39 36 (.force 51 27 (.force 14 50 (.force 34 17 (.fork 46 42 62))))))))))),
    (0x10001000, .force 22 41 (.force 54 38 (.force 51 57 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 15 10 (.fork 30 26 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_204014 : Winning 29 0x69 0x204014 :=
  nodePacked 38 1 false
    [(0xedb7edb7fd97ad82, .force 12 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x200, .force 15 10 (.force 11 7 (.force 22 54 (.force 41 60 (.force 26 56 (.force 48 37 (.fork 18 30 33))))))),
    (0x208100802081000, .force 15 10 (.force 7 11 (.force 22 54 (.force 37 52 (.force 26 48 (.force 60 41 (.fork 30 18 45))))))),
    (0x1040000000400000, .force 12 9 (.force 15 10 (.force 11 7 (.force 51 25 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))))),
    (0x20000000000, .force 12 9 (.force 15 10 (.force 11 7 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 30 45 (.fork 26 18 27)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_204084 : Winning 29 0x69 0x204084 :=
  nodePacked 51 1 false
    [(0xedb7edb7dd95ad12, .force 35 19 (.force 12 9 (.force 38 25 (.force 22 54 (.fork 41 44 60))))),
    (0x1200, .force 35 19 (.force 34 17 (.force 32 33 (.force 15 10 (.force 39 27 (.force 47 43 (.force 37 42 (.fork 48 16 26)))))))),
    (0x20000, .force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 43 63 (.force 59 11 (.force 12 9 (.force 8 4 (.fork 25 38 42))))))))),
    (0x800080000, .force 15 10 (.force 39 27 (.force 12 9 (.force 38 25 (.force 22 54 (.force 37 36 (.force 26 48 (.force 30 18 (.fork 60 41 45))))))))),
    (0x1240124022400000, .force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.force 1 49 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_208104 : Winning 29 0x69 0x208104 :=
  nodePacked 60 1 false
    [(0x2048024802480002, .force 4 7 (.force 20 40 (.force 12 9 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))),
    (0xcfb7edb7ed976090, .force 12 9 (.force 28 44 (.force 22 41 (.force 25 19 (.fork 38 51 54))))),
    (0x200, .force 4 7 (.force 20 40 (.force 52 36 (.force 22 41 (.force 54 38 (.force 53 55 (.force 57 51 (.force 61 49 (.force 63 62 (.fork 48 56 58)))))))))),
    (0x10001c00, .force 20 40 (.force 7 4 (.force 22 41 (.force 52 37 (.force 54 38 (.force 55 53 (.force 51 57 (.force 63 59 (.fork 23 39 43))))))))),
    (0x100000000000, .force 4 7 (.force 20 40 (.force 36 52 (.force 22 41 (.force 38 54 (.force 12 9 (.force 25 51 (.force 28 19 (.fork 24 16 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_1004014 : Winning 29 0x69 0x1004014 :=
  nodePacked 22 1 false
    [(0xefb7edbfecb7ad82, .force 12 9 (.force 38 54 (.force 25 51 (.force 60 41 (.fork 28 19 44))))),
    (0x48104012081200, .force 15 10 (.force 11 7 (.force 41 60 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x1000020000000000, .force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 63 42 (.fork 23 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_1004084 : Winning 29 0x69 0x1004084 :=
  nodePacked 48 1 false
    [(0x7bda7b9ef0de3b12, .force 15 10 (.force 37 26 (.force 21 53 (.force 42 63 (.fork 32 16 47))))),
    (0x842484600e208400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.fork 9 12 13)))))),
    (0x100010000, .force 33 18 (.force 9 12 (.force 13 1 (.force 15 10 (.force 37 26 (.force 25 49 (.fork 41 45 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_2002012 : Winning 29 0x69 0x2002012 :=
  nodePacked 37 2 false
    [(0x7bde7bdf79de5b84, .force 15 10 (.force 21 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x1000004008400, .force 12 9 (.force 21 53 (.force 63 42 (.force 46 29 (.force 23 43 (.force 22 20 (.force 41 60 (.force 45 33 (.force 38 54 (.fork 44 35 47)))))))))),
    (0x8420840080210000, .force 12 9 (.force 15 10 (.force 11 7 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_2002082 : Winning 29 0x69 0x2002082 :=
  nodePacked 37 2 false
    [(0x7bde7bdf79de5b14, .force 15 10 (.force 21 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x401800084018400, .force 12 9 (.force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.fork 4 8 55))))))),
    (0x8020000000200000, .force 15 10 (.force 12 9 (.force 8 4 (.force 48 26 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32)))))))),
    (0x40000000000, .force 15 10 (.force 21 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_2006010 : Winning 29 0x69 0x2006010 :=
  nodePacked 37 1 false
    [(0x7bde7bdf79de1b86, .force 15 10 (.force 21 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x1000004008400, .force 12 9 (.force 1 2 (.force 21 53 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))))),
    (0x8420840080210000, .force 12 9 (.force 15 10 (.force 11 7 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_2006080 : Winning 29 0x69 0x2006080 :=
  nodePacked 37 1 false
    [(0x7bde7bdef9de1b16, .force 15 10 (.force 21 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x401840104018400, .force 12 9 (.force 1 2 (.force 21 53 (.force 41 61 (.force 22 60 (.force 38 54 (.fork 4 8 55))))))),
    (0x8020000000200000, .force 15 10 (.force 1 2 (.force 48 26 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_22000014 : Winning 29 0x69 0x22000014 :=
  nodePacked 21 1 false
    [(0x7bde7bdf59de7b82, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421802084018400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.fork 9 12 13)))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_22000084 : Winning 29 0x69 0x22000084 :=
  nodePacked 21 1 false
    [(0x7bde7bdf59de7b12, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421802084018400, .force 12 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.fork 4 8 55)))))),
    (0x40000000000, .force 9 12 (.force 1 13 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x8000000000000000, .force 12 9 (.force 8 4 (.force 15 10 (.force 37 53 (.force 48 26 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_22020004 : Winning 29 0x69 0x22020004 :=
  nodePacked 21 1 false
    [(0xffffffffddddec02, .force 4 7 (.fork 12 8 9)),
    (0x1390, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_22200004 : Winning 29 0x69 0x22200004 :=
  nodePacked 17 1 false
    [(0xffffffffdddd7302, .force 15 10 (.fork 7 4 11)),
    (0x8c90, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_2002002002 : Winning 29 0x69 0x2002002002 :=
  nodePacked 49 2 false
    [(0xfffdffdffdff5304, .force 7 4 (.fork 15 10 11)),
    (0x8c00, .force 4 7 (.fork 12 8 9))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_62009_2002002010002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_62009_2002002080002,
     True.intro⟩

public theorem win_69_2002006000 : Winning 29 0x69 0x2002006000 :=
  nodePacked 49 1 false
    [(0xfffdffdffdff1306, .force 15 10 (.fork 7 4 11)),
    (0x10, .force 15 10 (.force 1 2 (.force 17 33 (.force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55))))))))),
    (0x80, .force 1 2 (.force 33 17 (.force 48 18 (.force 16 32 (.force 12 9 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))),
    (0x8c00, .force 12 9 (.fork 4 7 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_20001000012 : Winning 29 0x69 0x20001000012 :=
  nodePacked 21 2 false
    [(0x7bde79defade7b84, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x421802104018400, .force 12 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))),
    (0x8000040000000000, .force 12 9 (.force 15 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_20001000082 : Winning 29 0x69 0x20001000082 :=
  nodePacked 21 2 false
    [(0x7bde79defade7b14, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x421802104018400, .force 12 9 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))),
    (0x8000040000000000, .force 12 9 (.force 15 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_20001200002 : Winning 29 0x69 0x20001200002 :=
  nodePacked 61 2 false
    [(0xdffffdfffedf7304, .force 15 10 (.fork 7 4 11)),
    (0x10, .force 15 10 (.force 11 7 (.force 12 9 (.force 13 14 (.force 29 45 (.force 63 46 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))))))),
    (0x80, .force 12 9 (.force 15 10 (.force 13 14 (.force 29 45 (.force 63 46 (.force 47 31 (.force 8 4 (.force 43 23 (.force 39 35 (.force 27 51 (.force 59 11 (.force 25 42 (.force 37 49 (.force 38 36 (.force 22 54 (.force 28 19 (.fork 60 44 62))))))))))))))))),
    (0x8c00, .force 4 7 (.fork 12 8 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_20008000012 : Winning 29 0x69 0x20008000012 :=
  nodePacked 21 2 false
    [(0x7bde79df73de7b84, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421802084010400, .force 12 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))),
    (0x8000, .force 12 9 (.force 37 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 39 36 (.force 22 54 (.fork 23 20 43))))))))),
    (0x8000040000000000, .force 12 9 (.force 15 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
