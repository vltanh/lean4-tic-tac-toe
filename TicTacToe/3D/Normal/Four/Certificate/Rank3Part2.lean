module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_600010 : Winning 30 0x29 0x600010 :=
  nodePacked 51 1 false
    [(0x3000704070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xff74ffb07b00ffc0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x80080000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 25 37 (.force 15 10 (.fork 12 14 38))))))),
    (0x800000000, .force 15 10 (.force 17 34 (.force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 27 39 (.force 11 7 (.force 43 59 (.fork 23 31 63))))))))))]
    [20, 23, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_710000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_e10000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_4610000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_80610000,
     True.intro⟩

public theorem win_29_600040 : Winning 30 0x29 0x600040 :=
  nodePacked 51 1 false
    [(0x3000784070002, .force 15 10 (.force 7 11 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47)))))),
    (0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))),
    (0xffb4ffb07b00ff90, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x80000, .force 15 10 (.force 7 11 (.force 39 27 (.force 23 55 (.force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.fork 43 47 63)))))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))))))]
    [20, 23, 38, 54] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_740000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_e40000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_4640000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_40640000,
     True.intro⟩

public theorem win_29_600200 : Winning 30 0x29 0x600200 :=
  nodePacked 51 1 false
    [(0x4007040600070006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))),
    (0xbff0fbf1ff00fdd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x80000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.force 15 10 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_200700000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_200e00000,
     True.intro⟩

public theorem win_29_600400 : Winning 30 0x29 0x600400 :=
  nodePacked 12 1 false
    [(0xffffffffff0fe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9, 20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_600440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_600600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_700400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e00400,
     True.intro⟩

public theorem win_29_601000 : Winning 30 0x29 0x601000 :=
  nodePacked 51 1 false
    [(0x4007040600070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xbff0fbf1ff00efd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x80000, .force 15 10 (.force 7 11 (.force 39 27 (.force 23 55 (.force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.fork 43 47 63)))))))))),
    (0x800000000, .force 15 10 (.force 17 34 (.force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 27 39 (.force 11 7 (.force 43 59 (.fork 23 31 63))))))))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1000000700000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1000000e00000,
     True.intro⟩

public theorem win_29_608000 : Winning 30 0x29 0x608000 :=
  nodePacked 12 1 false
    [(0xffffffffff0f6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.fork 1 2 13))]
    [6, 9, 20, 23] (by decide +kernel)
    ⟨moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102b_2208204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_608200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_708000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e08000,
     True.intro⟩

public theorem win_29_700000 : Winning 30 0x29 0x700000 :=
  nodePacked 23 1 false
    [(0x4000040000007356, .force 63 43 (.force 15 10 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))),
    (0xbffffbffff0f0080, .force 10 15 (.force 1 2 (.force 9 13 (.force 8 11 (.fork 12 4 6))))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))))),
    (0x800, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 10 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_21201_22200008,
     True.intro⟩

public theorem win_29_a00002 : Winning 30 0x29 0xa00002 :=
  nodePacked 12 2 false
    [(0xdffffdffff0fec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 9 6 (.force 10 15 (.fork 8 4 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 20, 22, 41, 61] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9029_a00412),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_a00042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_b00002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e00002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4020200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000020200010,
     True.intro⟩

public theorem win_29_a00004 : Winning 30 0x29 0xa00004 :=
  nodePacked 12 1 false
    [(0xffffffffff0fec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 20, 22] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_a00044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_b00004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e00004,
     True.intro⟩

public theorem win_29_a00010 : Winning 30 0x29 0xa00010 :=
  nodePacked 22 1 false
    [(0xee7efd1dbb1b7346, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x10100a244048c80, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x1000000000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 42 62 (.force 32 47 (.fork 48 16 26)))))))]
    [38, 41, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_2000500080,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_40000500080,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_10000000500080,
     True.intro⟩

public theorem win_29_a00200 : Winning 30 0x29 0xa00200 :=
  nodePacked 48 1 false
    [(0xe000d00030006, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 41 60 (.fork 11 7 56)))))),
    (0xfff0fff0ff08fdd0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))))]
    [20, 22] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_200b00000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_200e00000,
     True.intro⟩

