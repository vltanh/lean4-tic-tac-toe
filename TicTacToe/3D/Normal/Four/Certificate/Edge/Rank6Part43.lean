module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2406400010_e44000000080 : Winning 27 0x2406400010 0xe44000000080 :=
  nodePacked 44 0 false
    [(0xeffc0b9be9b70f6f, .force 13 49 (.force 28 19 (.force 12 60 (.fork 15 14 48)))),
    (0x10081000, .force 18 30 (.force 49 13 (.force 50 2 (.fork 48 15 51)))),
    (0x100300000000e000, .force 24 27 (.force 28 19 (.force 16 20 (.force 30 18 (.fork 31 21 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406400010_10444040004000 : Winning 27 0x2406400010 0x10444040004000 :=
  nodePacked 62 0 false
    [(0x6200000022101, .force 27 24 (.force 19 28 (.force 15 48 (.force 51 39 (.force 3 35 (.force 11 7 (.fork 41 56 60))))))),
    (0xafe09b0bb0bd0eee, .force 49 13 (.force 24 27 (.force 48 15 (.force 12 36 (.force 0 8 (.fork 51 17 50)))))),
    (0x8009000001000, .force 48 15 (.force 13 49 (.force 27 24 (.force 19 28 (.force 31 23 (.force 16 21 (.force 18 17 (.force 33 3 (.fork 32 0 35))))))))),
    (0x8000, .force 27 24 (.force 19 28 (.force 31 23 (.force 16 21 (.force 17 18 (.force 0 51 (.force 32 48 (.force 33 35 (.fork 49 1 13))))))))),
    (0x1001000000000000, .force 49 13 (.force 27 24 (.force 19 28 (.force 31 23 (.force 16 21 (.force 17 18 (.force 33 1 (.force 35 32 (.fork 51 0 3)))))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym139 (by decide +kernel) (by decide +kernel) win_24008612000_17100042,
     transportedSparse sym139 (by decide +kernel) (by decide +kernel) win_24008612000_40000017100002,
     True.intro⟩

public theorem win_2406400010_10464800000000 : Winning 27 0x2406400010 0x10464800000000 :=
  nodePacked 44 0 false
    [(0xefe6a003e0b76fef, .force 24 27 (.force 48 15 (.force 12 36 (.fork 28 19 60)))),
    (0x1000009019081000, .force 18 30 (.force 49 13 (.force 50 2 (.fork 48 15 51)))),
    (0x9000000008000, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12806400002_21e4400000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12806400002_25e4000000000,
     True.intro⟩

public theorem win_2406400010_10474000000000 : Winning 27 0x2406400010 0x10474000000000 :=
  nodePacked 43 0 false
    [(0xbfe0a093b9bb1feb, .force 18 30 (.force 50 2 (.force 49 13 (.fork 48 15 51)))),
    (0x400f00000000e004, .force 24 27 (.force 28 19 (.force 16 20 (.force 30 18 (.fork 31 21 29))))),
    (0x40040000, .force 15 48 (.force 13 49 (.force 27 24 (.force 51 39 (.force 0 17 (.fork 12 8 14))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14206200080_802e2100000000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14206200080_80ae2000000000,
     True.intro⟩

public theorem win_2406400010_104d4000000000 : Winning 27 0x2406400010 0x104d4000000000 :=
  nodePacked 41 0 false
    [(0xefee9099b9bb7fe7, .force 30 18 (.force 15 48 (.fork 60 3 45))),
    (0x1000200200000008, .force 18 30 (.force 49 13 (.force 50 2 (.fork 48 15 51)))),
    (0x1000040048000, .force 19 28 (.force 33 45 (.force 35 32 (.fork 3 51 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406400010_104e4000000000 : Winning 27 0x2406400010 0x104e4000000000 :=
  nodePacked 40 0 false
    [(0xbfe0a093b9bb1feb, .force 18 30 (.force 49 13 (.force 50 2 (.fork 48 15 51)))),
    (0x400e000040046004, .force 24 27 (.force 8 56 (.force 12 0 (.fork 48 15 36)))),
    (0x1000000008000, .force 24 27 (.force 28 19 (.force 16 20 (.force 30 18 (.fork 31 21 29)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12406400002_25e4000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12406400002_24e4800000000,
     True.intro⟩

public theorem win_2406400010_10544800000000 : Winning 27 0x2406400010 0x10544800000000 :=
  nodePacked 41 0 false
    [(0xefee8991b9bb7fe7, .force 45 33 (.force 15 48 (.fork 60 3 30))),
    (0x1000000200000008, .force 18 30 (.force 49 13 (.force 50 2 (.fork 48 15 51)))),
    (0x1000040048000, .force 45 33 (.force 9 57 (.force 13 49 (.force 1 5 (.fork 61 21 29)))))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_16006400002_21e8800000000,
     True.intro⟩

public theorem win_2406400010_10564000000000 : Winning 27 0x2406400010 0x10564000000000 :=
  nodePacked 35 0 false
    [(0xffee0080b9bb7fe7, .force 33 32 (.force 48 15 (.fork 18 3 30))),
    (0x1000000008008, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x1340040000, .force 48 15 (.force 49 13 (.force 51 50 (.fork 19 3 28))))]
    [40, 43, 45, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c06400010_10574000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c06400010_105e4000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c06400010_10764000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c06400010_10d64000000000,
     True.intro⟩

public theorem win_2406400010_10744000000000 : Winning 27 0x2406400010 0x10744000000000 :=
  nodePacked 47 0 false
    [(0x6fee099360266fef, .force 19 28 (.force 27 24 (.force 31 23 (.fork 15 48 63)))),
    (0x8000000099991000, .force 18 30 (.force 50 2 (.force 49 13 (.fork 48 15 51)))),
    (0x1001000000008000, .force 30 18 (.force 24 27 (.force 28 19 (.force 16 20 (.fork 31 21 29)))))]
    [35, 41] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_21804602000_200088e100000000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_21804602000_20008ce000000000,
     True.intro⟩

public theorem win_2406400010_10d44000000000 : Winning 27 0x2406400010 0x10d44000000000 :=
  nodePacked 45 0 false
    [(0xefee0993b9bb7fef, .force 30 18 (.fork 15 48 60)),
    (0x1001000840048000, .force 41 33 (.force 9 57 (.force 13 49 (.force 1 5 (.fork 61 21 29)))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1600a400002_8000e0004002800,
     True.intro⟩

public theorem win_2406400010_10e44000000000 : Winning 27 0x2406400010 0x10e44000000000 :=
  nodePacked 44 0 false
    [(0xeeec0b9be9b70fef, .force 13 49 (.force 28 19 (.force 12 60 (.fork 15 14 48)))),
    (0x100000010081000, .force 18 30 (.force 49 13 (.force 50 2 (.fork 48 15 51)))),
    (0x100300000000e000, .force 24 27 (.force 28 19 (.force 16 20 (.force 30 18 (.fork 31 21 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406400010_11444000010000 : Winning 27 0x2406400010 0x11444000010000 :=
  nodePacked 0 1 false
    [(0xeee0bb930990ffe6, .force 17 51 (.force 28 19 (.force 29 21 (.fork 30 18 31)))),
    (0x40008e0200008, .force 12 8 (.force 27 24 (.force 51 17 (.force 15 39 (.fork 13 14 49))))),
    (0xa000010020000, .force 8 12 (.force 18 30 (.force 24 27 (.force 40 56 (.force 60 20 (.force 3 41 (.fork 2 1 50))))))),
    (0xc0000, .force 12 8 (.force 13 49 (.force 15 14 (.force 27 24 (.fork 51 17 39)))))]
    [56, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400011_111444000010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400011_1011444000010000,
     True.intro⟩

public theorem win_2406400010_11444000080000 : Winning 27 0x2406400010 0x11444000080000 :=
  nodePacked 41 0 false
    [(0x9000000000000001, .force 56 11 (.force 9 57 (.force 13 49 (.force 1 5 (.force 24 27 (.force 45 33 (.fork 61 21 29))))))),
    (0x2026200220002022, .force 3 60 (.force 56 11 (.force 9 57 (.force 12 6 (.force 8 0 (.fork 24 27 40)))))),
    (0x4cc09999d997ddcc, .force 9 57 (.force 13 49 (.force 1 5 (.force 61 21 (.fork 45 29 33))))),
    (0x208000000200200, .force 3 60 (.force 56 11 (.force 24 27 (.force 8 40 (.force 0 12 (.force 2 1 (.fork 18 30 50))))))),
    (0x100000000000000, .force 60 3 (.force 9 57 (.force 13 49 (.force 1 5 (.force 24 27 (.force 61 21 (.fork 45 29 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406400010_11444010000000 : Winning 27 0x2406400010 0x11444010000000 :=
  nodePacked 41 0 false
    [(0xcccc0999c99ddded, .force 33 45 (.force 49 13 (.force 1 17 (.force 57 9 (.fork 61 21 53))))),
    (0x2022a00200202002, .force 24 27 (.force 56 11 (.force 8 40 (.force 0 12 (.force 57 9 (.force 51 17 (.fork 60 3 54))))))),
    (0x100020020200, .force 24 27 (.force 56 11 (.force 8 40 (.force 12 0 (.force 60 3 (.force 13 49 (.force 15 14 (.fork 45 30 33)))))))),
    (0x100000000000000, .force 60 3 (.force 24 27 (.force 33 45 (.force 49 13 (.force 1 17 (.force 61 21 (.fork 57 9 53))))))),
    (0x1200000000000000, .force 56 11 (.force 24 27 (.force 8 40 (.force 33 45 (.force 49 13 (.force 17 1 (.fork 0 12 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406400010_11444080000000 : Winning 27 0x2406400010 0x11444080000000 :=
  nodePacked 60 0 false
    [(0x6fee199939bb7fe7, .force 30 18 (.force 45 15 (.fork 41 3 33))),
    (0x8000000240048008, .force 28 19 (.force 12 44 (.force 0 8 (.force 20 40 (.fork 24 16 27))))),
    (0x20000000000, .force 13 49 (.force 30 18 (.force 15 45 (.force 12 14 (.fork 28 19 44))))),
    (0xa00000000000, .force 24 27 (.force 41 3 (.force 56 11 (.force 8 40 (.force 12 0 (.fork 28 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406400010_111444000000000 : Winning 27 0x2406400010 0x111444000000000 :=
  nodePacked 60 0 false
    [(0xeeee9999b9bb7fe7, .force 30 18 (.force 45 15 (.fork 41 3 33))),
    (0x220200008008, .force 24 27 (.force 28 19 (.force 16 20 (.force 31 21 (.fork 30 18 29))))),
    (0x40040000, .force 24 27 (.force 28 19 (.force 12 44 (.force 0 8 (.fork 20 16 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406400010_1011444000000000 : Winning 27 0x2406400010 0x1011444000000000 :=
  nodePacked 56 0 false
    [(0x80000100d9990001, .force 13 49 (.force 41 11 (.force 9 57 (.force 1 5 (.force 45 33 (.fork 61 21 29)))))),
    (0x6eeeba9b0002ffee, .force 24 27 (.force 28 19 (.force 16 20 (.force 31 21 (.fork 30 18 29))))),
    (0x20240000, .force 41 11 (.force 9 57 (.force 24 27 (.force 13 49 (.force 8 40 (.force 5 1 (.force 6 7 (.fork 12 0 3))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406400010_4000444040000080 : Winning 27 0x2406400010 0x4000444040000080 :=
  nodePacked 14 0 false
    [(0xbffcbb9bb9bf0f6f, .force 13 49 (.fork 15 12 48)),
    (0x1000000009000, .force 49 13 (.force 27 24 (.force 19 28 (.force 31 23 (.force 16 21 (.force 17 18 (.force 33 1 (.force 35 32 (.fork 51 0 3))))))))),
    (0x2000000002000, .force 24 27 (.force 28 19 (.force 20 16 (.force 36 52 (.fork 48 12 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406400010_4010444040000000 : Winning 27 0x2406400010 0x4010444040000000 :=
  nodePacked 14 0 false
    [(0xbfecbb9bb9bf0fef, .force 13 49 (.fork 15 12 48)),
    (0x1000000009000, .force 49 13 (.force 27 24 (.force 19 28 (.force 31 23 (.force 16 21 (.force 17 18 (.force 33 1 (.force 35 32 (.fork 51 0 3))))))))),
    (0x2000000002000, .force 24 27 (.force 28 19 (.force 16 20 (.force 48 15 (.force 0 32 (.fork 12 8 36))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406400040_444000008088 : Winning 27 0x2406400040 0x444000008088 :=
  nodePacked 11 0 false
    [(0xafff9b9b00103737, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x4000000041044000, .force 13 49 (.force 19 28 (.force 41 56 (.force 9 57 (.force 1 5 (.force 61 21 (.fork 45 29 33))))))),
    (0x10002000b8ab0000, .force 41 56 (.force 9 57 (.force 10 8 (.force 2 14 (.fork 18 30 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406400400_444000200021 : Winning 27 0x2406400400 0x444000200021 :=
  nodePacked 63 1 false
    [(0x7f7e3b9b60067bce, .force 19 28 (.force 27 24 (.force 31 23 (.fork 15 47 48)))),
    (0x1000000008000, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 3 43 (.force 51 35 (.fork 55 39 59))))))),
    (0x800099990000, .force 18 30 (.force 50 2 (.force 49 13 (.fork 48 15 51))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24001648000_300220e000000,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24001648000_100220e002000,
     True.intro⟩

public theorem win_2406400400_444000200030 : Winning 27 0x2406400400 0x444000200030 :=
  nodePacked 55 0 false
    [(0x7f6fbb0b6007fb4e, .force 7 52 (.force 19 28 (.force 23 39 (.fork 27 24 31)))),
    (0x10009099980000, .force 18 30 (.force 50 2 (.force 49 13 (.fork 48 15 51))))]
    [0, 7, 63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214200200_2000200024c0008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214200200_2000200024d0000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214200200_12000200024c0000,
     True.intro⟩

public theorem win_2406400400_80444000200020 : Winning 27 0x2406400400 0x80444000200020 :=
  nodePacked 4 0 false
    [(0x7f6fbb0be006fb4e, .force 28 19 (.force 52 7 (.force 20 36 (.fork 24 16 27)))),
    (0x10009019990080, .force 18 30 (.force 48 15 (.force 50 2 (.fork 49 13 51))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400410_80444000200021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400410_8080444000200020,
     True.intro⟩

public theorem win_2406400400_8000444000200020 : Winning 27 0x2406400400 0x8000444000200020 :=
  nodePacked 0 1 false
    [(0x7777bb9b8990ebce, .force 17 51 (.force 19 28 (.fork 18 16 30))),
    (0x8080000500f0000, .force 15 48 (.force 7 52 (.force 3 11 (.force 2 1 (.force 14 6 (.fork 13 12 49))))))]
    [4, 12, 29, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400401_8000444000200030,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400401_8000444000201020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400401_8000444020200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400401_8080444000200020,
     True.intro⟩

public theorem win_2407001000_445008002000 : Winning 27 0x2407001000 0x445008002000 :=
  nodePacked 22 0 false
    [(0xffefbb8b0002cfef, .force 28 19 (.force 16 20 (.force 30 18 (.fork 31 21 29)))),
    (0xe0b50010, .force 48 15 (.force 52 7 (.force 60 56 (.fork 28 19 44)))),
    (0x10000010080000, .force 18 30 (.force 48 15 (.force 3 33 (.force 9 6 (.fork 41 57 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2407001000_445008008000 : Winning 27 0x2407001000 0x445008008000 :=
  nodePacked 51 0 false
    [(0x20220421, .force 49 13 (.force 50 48 (.force 18 2 (.force 22 30 (.force 28 19 (.force 60 44 (.force 57 54 (.fork 41 3 9)))))))),
    (0x7ff73b8b00806bde, .force 17 0 (.force 21 29 (.force 16 31 (.force 19 18 (.fork 28 20 22))))),
    (0x80008000d05d0000, .force 17 0 (.force 21 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2407001000_1445008000000 : Winning 27 0x2407001000 0x1445008000000 :=
  nodePacked 21 0 false
    [(0xfffebb890080eff7, .force 17 29 (.force 16 31 (.force 19 18 (.fork 28 20 22)))),
    (0x240000008, .force 16 31 (.force 17 29 (.force 28 20 (.fork 19 18 22)))),
    (0xb05f0000, .force 5 53 (.force 13 49 (.force 15 14 (.force 0 10 (.force 4 8 (.force 6 7 (.fork 9 1 3)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2407001000_2445008000000 : Winning 27 0x2407001000 0x2445008000000 :=
  nodePacked 22 0 false
    [(0xfffdbb8b0080efff, .force 30 18 (.force 28 19 (.force 31 29 (.fork 16 20 21)))),
    (0xe0370000, .force 48 15 (.force 52 7 (.force 60 56 (.fork 28 19 44)))),
    (0x10080000, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2414200004_4000444000400040 : Winning 27 0x2414200004 0x4000444000400040 :=
  nodePacked 54 0 false
    [(0xbfbbbb9b0000bfbb, .force 16 31 (.force 24 20 (.force 18 50 (.force 25 27 (.fork 17 19 29))))),
    (0xab9b0000, .force 48 15 (.force 53 5 (.force 52 55 (.force 60 56 (.force 50 18 (.fork 51 49 57)))))),
    (0x4000000040000, .force 16 31 (.force 20 24 (.force 48 15 (.force 0 32 (.force 51 17 (.fork 60 40 57))))))]
    [14, 30] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_6034800004_27b0000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_6034800004_27e0000,
     True.intro⟩

public theorem win_2414200004_4000444000404000 : Winning 27 0x2414200004 0x4000444000404000 :=
  nodePacked 30 0 false
    [(0xbfbfbb9b0b9ebfbb, .fork 31 16 29),
    (0xa0010000, .force 5 53 (.force 15 48 (.force 0 10 (.force 1 3 (.force 41 61 (.fork 45 33 60))))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2454200004_4000444000404040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2454200004_4040444000404000,
     True.intro⟩

public theorem win_2414200004_4000444040400000 : Winning 27 0x2414200004 0x4000444040400000 :=
  nodePacked 14 0 false
    [(0x8021000000008421, .force 16 31 (.force 18 50 (.force 17 19 (.force 24 20 (.fork 25 27 29))))),
    (0x3b9ebb9bab9f3b9a, .force 5 53 (.force 15 48 (.fork 10 0 6))),
    (0x440000000000000, .force 6 10 (.force 50 18 (.force 16 31 (.force 48 15 (.force 0 32 (.fork 51 17 49))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2414204004_4000444040400040,
     True.intro⟩

public theorem win_2414200004_4040444000400000 : Winning 27 0x2414200004 0x4040444000400000 :=
  nodePacked 6 0 false
    [(0xb000300008003, .force 16 31 (.force 24 20 (.force 25 27 (.force 17 29 (.fork 18 19 50))))),
    (0xbfb0bb982b983fb8, .force 50 18 (.force 48 15 (.force 51 49 (.force 0 17 (.fork 16 31 32))))),
    (0xc0070000, .force 14 10 (.force 5 53 (.force 7 4 (.force 15 48 (.force 12 13 (.fork 3 9 11))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2414200044_4040444000404000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2414200044_4044444000400000,
     True.intro⟩

public theorem win_2414200040_40444000400004 : Winning 27 0x2414200040 0x40444000400004 :=
  nodePacked 62 0 false
    [(0x8001000000008001, .force 5 53 (.force 31 16 (.force 29 30 (.force 25 17 (.force 13 49 (.force 1 9 (.fork 61 41 45))))))),
    (0xfbe0b9a0b9e7fba, .force 15 48 (.force 31 16 (.force 30 29 (.force 63 47 (.fork 60 45 61))))),
    (0x3000b001e0010000, .force 5 53 (.force 4 7 (.force 15 48 (.force 0 10 (.force 12 8 (.force 13 14 (.fork 9 1 3)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2414200040_4040444000400000 : Winning 27 0x2414200040 0x4040444000400000 :=
  nodePacked 2 0 false
    [(0xb000300008003, .force 16 31 (.force 24 20 (.force 25 27 (.force 17 29 (.fork 18 19 50))))),
    (0xbfb0bb982b983fb8, .force 50 18 (.force 48 15 (.force 51 49 (.force 0 17 (.fork 16 31 32))))),
    (0xc0070000, .force 14 10 (.force 5 53 (.force 7 4 (.force 15 48 (.force 12 13 (.fork 3 9 11))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2414200044_4040444000404000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2414200044_4044444000400000,
     True.intro⟩

public theorem win_2422009000_644000002001 : Winning 27 0x2422009000 0x644000002001 :=
  nodePacked 47 1 false
    [(0x421000004000222, .force 31 63 (.force 21 17 (.force 28 30 (.force 22 19 (.force 7 52 (.force 3 11 (.fork 60 41 44))))))),
    (0x7bde1b9b59dd4ddc, .force 21 17 (.force 63 31 (.force 53 5 (.fork 48 26 58)))),
    (0x220000, .force 63 31 (.force 26 48 (.force 27 24 (.force 39 51 (.force 43 35 (.force 3 23 (.fork 11 7 59))))))),
    (0x80000000, .force 26 48 (.force 27 24 (.force 39 51 (.force 43 35 (.force 11 59 (.force 3 7 (.force 9 6 (.fork 41 56 57)))))))),
    (0x8000000000000000, .force 21 17 (.force 26 48 (.force 27 24 (.force 39 51 (.force 35 43 (.force 32 33 (.force 31 16 (.force 28 30 (.fork 19 22 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2422009000_644000200001 : Winning 27 0x2422009000 0x644000200001 :=
  nodePacked 63 1 false
    [(0x7f7d0b9bdddf0fee, .fork 13 14 49),
    (0x6000, .force 26 48 (.force 27 24 (.force 47 31 (.force 39 51 (.force 43 35 (.force 11 59 (.fork 3 7 23))))))),
    (0x100000000000, .force 47 31 (.fork 13 14 49))]
    [4, 47, 49, 55] (by decide +kernel)
    ⟨transportedSparse sym51 (by decide +kernel) (by decide +kernel) win_1000816401000_1208020000090008,
     transportedSparse sym51 (by decide +kernel) (by decide +kernel) win_1000816401000_10080200000d0008,
     moveForcesPacked 31 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym51 (by decide +kernel) (by decide +kernel) win_1000856401000_10080210000d0008),
     transportedSparse sym51 (by decide +kernel) (by decide +kernel) win_1000816401000_1048020000090008,
     True.intro⟩

public theorem win_2422009000_744000000001 : Winning 27 0x2422009000 0x744000000001 :=
  nodePacked 47 1 false
    [(0xfffd0993dddd0ffe, .force 21 17 (.fork 13 14 49)),
    (0x2000000006000, .force 31 63 (.force 21 17 (.fork 26 16 48))),
    (0x220000, .force 63 31 (.fork 13 14 49))]
    [35, 41] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_5008211001_17188000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_5008211001_17508000,
     True.intro⟩

public theorem win_2422009000_e44000000001 : Winning 27 0x2422009000 0xe44000000001 :=
  nodePacked 44 1 false
    [(0x7ffd0b9bdddf0ffe, .fork 13 14 49),
    (0x8002000000006000, .force 21 17 (.force 26 48 (.force 28 60 (.fork 31 16 30))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_5018201001_2007118000,
     True.intro⟩

public theorem win_2422009000_2644000000001 : Winning 27 0x2422009000 0x2644000000001 :=
  nodePacked 31 1 false
    [(0x1000204030002, .force 28 30 (.force 22 19 (.force 7 52 (.force 3 11 (.fork 60 41 44))))),
    (0xfffc0b9959dc6ffc, .force 21 17 (.fork 26 16 48)),
    (0x100000000000, .force 47 63 (.force 21 17 (.fork 26 16 48)))]
    [21, 47] (by decide +kernel)
    ⟨moveForcesPacked 63 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym51 (by decide +kernel) (by decide +kernel) win_1000856401000_10080210000d0008),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24a2009000_2e44000000001,
     True.intro⟩

public theorem win_2422400010_8000444000201000 : Winning 27 0x2422400010 0x8000444000201000 :=
  nodePacked 0 1 false
    [(0xc8a8088cc86ee6e, .force 52 7 (.force 20 36 (.force 60 40 (.force 28 19 (.force 16 24 (.fork 48 32 56)))))),
    (0x73653b1311190000, .force 7 52 (.force 5 6 (.force 15 10 (.force 13 49 (.force 1 9 (.fork 3 2 11)))))),
    (0x80, .force 13 49 (.force 45 61 (.force 51 17 (.force 19 28 (.force 3 35 (.fork 41 33 60)))))),
    (0x10000000000000, .force 28 19 (.force 30 31 (.force 51 17 (.force 49 13 (.force 48 50 (.fork 26 18 15)))))),
    (0x100, .force 13 49 (.force 7 52 (.force 5 6 (.force 9 1 (.force 41 57 (.fork 45 33 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2424201000_8444002000100 : Winning 27 0x2424201000 0x8444002000100 :=
  nodePacked 59 0 false
    [(0x1000000190010001, .force 15 48 (.force 13 14 (.force 61 45 (.force 5 53 (.fork 1 9 41))))),
    (0x87f09b9a09de0efe, .force 31 16 (.force 15 48 (.force 13 14 (.force 45 61 (.fork 30 28 60))))),
    (0x2003200000002000, .force 31 16 (.force 30 28 (.force 22 18 (.force 5 53 (.force 7 52 (.force 6 4 (.force 3 9 (.force 11 15 (.fork 41 56 60))))))))),
    (0x4004000040004000, .force 53 5 (.force 48 15 (.force 58 63 (.force 57 56 (.force 61 49 (.force 45 13 (.fork 41 1 33))))))),
    (0x8000, .force 31 16 (.force 30 28 (.force 22 18 (.force 20 23 (.force 5 53 (.force 7 52 (.force 6 4 (.force 3 9 (.force 41 60 (.force 61 1 (.fork 45 13 33)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2424201000_808444002000000 : Winning 27 0x2424201000 0x808444002000000 :=
  nodePacked 8 0 false
    [(0x180010011, .force 5 53 (.force 15 48 (.force 13 14 (.force 1 9 (.fork 61 41 45))))),
    (0x7776bb9a59de6eee, .force 0 4 (.force 16 31 (.fork 48 15 32))),
    (0x1000000008000, .force 4 0 (.force 5 53 (.force 7 6 (.force 22 52 (.force 30 18 (.fork 31 16 28))))))]
    [55, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2424201100_888444002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2424201100_8808444002000000,
     True.intro⟩

public theorem win_2424600000_8008000040020081 : Winning 27 0x2424600000 0x8008000040020081 :=
  nodePacked 25 1 false
    [(0x7777ffdb0004ff7e, .force 19 28 (.force 27 24 (.fork 23 20 31))),
    (0x99990000, .force 5 53 (.force 13 49 (.force 1 9 (.fork 61 41 45))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2426600000_8088000040020081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2426600000_8808000040020081,
     True.intro⟩

public theorem win_2424600000_8018000040020001 : Winning 27 0x2424600000 0x8018000040020001 :=
  nodePacked 38 1 false
    [(0x3323bb9b9b9dbbba, .force 54 6 (.force 42 46 (.force 50 14 (.fork 62 2 58)))),
    (0x4c44440000004444, .force 55 4 (.force 20 23 (.force 36 39 (.force 16 31 (.force 24 28 (.fork 48 12 15))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_6242600000_1011200000028010,
     True.intro⟩

public theorem win_2424600000_8088000040020001 : Winning 27 0x2424600000 0x8088000040020001 :=
  nodePacked 59 1 false
    [(0x11b00040016, .force 16 31 (.force 20 23 (.force 24 28 (.force 27 25 (.force 7 52 (.force 15 48 (.fork 11 3 43))))))),
    (0x6200f6c013007760, .force 23 20 (.force 7 52 (.force 15 48 (.force 11 3 (.force 27 43 (.fork 31 16 19)))))),
    (0x420080000090000, .force 48 15 (.force 52 7 (.force 60 56 (.force 23 20 (.force 3 41 (.force 18 33 (.force 50 2 (.force 38 14 (.force 6 54 (.force 12 9 (.fork 36 24 39))))))))))),
    (0x88100000, .force 7 52 (.force 15 48 (.force 11 3 (.force 56 41 (.force 58 57 (.force 42 10 (.force 38 46 (.force 50 14 (.fork 62 2 54))))))))),
    (0x800000, .force 53 5 (.force 7 52 (.force 15 48 (.force 11 3 (.force 43 27 (.force 56 41 (.force 58 57 (.force 42 10 (.force 38 46 (.force 50 14 (.fork 62 2 54))))))))))),
    (0x44000000000000, .force 48 15 (.force 52 7 (.force 60 56 (.force 23 20 (.force 31 16 (.force 3 41 (.force 27 19 (.force 18 33 (.force 24 25 (.force 11 43 (.force 12 36 (.force 44 28 (.force 9 6 (.force 10 8 (.force 42 58 (.force 47 32 (.fork 46 38 45)))))))))))))))))]
    [3, 7, 11, 15, 48, 49, 52, 56, 60] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_14006c00002_100100000810000d,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_14006c00002_100400000810000d,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_14006c00002_100200000810000d,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_14006c00002_100800000810000d,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_14006c00002_100000000810100d,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_14006c00002_100000000810001d,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_14006c00002_100000000810400d,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_14006c00002_100000000810200d,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_14006c00002_100000000810800d,
     True.intro⟩

public theorem win_2424600000_8808000040020001 : Winning 27 0x2424600000 0x8808000040020001 :=
  nodePacked 55 1 false
    [(0x7707ffdb9b9dff5e, .force 52 7 (.fork 53 5 54)),
    (0x700000000000a0, .force 38 4 (.force 50 14 (.force 2 18 (.fork 42 46 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2426000001_8000444000200010 : Winning 27 0x2426000001 0x8000444000200010 :=
  nodePacked 55 1 false
    [(0x7f76bb1bd0dd7fee, .force 51 17 (.force 27 24 (.fork 15 39 48))),
    (0x1000000008000, .force 17 51 (.force 49 13 (.force 1 33 (.force 2 3 (.force 18 50 (.force 19 16 (.fork 22 28 30))))))),
    (0x8008009020000, .force 13 49 (.force 48 15 (.force 32 16 (.force 33 35 (.fork 45 41 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2426000001_8080444000200000 : Winning 27 0x2426000001 0x8080444000200000 :=
  nodePacked 4 1 false
    [(0x7f70bb9bd9dd5fee, .force 51 17 (.force 49 13 (.fork 48 15 50))),
    (0x700000002a000, .force 8 12 (.force 24 27 (.force 40 56 (.force 20 60 (.force 52 36 (.force 22 7 (.fork 28 16 19)))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2426000011_8088444000200000,
     True.intro⟩

public theorem win_2426400000_8000010028021 : Winning 27 0x2426400000 0x8000010028021 :=
  nodePacked 10 1 false
    [(0xbbf7bb9b80a03bda, .force 27 24 (.force 30 18 (.force 42 58 (.force 46 38 (.fork 62 2 14))))),
    (0x40004040411d4004, .force 13 49 (.force 45 61 (.force 33 41 (.force 42 58 (.fork 32 35 47))))),
    (0x400040000000000, .force 7 52 (.force 18 30 (.force 27 24 (.force 50 2 (.force 38 14 (.force 39 36 (.force 23 55 (.force 31 19 (.fork 21 16 20)))))))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2426400400_8000018028021,
     True.intro⟩

public theorem win_2426400000_8000010028401 : Winning 27 0x2426400000 0x8000010028401 :=
  nodePacked 5 1 false
    [(0xff47ff1bc10d3b0a, .force 7 52 (.force 4 6 (.force 21 53 (.force 55 38 (.fork 23 20 39))))),
    (0x9000c0008040d4, .force 27 24 (.force 13 49 (.force 1 9 (.force 21 53 (.fork 61 41 45))))),
    (0x20000000300000, .force 18 30 (.force 7 52 (.force 50 2 (.force 38 14 (.fork 6 4 54)))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2426400020_8000018028401,
     True.intro⟩

public theorem win_2426400000_8000018028001 : Winning 27 0x2426400000 0x8000018028001 :=
  nodePacked 39 1 false
    [(0xeff3df0b81b93bda, .force 18 30 (.force 38 36 (.fork 50 2 14))),
    (0x1004200040044004, .force 7 52 (.force 55 23 (.force 38 36 (.force 4 21 (.fork 6 5 54))))),
    (0x1000000000, .force 13 49 (.force 18 30 (.force 45 61 (.force 33 41 (.force 32 35 (.force 42 47 (.fork 2 50 62))))))),
    (0x4000000000, .force 7 52 (.force 13 49 (.force 23 55 (.force 21 20 (.force 61 45 (.force 1 41 (.fork 5 9 53)))))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5246200000_1000081041048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5246200000_1000081041208,
     True.intro⟩

public theorem win_2426400000_8200010028001 : Winning 27 0x2426400000 0x8200010028001 :=
  nodePacked 38 1 false
    [(0xeff3df0b89b90bda, .force 39 36 (.force 50 14 (.fork 18 2 30))),
    (0x1000001000003004, .force 30 18 (.force 46 42 (.fork 14 50 62))),
    (0x4000000044000, .force 7 52 (.force 6 54 (.force 39 36 (.force 55 23 (.fork 4 5 21))))),
    (0x8000000000, .force 27 24 (.force 50 14 (.fork 18 2 30)))]
    [5, 10, 30] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6246200000_1400080041048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6246200000_1400080041208,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6246200000_14000a0041008,
     True.intro⟩

public theorem win_2426400000_c000010028001 : Winning 27 0x2426400000 0xc000010028001 :=
  nodePacked 42 1 false
    [(0x40100000000000a, .force 49 13 (.force 30 18 (.force 46 38 (.fork 62 2 14)))),
    (0x400040c040044004, .force 27 24 (.force 59 8 (.force 11 43 (.force 56 41 (.fork 58 10 57))))),
    (0xbbf0bb1b81b93bf0, .force 10 58 (.force 62 2 (.force 46 38 (.fork 30 14 18))))]
    [10, 27, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24246200000_3000080041208,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24246200000_3000081041008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24246200000_7000080041008,
     True.intro⟩

public theorem win_2442600000_1004000010041004 : Winning 27 0x2442600000 0x1004000010041004 :=
  nodePacked 44 0 false
    [(0x4d91add98d990dd9, .force 17 29 (.force 53 5 (.force 49 13 (.force 61 57 (.fork 1 33 41))))),
    (0xa24a42022002e202, .force 7 52 (.force 23 20 (.force 55 39 (.force 5 53 (.fork 4 6 38))))),
    (0x20000000000020, .force 17 29 (.force 0 51 (.force 42 63 (.force 46 38 (.fork 47 32 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2442600000_1004100010040004 : Winning 27 0x2442600000 0x1004100010040004 :=
  nodePacked 12 0 false
    [(0xff3ab9b8d90effb, .force 29 17 (.force 46 63 (.fork 38 42 51))),
    (0xe0084440200b0000, .force 5 53 (.force 7 52 (.force 6 4 (.force 9 3 (.fork 13 1 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2454200000_444000410004 : Winning 27 0x2454200000 0x444000410004 :=
  nodePacked 62 0 false
    [(0x8001000000008001, .force 5 53 (.force 29 31 (.force 25 17 (.force 13 49 (.force 1 9 (.fork 61 41 45)))))),
    (0xfbe0b9a0b9e7fba, .force 15 48 (.force 31 29 (.force 63 47 (.fork 60 45 61)))),
    (0xa0000000, .force 5 53 (.force 15 48 (.force 0 10 (.force 51 17 (.force 27 39 (.force 25 24 (.force 13 49 (.force 60 45 (.fork 12 14 44))))))))),
    (0x3000b00100000000, .force 29 31 (.force 5 53 (.force 15 48 (.force 0 10 (.fork 17 25 51)))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_60240c0004_12724000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_60240c0004_12e24000,
     True.intro⟩

public theorem win_2454200000_444000410040 : Winning 27 0x2454200000 0x444000410040 :=
  nodePacked 54 0 false
    [(0x1000000008001, .force 29 31 (.force 5 53 (.force 25 17 (.force 13 49 (.force 1 9 (.fork 61 41 45)))))),
    (0x3b96bb9b099c3b9a, .force 29 31 (.force 5 53 (.force 15 48 (.force 0 10 (.fork 17 25 51))))),
    (0x8428000002024420, .force 29 31 (.force 15 48 (.force 45 60 (.force 61 13 (.fork 41 1 33))))),
    (0xa0000000, .force 5 53 (.force 15 48 (.force 0 10 (.force 51 17 (.fork 60 45 57)))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_6024840004_12724000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_6024840004_27a4000,
     True.intro⟩

public theorem win_2454200000_40444000410000 : Winning 27 0x2454200000 0x40444000410000 :=
  nodePacked 6 0 false
    [(0x19000000008001, .force 29 31 (.force 25 17 (.force 13 49 (.force 61 45 (.force 1 41 (.fork 5 9 53)))))),
    (0x3b06bb9b099c7b9a, .force 5 53 (.force 15 48 (.force 0 10 (.force 29 31 (.fork 17 25 51))))),
    (0x84a0000002020420, .force 15 48 (.force 45 60 (.force 29 31 (.force 61 13 (.fork 41 1 33))))),
    (0xa0000000, .force 5 53 (.force 4 7 (.force 15 48 (.force 0 10 (.force 60 45 (.fork 12 8 44))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2454200040_40444000410004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2454200040_4040444000410000,
     True.intro⟩

public theorem win_2454200000_4000444000410000 : Winning 27 0x2454200000 0x4000444000410000 :=
  nodePacked 2 0 false
    [(0x9000000008001, .force 5 53 (.force 29 31 (.force 25 17 (.force 13 49 (.force 1 9 (.fork 61 41 45)))))),
    (0x3b96bb9b099c7b9a, .force 5 53 (.force 15 48 (.force 0 10 (.force 29 31 (.fork 17 25 51))))),
    (0x8420000000000420, .force 29 31 (.force 50 18 (.force 17 25 (.force 51 0 (.fork 48 15 49))))),
    (0xa2020000, .force 5 53 (.force 15 48 (.force 0 10 (.force 1 3 (.force 45 60 (.fork 41 33 61))))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2454200004_4000444000410040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2454200004_4040444000410000,
     True.intro⟩

public theorem win_24c6000000_4200020042004 : Winning 27 0x24c6000000 0x4200020042004 :=
  nodePacked 61 0 false
    [(0xddd0dddb19d0ddd9, .force 21 16 (.force 53 5 (.force 57 49 (.fork 41 1 9)))),
    (0x2200200002b0222, .force 27 24 (.force 15 48 (.force 63 47 (.force 62 60 (.force 51 39 (.force 46 14 (.fork 38 12 42))))))),
    (0xb000000000000, .force 24 27 (.force 21 16 (.force 41 1 (.force 56 11 (.force 8 40 (.force 59 42 (.fork 57 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806001200_125100004000 : Winning 27 0x2806001200 0x125100004000 :=
  nodePacked 40 0 false
    [(0xfff0ec86f9f70db7, .force 49 13 (.force 48 15 (.force 51 50 (.fork 3 6 19)))),
    (0xf00000008a048, .force 24 27 (.force 8 56 (.force 10 11 (.fork 42 58 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806001200_135000004000 : Winning 27 0x2806001200 0x135000004000 :=
  nodePacked 32 0 false
    [(0xf3ff0886f9ffa0ff, .force 42 47 (.force 8 59 (.fork 10 11 58))),
    (0xc00a00000000d00, .force 33 34 (.force 48 15 (.fork 3 6 18))),
    (0x400000000000, .force 3 6 (.force 48 15 (.fork 33 18 34)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2906001200_175000004000,
     True.intro⟩

public theorem win_2806400002_2164400000000 : Winning 27 0x2806400002 0x2164400000000 :=
  nodePacked 46 0 false
    [(0xfff4a003e0b76ff5, .force 27 24 (.force 15 48 (.force 51 39 (.fork 19 3 28)))),
    (0x9009000009008, .force 24 27 (.force 30 18 (.force 28 19 (.force 16 20 (.fork 31 21 29))))),
    (0x19080000, .force 15 48 (.force 7 52 (.force 3 11 (.force 0 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_16082400800_5000e0004080000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_16082400800_1000e0004080400,
     True.intro⟩

public theorem win_2806400002_2174000000000 : Winning 27 0x2806400002 0x2174000000000 :=
  nodePacked 43 0 false
    [(0xf6ec0002f0bf7675, .force 27 24 (.force 39 47 (.force 11 59 (.force 7 52 (.fork 15 3 48))))),
    (0x8, .force 27 24 (.force 39 47 (.force 11 59 (.force 7 52 (.fork 15 48 51))))),
    (0x910a08009000980, .force 19 28 (.force 3 51 (.force 63 23 (.force 18 30 (.force 16 17 (.force 0 2 (.fork 48 15 32))))))),
    (0x8000, .force 19 28 (.force 3 51 (.force 63 23 (.force 18 30 (.force 16 17 (.force 0 2 (.fork 48 32 33))))))),
    (0x1000000000000, .force 27 24 (.force 39 47 (.force 11 59 (.force 7 52 (.fork 15 3 51)))))]
    [32, 34, 36, 46] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200300_b00060002010000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200300_a00070002010000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200300_e00060002010000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200300_a000e0002010000,
     True.intro⟩

end TicTacToe.Qubic