public theorem win_29_a00400 : Winning 30 0x29 0xa00400 :=
  nodePacked 12 1 false
    [(0xffffffffff0fe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9, 20, 22] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_a00440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_a00600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_b00400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e00400,
     True.intro⟩

public theorem win_29_a08000 : Winning 30 0x29 0xa08000 :=
  nodePacked 12 1 false
    [(0xffffffffff0f6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 20, 22] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_a08040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_a08200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_b08000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e08000,
     True.intro⟩

public theorem win_29_b00000 : Winning 30 0x29 0xb00000 :=
  nodePacked 22 1 false
    [(0x3356, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0xffffffffff0f4080, .force 1 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))),
    (0x8c00, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_e00000 : Winning 30 0x29 0xe00000 :=
  nodePacked 20 1 false
    [(0x4000040000002002, .force 15 10 (.force 7 11 (.force 4 6 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.fork 12 8 24)))))))),
    (0x10, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 6 (.force 40 60 (.force 24 56 (.force 16 28 (.fork 48 32 36))))))))),
    (0x40, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 40 60 (.force 24 56 (.force 16 28 (.fork 48 32 36))))))))),
    (0xbffffbffff0f0080, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6))))),
    (0x100, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 9 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))),
    (0x200, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 52 36 (.force 60 40 (.force 48 56 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))))),
    (0x8800, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.fork 60 40 44)))))))),
    (0x5000, .force 2 1 (.force 15 10 (.force 7 11 (.force 4 6 (.force 52 36 (.force 60 40 (.force 48 56 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21021_22200100,
     True.intro⟩

public theorem win_29_1004002 : Winning 30 0x29 0x1004002 :=
  nodePacked 63 2 false
    [(0x800080000044, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x7bde7bdf7ade3b90, .force 21 42 (.force 37 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x8400, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x421042004210000, .force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1004004 : Winning 30 0x29 0x1004004 :=
  nodePacked 6 1 false
    [(0xfffffffffeffac02, .force 4 7 (.fork 12 8 9)),
    (0x1300, .force 7 4 (.fork 15 10 11))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_1004014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_1004084,
     True.intro⟩

public theorem win_29_1004010 : Winning 30 0x29 0x1004010 :=
  nodePacked 21 1 false
    [(0x5000430040c00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x2fffb8ffbe0fbfc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000100000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1004040 : Winning 30 0x29 0x1004040 :=
  nodePacked 21 1 false
    [(0x5000430040c00002, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4, .force 10 15 (.force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32))))))))),
    (0x2fffb8ffbe0fbf90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000100000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1004200 : Winning 30 0x29 0x1004200 :=
  nodePacked 21 1 false
    [(0x7000430040c00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xfffb8ffbe0fbdd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000100000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1004400 : Winning 30 0x29 0x1004400 :=
  nodePacked 42 1 false
    [(0x2000000000000002, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0xefff0fffe0fbad0, .force 2 1 (.force 63 21 (.force 43 23 (.force 41 40 (.fork 22 60 62))))),
    (0x5100090000c00100, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0x20000100000, .force 2 1 (.force 22 62 (.force 21 63 (.force 37 53 (.force 7 52 (.force 15 11 (.force 32 47 (.fork 48 16 26)))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [2, 21] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_1000002022,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_41000002020,
     True.intro⟩

public theorem win_29_1004800 : Winning 30 0x29 0x1004800 :=
  nodePacked 21 1 false
    [(0x7000430040c00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xfffb8ffbe0fb7d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000100000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1006000 : Winning 30 0x29 0x1006000 :=
  nodePacked 21 1 false
    [(0x7bde7bdefade1b92, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x4, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x421802104010440, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_100e000,
     True.intro⟩

public theorem win_29_100c000 : Winning 30 0x29 0x100c000 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2fff38ff3e0f0fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000c500c0d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))))]
    [12, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_100d000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_100e000,
     True.intro⟩

public theorem win_29_1200002 : Winning 30 0x29 0x1200002 :=
  nodePacked 12 2 false
    [(0xdffffdfffedfec04, .force 6 9 (.fork 4 7 8)),
    (0x80, .force 9 6 (.force 10 15 (.fork 8 4 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_240012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_240210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000240010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000000240010,
     True.intro⟩

public theorem win_29_1200004 : Winning 30 0x29 0x1200004 :=
  nodePacked 12 1 false
    [(0xfffffffffedfec02, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_240300,
     True.intro⟩

public theorem win_29_1200010 : Winning 30 0x29 0x1200010 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xff72ffb0fed0ffc0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1004210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1080210000,
     True.intro⟩

public theorem win_29_1200040 : Winning 30 0x29 0x1200040 :=
  nodePacked 48 1 false
    [(0xc000d000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 37 (.force 38 50 (.force 41 56 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))))))))))),
    (0xfff2fff0fed0ff90, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1200200 : Winning 30 0x29 0x1200200 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xfff2fff0fed0fdd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 42 62 (.force 40 43 (.force 44 36 (.force 38 35 (.force 34 46 (.force 14 50 (.force 12 13 (.fork 51 17 25)))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1200400 : Winning 30 0x29 0x1200400 :=
  nodePacked 12 1 false
    [(0xfffffffffedfe006, .force 6 9 (.fork 4 7 8)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_240600,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_240440,
     True.intro⟩

public theorem win_29_1201000 : Winning 30 0x29 0x1201000 :=
  nodePacked 48 1 false
    [(0xc004d020b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xfff2ffb0fcd0efd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1208000 : Winning 30 0x29 0x1208000 :=
  nodePacked 12 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xfffffffffedf4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_248200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_248040,
     True.intro⟩

public theorem win_29_2200010 : Winning 30 0x29 0x2200010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fffbfddddcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 10 15 (.fork 6 9 14)))]
    [1, 9, 17, 29, 38, 55] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_9029_600412),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_600042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_700002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_e00002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4002200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80000002200010,
     True.intro⟩

public theorem win_29_2200400 : Winning 30 0x29 0x2200400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xffffffffdddd8990, .force 1 2 (.fork 9 6 13))]
    [6, 9, 17, 29] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_600600,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_600440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_700400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_e00400,
     True.intro⟩

public theorem win_29_2208000 : Winning 30 0x29 0x2208000 :=
  nodePacked 12 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xffffffffdddd4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 17, 29] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_608200,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102b_2208204),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_708000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_e08000,
     True.intro⟩

public theorem win_29_4000012 : Winning 30 0x29 0x4000012 :=
  nodePacked 21 2 false
    [(0xea0ff8dffb0f7044, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x1d0000000800f80, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x1000030000500000, .force 15 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))))))]
    [15, 37, 42, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_40004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20000004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_400000004000012,
     True.intro⟩

public theorem win_29_4000014 : Winning 30 0x29 0x4000014 :=
  nodePacked 21 1 false
    [(0xea0ff8dffb0f3002, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x1150030000904fc0, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 25 29 (.fork 49 1 13))))))))),
    (0xa0002000008000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x400000000000000, .force 10 15 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 52 7 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))))))))]
    [22, 42] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008028_1060000002800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_40004000014,
     True.intro⟩

public theorem win_29_4000050 : Winning 30 0x29 0x4000050 :=
  nodePacked 21 1 false
    [(0xe000000000000002, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20000000004, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 25 29 (.fork 49 1 13))))))))),
    (0xffff8fffb0fff80, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x1000050000d00000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000082 : Winning 30 0x29 0x4000082 :=
  nodePacked 12 2 false
    [(0xfffffffffbff6004, .force 8 4 (.force 9 6 (.fork 10 11 15)))]
    [4, 6, 8, 9, 10, 11, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000092,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40000c2,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000182,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_4002052),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_4002412),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000882,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4008082,
     True.intro⟩

public theorem win_29_4000084 : Winning 30 0x29 0x4000084 :=
  nodePacked 12 1 false
    [(0x6002, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0xfffffffffbff0910, .force 9 6 (.force 13 1 (.fork 15 10 14)))]
    [6, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40000c4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000284,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000484,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4008084,
     True.intro⟩

public theorem win_29_4000090 : Winning 30 0x29 0x4000090 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.fork 51 17 27)))))))))),
    (0xffff0fffb8fff40, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0000d0000500000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40000c0 : Winning 30 0x29 0x40000c0 :=
  nodePacked 21 1 false
    [(0x20000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 36 24 39)))))))))),
    (0x2efff8fffb0ff710, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd100050000d00800, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000102 : Winning 30 0x29 0x4000102 :=
  nodePacked 42 2 false
    [(0x5f77717773577054, .force 15 10 (.force 63 21 (.force 31 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))),
    (0x2088000008800e80, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x800000080000, .force 10 15 (.force 63 21 (.force 43 23 (.force 41 40 (.force 22 60 (.force 2 62 (.force 6 14 (.force 4 7 (.force 12 9 (.force 38 54 (.fork 46 29 34))))))))))),
    (0x88880000000, .force 15 10 (.force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))))),
    (0x20000000000, .force 15 10 (.force 11 7 (.force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.fork 51 17 27)))))))))))]
    [15, 21, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2000008014,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_42000000014,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_8000002000000014,
     True.intro⟩

public theorem win_29_4000104 : Winning 30 0x29 0x4000104 :=
  nodePacked 7 1 false
    [(0xfffffffffbff7252, .fork 15 10 11)]
    [10, 11, 15] (by decide +kernel)
    ⟨moveForcesPacked 6 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_79_2000a82),
     moveForcesPacked 6 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_79_2000982),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_59_2001802,
     True.intro⟩

public theorem win_29_4000110 : Winning 30 0x29 0x4000110 :=
  nodePacked 51 1 false
    [(0x5000700070006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))),
    (0xfff2fff0fbf0fec0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 21 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000180 : Winning 30 0x29 0x4000180 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 39 36 (.fork 51 17 27))))))))))),
    (0xffff0fffb8ffe50, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0000d0000500000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000210 : Winning 30 0x29 0x4000210 :=
  nodePacked 21 1 false
    [(0x2000020000400006, .force 15 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))))),
    (0xffff0fffb8ffdc0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0000d0000100000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000280 : Winning 30 0x29 0x4000280 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 39 36 (.fork 51 17 27))))))))))),
    (0xffff1fffb0ffd50, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x80000d00000, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 1 2 (.force 41 61 (.fork 33 18 45))))))),
    (0xd000040000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000300 : Winning 30 0x29 0x4000300 :=
  nodePacked 42 1 false
    [(0x7000030000000006, .force 15 10 (.force 11 7 (.force 63 21 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xffff8fffb0ff0d0, .force 2 1 (.force 22 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x200800, .force 10 15 (.force 2 1 (.force 6 14 (.force 22 62 (.force 41 60 (.force 38 54 (.force 35 44 (.force 51 19 (.fork 34 17 46))))))))),
    (0xd00000, .force 1 2 (.force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45))))))),
    (0x8000000000000000, .force 10 15 (.force 2 1 (.force 6 14 (.force 4 7 (.force 22 62 (.force 38 54 (.force 60 41 (.force 20 40 (.fork 21 23 55)))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2000000070,
     True.intro⟩

public theorem win_29_4000410 : Winning 30 0x29 0x4000410 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0xffff8fffb0ffbc0, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000010000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_40004000410,
     True.intro⟩

public theorem win_29_4000480 : Winning 30 0x29 0x4000480 :=
  nodePacked 42 1 false
    [(0x7000020000000006, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25)))))))))),
    (0xffff0fffb1ffb50, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x90000c00000, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 1 2 (.force 41 61 (.fork 33 18 45))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 54 6 (.fork 51 17 57)))))))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_42000000820,
     True.intro⟩

public theorem win_29_4000500 : Winning 30 0x29 0x4000500 :=
  nodePacked 42 1 false
    [(0x6, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x2efff8fffb0ff0d0, .force 2 1 (.force 22 62 (.force 21 63 (.force 60 41 (.fork 20 23 40))))),
    (0x100010000d00000, .force 1 2 (.force 21 63 (.force 41 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x5000020000000000, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49)))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [9, 11, 21] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2000000070,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_20000000b0,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_42000000030,
     True.intro⟩

public theorem win_29_4000810 : Winning 30 0x29 0x4000810 :=
  nodePacked 41 1 false
    [(0x2002606, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 33 45 (.force 32 47 (.fork 48 16 18)))))))),
    (0xdfdcddddf0dd51c0, .force 10 15 (.force 1 2 (.force 13 9 (.force 21 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))),
    (0x2023202209228000, .force 22 60 (.force 1 2 (.force 9 13 (.force 12 6 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000880 : Winning 30 0x29 0x4000880 :=
  nodePacked 41 1 false
    [(0x2002606, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 33 45 (.force 32 47 (.fork 48 16 18)))))))),
    (0xdfdcddddf0dd5150, .force 10 15 (.force 1 2 (.force 13 9 (.force 21 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))),
    (0x2023202209228000, .force 1 2 (.force 9 13 (.force 12 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4001010 : Winning 30 0x29 0x4001010 :=
  nodePacked 21 1 false
    [(0x2000020020000006, .force 63 42 (.force 43 23 (.force 53 37 (.force 15 10 (.force 58 48 (.force 11 7 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))))),
    (0xfffb0ffdb8fefc0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0004d0000500000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4001080 : Winning 30 0x29 0x4001080 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0xfffe1ffeb0fef50, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0001c0010d00000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4001100 : Winning 30 0x29 0x4001100 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 15 10 (.force 11 7 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))))),
    (0xfffe1ffeb0feed0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0001c0010d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4002002 : Winning 30 0x29 0x4002002 :=
  nodePacked 12 2 false
    [(0xfffffffffbffcc04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000092,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000290,
     True.intro⟩

public theorem win_29_4002004 : Winning 30 0x29 0x4002004 :=
  nodePacked 12 1 false
    [(0xfffffffffbffcc02, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000182,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000380,
     True.intro⟩

public theorem win_29_4002010 : Winning 30 0x29 0x4002010 :=
  nodePacked 21 1 false
    [(0xe000000000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffff8fffb0fdfc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x500000, .force 1 2 (.force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45))))))),
    (0x50000800000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11)))))),
    (0x1000020000000000, .force 1 2 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4002040 : Winning 30 0x29 0x4002040 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffff8fffb0fdf90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 1 2 (.force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11)))))),
    (0x8000000000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4002080 : Winning 30 0x29 0x4002080 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x2efff8fffb0fd750, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x100010000d00800, .force 1 2 (.force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45))))))),
    (0x5000020000000000, .force 1 2 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x8000040000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.force 4 8 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4002100 : Winning 30 0x29 0x4002100 :=
  nodePacked 12 1 false
    [(0x4006, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0xfffffffffbff0890, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [6, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000284,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_40000c4,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000484,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4008084,
     True.intro⟩

public theorem win_29_4002200 : Winning 30 0x29 0x4002200 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffff8fffb0fddd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 1 2 (.force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11)))))),
    (0x8000000000000000, .force 1 2 (.force 37 53 (.force 15 10 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
